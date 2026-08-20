import 'package:syncroom_client/syncroom_client.dart';

import '../../../main.dart';

class PermissionRepository {
  const PermissionRepository();

  Future<void> updateRoomPermissions(
    UuidValue roomId,
    RoomPermissions permissions,
  ) {
    return client.permission.updateRoomPermissions(roomId, permissions);
  }

  Future<void> updateMemberOverrides(
    UuidValue roomId,
    UuidValue targetUserId,
    Map<String, bool> overrides,
  ) {
    return client.permission.updateMemberOverrides(
      roomId,
      targetUserId,
      overrides,
    );
  }

  Future<void> changeRole(
    UuidValue roomId,
    UuidValue targetUserId,
    MemberRole newRole,
  ) {
    return client.permission.changeRole(roomId, targetUserId, newRole);
  }

  Future<void> forceMute(UuidValue roomId, UuidValue targetUserId) {
    return client.permission.forceMute(roomId, targetUserId);
  }

  Future<void> kickMember(UuidValue roomId, UuidValue targetUserId) {
    return client.permission.kickMember(roomId, targetUserId);
  }
}
