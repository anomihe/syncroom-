import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:syncroom_client/syncroom_client.dart';

import '../../../auth/presentation/providers/user_profile_provider.dart';
import '../../../playback/data/clock_sync_engine.dart';
import '../../../playback/data/playback_service.dart';
import '../../../playback/presentation/providers/playback_provider.dart';
import '../../../playback/presentation/providers/sync_provider.dart';
import '../../../voice/data/livekit_voice_service.dart';
import '../../../voice/data/voice_service.dart';
import '../../../voice/presentation/providers/voice_ui_provider.dart';
import '../../data/room_event_channel.dart';
import '../../data/room_repository.dart';
import '../../data/room_session_repository.dart';

class RoomRealtimeState {
  const RoomRealtimeState({
    required this.room,
    required this.members,
    required this.queue,
    required this.tracks,
    required this.chat,
    required this.playback,
    required this.connection,
    this.rttMs,
  });

  final Room room;
  final List<RoomMember> members;
  final List<QueueItem> queue;

  /// Keyed by [Track.id]. The queue and `room.lastPlayedTrackId` only carry
  /// track ids — full [Track] objects arrive via the snapshot and via
  /// `QueueAddEvent`/`PlaybackNextEvent`/`PlaybackTrackChangedEvent`.
  final Map<UuidValue, Track> tracks;
  final List<ChatMessage> chat;
  final PlaybackState? playback;
  final RoomConnectionState connection;

  /// Last measured round-trip time to the server from the clock sync engine,
  /// refreshed every 30s and after reconnects — backs the network quality
  /// indicator. Null until the first sync completes.
  final double? rttMs;

  Track? get currentTrack => tracks[room.lastPlayedTrackId];

  int get activeListenerCount => members
      .where((m) => m.presenceStatus == MemberPresenceStatus.active)
      .length;

  RoomRealtimeState copyWith({
    Room? room,
    List<RoomMember>? members,
    List<QueueItem>? queue,
    Map<UuidValue, Track>? tracks,
    List<ChatMessage>? chat,
    Object? playback = _unset,
    RoomConnectionState? connection,
    double? rttMs,
  }) {
    return RoomRealtimeState(
      room: room ?? this.room,
      members: members ?? this.members,
      queue: queue ?? this.queue,
      tracks: tracks ?? this.tracks,
      chat: chat ?? this.chat,
      playback: playback == _unset ? this.playback : playback as PlaybackState?,
      connection: connection ?? this.connection,
      rttMs: rttMs ?? this.rttMs,
    );
  }
}

const _unset = Object();

final roomControllerProvider = AsyncNotifierProvider.autoDispose
    .family<RoomController, RoomRealtimeState, UuidValue>(
      RoomController.new,
    );

