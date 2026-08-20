import 'package:syncroom_client/syncroom_client.dart';

/// Client-side mirror of the server's `PermissionChecker`
/// (syncroom_master_prompt.md Section 19) — used only to decide what to
/// show/enable in the UI. The server re-checks every action independently,
/// so getting this wrong just means a disabled button, not a security hole.
RoomPermissions effectivePermissions(RoomMember member, Room room) {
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
    handRaiseEnabled: overrides['handRaiseEnabled'] ?? base.handRaiseEnabled,
  );
}

bool _isPrivileged(RoomMember member) =>
    member.role == MemberRole.host ||
    member.role == MemberRole.coHost ||
    member.role == MemberRole.dj;

bool canControlPlayback(RoomMember member, Room room) =>
    _isPrivileged(member) || effectivePermissions(member, room).guestsCanPause;

bool canSkip(RoomMember member, Room room) =>
    _isPrivileged(member) || effectivePermissions(member, room).guestsCanSkip;

bool canAddToQueue(RoomMember member, Room room) =>
    _isPrivileged(member) ||
    effectivePermissions(member, room).guestsCanAddToQueue;

bool canChat(RoomMember member, Room room) =>
    _isPrivileged(member) || effectivePermissions(member, room).guestsCanChat;

bool canReact(RoomMember member, Room room) =>
    _isPrivileged(member) || effectivePermissions(member, room).guestsCanReact;

bool canSpeak(RoomMember member, Room room) =>
    member.role == MemberRole.host ||
    member.role == MemberRole.coHost ||
    effectivePermissions(member, room).guestsCanSpeak;

bool handRaiseEnabled(Room room) => room.defaultPermissions.handRaiseEnabled;

bool isHostOrCoHost(RoomMember member) =>
    member.role == MemberRole.host || member.role == MemberRole.coHost;
