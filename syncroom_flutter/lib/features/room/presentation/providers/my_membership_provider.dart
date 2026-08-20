import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:syncroom_client/syncroom_client.dart';

import '../../../auth/presentation/providers/user_profile_provider.dart';
import 'room_controller.dart';

/// The signed-in user's own `RoomMember` row within a room's live roster —
/// used to decide what controls to show (see room_permission_utils.dart).
final myMembershipProvider = Provider.family<RoomMember?, UuidValue>((
  ref,
  roomId,
) {
  final profile = ref.watch(userProfileProvider).valueOrNull;
  final members = ref
      .watch(roomControllerProvider(roomId))
      .valueOrNull
      ?.members;
  if (profile == null || members == null) return null;
  for (final member in members) {
    if (member.userId == profile.id) return member;
  }
  return null;
});
