import 'dart:async';

import 'package:livekit_client/livekit_client.dart' as lk;
import 'package:syncroom_client/syncroom_client.dart';

import '../../../main.dart';
import 'voice_service.dart';

/// Real mic capture + playback via a self-hosted Livekit server. The
/// server never sees audio — it only issues the join token (Section 11).
class LivekitVoiceService implements VoiceService {
  lk.Room? _room;
  lk.EventsListener<lk.RoomEvent>? _listener;
  final _speakingController = StreamController<bool>.broadcast();
  bool _lastSpeaking = false;
  bool _desiredMuted = false;

  @override
  Stream<bool> get localSpeaking => _speakingController.stream;

  @override
  Future<void> connect(UuidValue roomId) async {
    final joinInfo = await client.livekit.getToken(roomId);
    final room = lk.Room();
    _room = room;
    await room.connect(joinInfo.url, joinInfo.token);
    await room.localParticipant?.setMicrophoneEnabled(!_desiredMuted);

    final listener = room.createListener();
    _listener = listener;
    listener.on<lk.ActiveSpeakersChangedEvent>((event) {
      final localSid = room.localParticipant?.sid;
      final speaking =
          localSid != null && event.speakers.any((p) => p.sid == localSid);
      if (speaking == _lastSpeaking) return;
      _lastSpeaking = speaking;
      _speakingController.add(speaking);
    });
  }

  @override
  Future<void> setMuted(bool muted) async {
    _desiredMuted = muted;
    await _room?.localParticipant?.setMicrophoneEnabled(!muted);
  }

  @override
  Future<void> disconnect() async {
    await _listener?.dispose();
    await _room?.disconnect();
    await _speakingController.close();
    _room = null;
    _listener = null;
  }
}
