import '../generated/protocol.dart';

/// The action a room member is attempting. Server-internal only — never
/// sent over the wire, so this is a plain Dart enum, not a Serverpod model.
enum RoomAction {
  playbackControl,
  playbackSkip,
  queueAdd,
  chatSend,
  chatDelete,
  reactionSend,
  voiceUnmute,
  handRaise,
}

/// Server-side permission validation — never trust the client. Mirrors
/// syncroom_master_prompt.md Section 19.
class PermissionChecker {
  const PermissionChecker();

  bool canPerformAction(RoomMember member, Room room, RoomAction action) {
    if (member.role == MemberRole.host || member.role == MemberRole.coHost) {
      return true;
    }
    if (member.role == MemberRole.dj && _isDjAction(action)) return true;

    final perms = _effectivePermissions(member, room);

    return switch (action) {
      RoomAction.playbackControl => perms.guestsCanPause,
      RoomAction.playbackSkip => perms.guestsCanSkip,
      RoomAction.queueAdd => perms.guestsCanAddToQueue,
      RoomAction.chatSend => perms.guestsCanChat,
      RoomAction.chatDelete => false,
      RoomAction.reactionSend => perms.guestsCanReact,
      RoomAction.voiceUnmute => perms.guestsCanSpeak,
      RoomAction.handRaise => perms.handRaiseEnabled,
    };
  }

  bool _isDjAction(RoomAction action) => switch (action) {
    RoomAction.playbackControl ||
    RoomAction.playbackSkip ||
    RoomAction.queueAdd => true,
    _ => false,
  };

  RoomPermissions _effectivePermissions(RoomMember member, Room room) {
    final overrides = member.overridePermissions;
    final base = room.defaultPermissions;
    if (overrides == null || overrides.isEmpty) return base;

    return RoomPermissions(
      guestsCanPause: overrides['guestsCanPause'] ?? base.guestsCanPause,
      guestsCanSkip: overrides['guestsCanSkip'] ?? base.guestsCanSkip,
      guestsCanAddToQueue:
          overrides['guestsCanAddToQueue'] ?? base.guestsCanAddToQueue,
      guestsCanSpeak: overrides['guestsCanSpeak'] ?? base.guestsCanSpeak,
      guestsCanChat: overrides['guestsCanChat'] ?? base.guestsCanChat,
      guestsCanReact: overrides['guestsCanReact'] ?? base.guestsCanReact,
      joinMuted: overrides['joinMuted'] ?? base.joinMuted,
      handRaiseEnabled:
          overrides['handRaiseEnabled'] ?? base.handRaiseEnabled,
    );
  }
}
