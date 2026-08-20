import 'package:syncroom_client/syncroom_client.dart';

/// The actual voice-audio transport for a room — mic capture, playback of
/// other participants, and local speaking detection. Kept separate from
/// [VoiceUiRepository] (avatar-state signals only) so the transport can be
/// swapped or stubbed without touching UI wiring. See
/// syncroom_master_prompt.md Section 11.
abstract class VoiceService {
  /// Emits whenever the local participant starts/stops being detected as an
  /// active speaker. Already de-duplicated — only fires on change.
  Stream<bool> get localSpeaking;

  Future<void> connect(UuidValue roomId);

  /// Enables/disables the local mic track. Safe to call before [connect]
  /// resolves; the desired state is applied once connected.
  Future<void> setMuted(bool muted);

  Future<void> disconnect();
}
