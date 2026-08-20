import 'package:audio_session/audio_session.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:syncroom_client/syncroom_client.dart';

import 'audio_resolver.dart';
import 'clock_sync_engine.dart';

/// Wraps `just_audio` for one room. Every client — host included — reacts
/// identically to the broadcast `playback.*` events via [onPlayEvent] etc.;
/// the host's own taps go through the same round trip rather than a
/// separate local-first path, so there's only one code path to keep in
/// sync. See syncroom_master_prompt.md Section 10.
class PlaybackService {
  PlaybackService({required this.clockSync});

  final ClockSyncEngine clockSync;
  final AudioPlayer _player = AudioPlayer();
  UuidValue? _loadedTrackId;
  bool _sessionConfigured = false;

  AudioPlayer get player => _player;

  Future<void> _ensureAudioSession() async {
    if (_sessionConfigured) return;
    _sessionConfigured = true;

    final session = await AudioSession.instance;
    await session.configure(const AudioSessionConfiguration.music());

    session.interruptionEventStream.listen((event) {
      if (event.begin) {
        _player.pause();
      } else if (event.type == AudioInterruptionType.pause ||
          event.type == AudioInterruptionType.unknown) {
        _player.play();
      }
    });

    session.becomingNoisyEventStream.listen((_) => _player.pause());
  }

  Future<void> loadAndPrepare(Track track) async {
    await _ensureAudioSession();
    if (_loadedTrackId == track.id) return;

    final url = await resolverFor(track).resolveStreamUrl(track);
    await _player.setAudioSource(
      AudioSource.uri(
        Uri.parse(url),
        tag: MediaItem(
          id: track.id.toString(),
          title: track.title,
          artist: track.artist,
          artUri: track.albumArt != null ? Uri.parse(track.albumArt!) : null,
        ),
      ),
    );
    _loadedTrackId = track.id;
  }

  /// Read by the host's 5s heartbeat (Section 13) to report where playback
  /// actually is right now.
  double get positionMsForBroadcast =>
      _player.position.inMilliseconds.toDouble();

  /// Received a `playback.play` broadcast — including the host's own.
  Future<void> onPlayEvent({
    required Track track,
    required double positionMs,
    required double serverTimeMs,
  }) async {
    await loadAndPrepare(track);
    final targetMs = clockSync.compensatedPositionMs(positionMs, serverTimeMs);
    await _player.seek(
      Duration(milliseconds: targetMs.round().clamp(0, 1 << 31)),
    );
    await _player.play();
  }

  Future<void> onPauseEvent(double positionMs) async {
    await _player.seek(
      Duration(milliseconds: positionMs.round().clamp(0, 1 << 31)),
    );
    await _player.pause();
  }

  Future<void> onSeekEvent(double positionMs) async {
    await _player.seek(
      Duration(milliseconds: positionMs.round().clamp(0, 1 << 31)),
    );
  }

  Future<void> dispose() => _player.dispose();
}
