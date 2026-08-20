import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:syncroom_client/syncroom_client.dart';

import '../../../room/data/room_repository.dart';
import '../../../room/data/room_session_repository.dart';

/// Backs the "Your rooms" section of the home screen — see
/// syncroom_master_prompt.md Section 17.
final myRoomsProvider = FutureProvider<List<Room>>((ref) {
  return const RoomRepository().getMyRooms();
});

/// Backs the "Continue listening" section — see Section 17 and Section 21.
final lastSessionProvider = FutureProvider<LastSessionDetail?>((ref) {
  return const RoomSessionRepository().getLastSession();
});
