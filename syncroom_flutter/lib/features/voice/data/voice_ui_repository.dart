import 'package:syncroom_client/syncroom_client.dart';

import '../../../main.dart';

/// Avatar-state signals (mute glow, speaking glow, hand raise) — not the
/// actual voice audio, which goes through Livekit directly (Section 11,
/// not wired up yet).
class VoiceUiRepository {
  const VoiceUiRepository();

  Future<void> setMuted(UuidValue roomId, bool muted) {
    return client.voiceUi.setMuted(roomId, muted);
  }

  Future<void> setSpeaking(UuidValue roomId, bool isSpeaking) {
    return client.voiceUi.setSpeaking(roomId, isSpeaking);
  }

  Future<void> raiseHand(UuidValue roomId) => client.voiceUi.raiseHand(roomId);

  Future<void> approveSpeak(UuidValue roomId, UuidValue targetUserId) {
    return client.voiceUi.approveSpeak(roomId, targetUserId);
  }

  Future<void> denySpeak(UuidValue roomId, UuidValue targetUserId) {
    return client.voiceUi.denySpeak(roomId, targetUserId);
  }
}
