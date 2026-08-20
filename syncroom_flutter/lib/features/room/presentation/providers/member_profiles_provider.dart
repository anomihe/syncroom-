import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:syncroom_client/syncroom_client.dart';

import '../../../auth/presentation/providers/user_profile_provider.dart';
import 'room_controller.dart';

/// Caches `AppUserProfile` by id so the room UI can resolve display
/// name/avatar for anyone referenced in the room — current members, chat
/// senders (who may since have left). `RoomMember`/`ChatMessage` only carry
/// `userId` — this fills in the rest, fetching only ids it hasn't seen yet.
final memberProfilesProvider =
    NotifierProvider.family<
      MemberProfilesNotifier,
      Map<UuidValue, AppUserProfile>,
      UuidValue
    >(
      MemberProfilesNotifier.new,
    );

class MemberProfilesNotifier
    extends FamilyNotifier<Map<UuidValue, AppUserProfile>, UuidValue> {
  @override
  Map<UuidValue, AppUserProfile> build(UuidValue roomId) {
    ref.listen(roomControllerProvider(roomId), (previous, next) {
      final relevantState = next.valueOrNull;
      if (relevantState != null) _fetchMissing(_relevantUserIds(relevantState));
    });

    final initialState = ref.read(roomControllerProvider(roomId)).valueOrNull;
    if (initialState != null) _fetchMissing(_relevantUserIds(initialState));

    return {};
  }

  Set<UuidValue> _relevantUserIds(RoomRealtimeState state) => {
    for (final m in state.members) m.userId,
    for (final c in state.chat) c.userId,
  };

  Future<void> _fetchMissing(Set<UuidValue> userIds) async {
    final missing = userIds.where((id) => !state.containsKey(id)).toList();
    if (missing.isEmpty) return;

    final profiles = await ref
        .read(userProfileRepositoryProvider)
        .getProfilesByIds(missing);
    state = {
      ...state,
      for (final profile in profiles) profile.id!: profile,
    };
  }
}