class RoomController
    extends AutoDisposeFamilyAsyncNotifier<RoomRealtimeState, UuidValue> {
  static const _repository = RoomRepository();
  static const _sessionRepository = RoomSessionRepository();
  static const _resyncInterval = Duration(seconds: 30);
  static const _heartbeatInterval = Duration(seconds: 5);
  static const _resumeHeartbeatInterval = Duration(seconds: 10);

  RoomEventChannel? _channel;
  PlaybackService? _playbackService;
  VoiceService? _voiceService;
  ClockSyncEngine? _clockSync;
  StreamSubscription<RoomEvent>? _eventSub;
  StreamSubscription<RoomConnectionState>? _connectionSub;
  StreamSubscription<bool>? _voiceSpeakingSub;
  Timer? _resyncTimer;
  Timer? _heartbeatTimer;
  Timer? _resumeHeartbeatTimer;
  late UuidValue _roomId;

  @override
  Future<RoomRealtimeState> build(UuidValue roomId) async {
    _roomId = roomId;
    final clockSync = ref.read(clockSyncEngineProvider);
    _clockSync = clockSync;
    final playbackService = PlaybackService(clockSync: clockSync);
    _playbackService = playbackService;

    await _repository.joinRoom(roomId);
    final results = await Future.wait([
      _repository.getSnapshot(roomId),
      clockSync.sync(),
    ]);
    final snapshot = results[0] as RoomSnapshot;

    final channel = RoomEventChannel(roomId)
      ..onReconnected = () {
        unawaited(_resyncClock());
        unawaited(_refreshSnapshot());
      };
    _channel = channel;
    _eventSub = channel.events.listen(_applyEvent);
    _connectionSub = channel.connectionState.listen(_applyConnectionState);
    channel.connect();

    _resyncTimer = Timer.periodic(_resyncInterval, (_) => _resyncClock());
    _heartbeatTimer = Timer.periodic(
      _heartbeatInterval,
      (_) => _sendHeartbeatIfHost(),
    );
    _resumeHeartbeatTimer = Timer.periodic(
      _resumeHeartbeatInterval,
      (_) => _sendResumeHeartbeat(),
    );

    final voiceService = LivekitVoiceService();
    _voiceService = voiceService;
    unawaited(_connectVoice(voiceService));

    ref.onDispose(() {
      _eventSub?.cancel();
      _connectionSub?.cancel();
      _voiceSpeakingSub?.cancel();
      _resyncTimer?.cancel();
      _heartbeatTimer?.cancel();
      _resumeHeartbeatTimer?.cancel();
      channel.close();
      unawaited(playbackService.dispose());
      unawaited(voiceService.disconnect());
      unawaited(_repository.leaveRoom(roomId));
    });

    return RoomRealtimeState(
      room: snapshot.room,
      members: snapshot.members,
      queue: snapshot.queue,
      tracks: {for (final t in snapshot.tracks) t.id!: t},
      chat: snapshot.recentChat,
      playback: snapshot.playback,
      connection: RoomConnectionState.connected,
      rttMs: clockSync.lastRttMs,
    );
  }

  Future<void> _resyncClock() async {
    final clockSync = _clockSync;
    if (clockSync == null) return;
    await clockSync.sync();
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData(current.copyWith(rttMs: clockSync.lastRttMs));
  }

  /// Raw event stream for widgets that need to react to something ephemeral
  /// (floating emoji, speaking pulses) rather than persistent room state.
  Stream<RoomEvent> get rawEvents => _channel?.events ?? const Stream.empty();

  /// The local `just_audio` player driving this room — exposed so widgets
  /// can build a seek bar off `player.positionStream`/`durationStream`.
  PlaybackService get playbackService => _playbackService!;

  /// Manually retry after the channel gave up reconnecting on its own —
  /// wire this to the "Retry" button in the disconnected overlay.
  void retryConnection() => _channel?.retry();

  /// Toggles the real mic track alongside the avatar-state broadcast that
  /// [VoiceControls] already sends. The mic side is best-effort: voice chat
  /// not being connected (e.g. mic permission denied) shouldn't block the
  /// mute button, whose UI state is driven by the broadcast event.
  Future<void> setMuted(bool muted) async {
    await ref.read(voiceUiRepositoryProvider).setMuted(_roomId, muted);
    try {
      await _voiceService?.setMuted(muted);
    } catch (_) {
      // Best-effort — see doc comment above.
    }
  }

  Future<void> _connectVoice(VoiceService voiceService) async {
    try {
      await voiceService.connect(_roomId);
    } catch (_) {
      // Best-effort — voice chat failing to connect shouldn't block joining
      // the room to listen.
      return;
    }
    _voiceSpeakingSub = voiceService.localSpeaking.listen((speaking) {
      unawaited(
        ref.read(voiceUiRepositoryProvider).setSpeaking(_roomId, speaking),
      );
    });
  }

  Future<void> _sendHeartbeatIfHost() async {
    final current = state.valueOrNull;
    final playback = _playbackService;
    if (current == null || playback == null) return;

    final myId = ref.read(userProfileProvider).valueOrNull?.id;
    final trackId = current.room.lastPlayedTrackId;
    if (myId == null || myId != current.room.hostId || trackId == null) return;
    if (!playback.player.playing) return;

    try {
      await ref
          .read(playbackRepositoryProvider)
          .sendHeartbeat(
            _roomId,
            trackId: trackId,
            positionMs: playback.positionMsForBroadcast,
          );
    } catch (_) {
      // Best-effort — a missed heartbeat just means a rejoining client's
      // snapshot position is slightly stale, not a correctness issue.
    }
  }

  /// Every member's own resume checkpoint — distinct from
  /// [_sendHeartbeatIfHost], which broadcasts the host's position to keep
  /// everyone else in sync. This just records where *I* am for my own
  /// "Continue listening" card later — see syncroom_master_prompt.md
  /// Section 21.
  Future<void> _sendResumeHeartbeat() async {
    final current = state.valueOrNull;
    final playback = _playbackService;
    if (current == null || playback == null) return;

    final trackId = current.room.lastPlayedTrackId;
    if (trackId == null) return;

    try {
      await _sessionRepository.heartbeat(
        _roomId,
        trackId: trackId,
        positionMs: playback.positionMsForBroadcast,
      );
    } catch (_) {
      // Best-effort — a missed heartbeat just means a slightly stale resume
      // card, not a correctness issue.
    }
  }

  Future<void> _refreshSnapshot() async {
    final snapshot = await _repository.getSnapshot(_roomId);
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData(
      current.copyWith(
        room: snapshot.room,
        members: snapshot.members,
        queue: snapshot.queue,
        tracks: {...current.tracks, for (final t in snapshot.tracks) t.id!: t},
        chat: snapshot.recentChat,
        playback: snapshot.playback,
      ),
    );
  }

  void _applyConnectionState(RoomConnectionState connection) {
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData(current.copyWith(connection: connection));
  }

  void _applyEvent(RoomEvent event) {
    final current = state.valueOrNull;
    if (current == null) return;

    if (event is PlaybackPlayEvent) {
      final track = current.tracks[event.trackId];
      if (track != null) {
        unawaited(
          _playbackService?.onPlayEvent(
            track: track,
            positionMs: event.positionMs,
            serverTimeMs: event.serverTimeMs,
          ),
        );
      }
    } else if (event is PlaybackPauseEvent) {
      unawaited(_playbackService?.onPauseEvent(event.positionMs));
    } else if (event is PlaybackSeekEvent) {
      unawaited(_playbackService?.onSeekEvent(event.positionMs));
    }

    state = AsyncData(
      switch (event) {
        PlaybackPlayEvent(trackId: final trackId, positionMs: final pos) =>
          current.copyWith(
            room: current.room.copyWith(lastPlayedPositionMs: pos),
            playback: PlaybackState(
              trackId: trackId,
              positionMs: pos,
              isPlaying: true,
              updatedAt: DateTime.now(),
            ),
          ),
        PlaybackPauseEvent(positionMs: final pos) => current.copyWith(
          room: current.room.copyWith(lastPlayedPositionMs: pos),
          playback:
              current.playback?.copyWith(positionMs: pos, isPlaying: false) ??
              PlaybackState(
                positionMs: pos,
                isPlaying: false,
                updatedAt: DateTime.now(),
              ),
        ),
        PlaybackSeekEvent(positionMs: final pos) => current.copyWith(
          room: current.room.copyWith(lastPlayedPositionMs: pos),
          playback:
              current.playback?.copyWith(positionMs: pos) ??
              PlaybackState(
                positionMs: pos,
                isPlaying: true,
                updatedAt: DateTime.now(),
              ),
        ),
        PlaybackTrackChangedEvent(track: final track, positionMs: final pos) =>
          current.copyWith(
            room: current.room.copyWith(
              lastPlayedTrackId: track.id,
              lastPlayedPositionMs: pos,
            ),
            tracks: {...current.tracks, track.id!: track},
          ),
        PlaybackNextEvent(track: final track) => current.copyWith(
          room: current.room.copyWith(
            lastPlayedTrackId: track.id,
            lastPlayedPositionMs: 0,
          ),
          tracks: {...current.tracks, track.id!: track},
        ),
        PlaybackEndedEvent() => current.copyWith(playback: null),

        QueueAddEvent(
          queueItemId: final queueItemId,
          track: final track,
          position: final position,
        ) =>
          current.copyWith(
            queue: [
              ...current.queue,
              QueueItem(
                id: queueItemId,
                roomId: current.room.id!,
                trackId: track.id!,
                position: position,
                addedByUserId: event.fromUserId ?? current.room.hostId,
              ),
            ],
            tracks: {...current.tracks, track.id!: track},
          ),
        QueueRemoveEvent(queueItemId: final id) => current.copyWith(
          queue: [
            for (final q in current.queue)
              if (q.id != id) q,
          ],
        ),
        QueueReorderEvent(queueItemId: final id, newPosition: final pos) =>
          current.copyWith(
            queue: [
              for (final q in current.queue)
                if (q.id == id) q.copyWith(position: pos) else q,
            ],
          ),

        PresenceJoinEvent(fromUserId: final userId, role: final role) =>
          _upsertMember(
            current,
            userId,
            role: role,
            presenceStatus: MemberPresenceStatus.active,
          ),
        PresenceLeaveEvent(fromUserId: final userId) => _updateMemberStatus(
          current,
          userId,
          MemberPresenceStatus.left,
        ),
        PresenceRoomEndedEvent() => current.copyWith(
          room: current.room.copyWith(status: RoomStatus.ended),
        ),
        PresenceHostChangedEvent(newHostUserId: final userId) =>
          current.copyWith(room: current.room.copyWith(hostId: userId)),
        PresenceListenerCountEvent() => current,
        PresenceAwayEvent(fromUserId: final userId) => _updateMemberStatus(
          current,
          userId,
          MemberPresenceStatus.away,
        ),
        PresenceBackEvent(fromUserId: final userId) => _updateMemberStatus(
          current,
          userId,
          MemberPresenceStatus.active,
        ),
        PresenceRejoinEvent(fromUserId: final userId) => _updateMemberStatus(
          current,
          userId,
          MemberPresenceStatus.active,
        ),
        PresenceKickedEvent(kickedUserId: final userId) => _updateMemberStatus(
          current,
          userId,
          MemberPresenceStatus.kicked,
        ),

        ChatMessageEvent(
          messageId: final id,
          content: final content,
          type: final type,
          sentAt: final sentAt,
          fromUserId: final userId,
          roomId: final roomId,
        ) =>
          current.copyWith(
            chat: [
              ...current.chat,
              ChatMessage(
                id: id,
                roomId: roomId,
                userId: userId ?? current.room.hostId,
                content: content,
                type: type,
                sentAt: sentAt,
              ),
            ],
          ),
        ChatDeletedEvent(messageId: final id) => current.copyWith(
          chat: [
            for (final m in current.chat)
              if (m.id == id) m.copyWith(isDeleted: true) else m,
          ],
        ),

        ReactionEmojiEvent() =>
          current, // consumed directly by the reaction overlay widget

        PermissionRoomUpdateEvent(permissions: final permissions) =>
          current.copyWith(
            room: current.room.copyWith(defaultPermissions: permissions),
          ),
        PermissionUserUpdateEvent(
          targetUserId: final userId,
          overrides: final overrides,
        ) =>
          _updateMemberOverrides(current, userId, overrides),
        PermissionRoleChangeEvent(
          targetUserId: final userId,
          newRole: final role,
        ) =>
          _updateMemberRole(current, userId, role),
        PermissionForceMuteEvent(targetUserId: final userId) =>
          _updateMemberMuted(current, userId, true),

        VoiceMutedEvent(fromUserId: final userId) => _updateMemberMuted(
          current,
          userId,
          true,
        ),
        VoiceUnmutedEvent(fromUserId: final userId) => _updateMemberMuted(
          current,
          userId,
          false,
        ),
        VoiceSpeakingEvent() =>
          current, // relayed to listener_bar widget directly
        VoiceHandRaiseEvent(fromUserId: final userId) =>
          _updateMemberHandRaised(current, userId, true),
        VoiceSpeakApprovedEvent(targetUserId: final userId) =>
          _updateMemberHandRaised(current, userId, false),
        VoiceSpeakDeniedEvent(targetUserId: final userId) =>
          _updateMemberHandRaised(current, userId, false),

        DjCrossfaderEvent() =>
          current, // consumed directly by the DJ booth screen
        DjSyncEvent() => current, // consumed directly by the DJ booth screen
      },
    );
  }

  RoomRealtimeState _upsertMember(
    RoomRealtimeState current,
    UuidValue? userId, {
    required MemberRole role,
    required MemberPresenceStatus presenceStatus,
  }) {
    if (userId == null) return current;
    final exists = current.members.any((m) => m.userId == userId);
    if (exists) {
      return _updateMemberStatus(current, userId, presenceStatus);
    }
    return current.copyWith(
      members: [
        ...current.members,
        RoomMember(
          roomId: current.room.id!,
          userId: userId,
          role: role,
          presenceStatus: presenceStatus,
        ),
      ],
    );
  }

  RoomRealtimeState _updateMemberStatus(
    RoomRealtimeState current,
    UuidValue? userId,
    MemberPresenceStatus status,
  ) {
    if (userId == null) return current;
    return current.copyWith(
      members: [
        for (final m in current.members)
          if (m.userId == userId) m.copyWith(presenceStatus: status) else m,
      ],
    );
  }

  RoomRealtimeState _updateMemberMuted(
    RoomRealtimeState current,
    UuidValue? userId,
    bool muted,
  ) {
    if (userId == null) return current;
    return current.copyWith(
      members: [
        for (final m in current.members)
          if (m.userId == userId) m.copyWith(isMuted: muted) else m,
      ],
    );
  }

  RoomRealtimeState _updateMemberHandRaised(
    RoomRealtimeState current,
    UuidValue? userId,
    bool hasRaisedHand,
  ) {
    if (userId == null) return current;
    return current.copyWith(
      members: [
        for (final m in current.members)
          if (m.userId == userId)
            m.copyWith(hasRaisedHand: hasRaisedHand)
          else
            m,
      ],
    );
  }

  RoomRealtimeState _updateMemberRole(
    RoomRealtimeState current,
    UuidValue userId,
    MemberRole role,
  ) {
    return current.copyWith(
      members: [
        for (final m in current.members)
          if (m.userId == userId) m.copyWith(role: role) else m,
      ],
    );
  }

  RoomRealtimeState _updateMemberOverrides(
    RoomRealtimeState current,
    UuidValue userId,
    Map<String, bool> overrides,
  ) {
    return current.copyWith(
      members: [
        for (final m in current.members)
          if (m.userId == userId)
            m.copyWith(overridePermissions: overrides)
          else
            m,
      ],
    );
  }
}
