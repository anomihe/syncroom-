import 'package:syncroom_client/syncroom_client.dart';

import '../../../main.dart';

class RoomRepository {
  const RoomRepository();

  Future<Room> createRoom({
    required String name,
    String? description,
    RoomType type = RoomType.private,
    int maxListeners = 0,
  }) {
    return client.room.createRoom(
      name: name,
      description: description,
      type: type,
      maxListeners: maxListeners,
    );
  }

  Future<Room?> getRoom(UuidValue roomId) => client.room.getRoom(roomId);

  Future<Room?> getRoomByInviteCode(String inviteCode) =>
      client.room.getRoomByInviteCode(inviteCode);

  Future<List<Room>> getMyRooms() => client.room.getMyRooms();

  Future<RoomMember> joinRoom(UuidValue roomId) => client.room.joinRoom(roomId);

  Future<void> leaveRoom(UuidValue roomId) => client.room.leaveRoom(roomId);

  Future<void> endRoom(UuidValue roomId) => client.room.endRoom(roomId);

  Future<RoomSnapshot> getSnapshot(UuidValue roomId) =>
      client.room.getSnapshot(roomId);
}
