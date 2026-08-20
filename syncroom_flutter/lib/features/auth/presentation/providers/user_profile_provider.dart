import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:syncroom_client/syncroom_client.dart';

import '../../data/user_profile_repository.dart';

final userProfileRepositoryProvider = Provider<UserProfileRepository>(
  (ref) => const UserProfileRepository(),
);

/// The signed-in user's SyncRoom profile, or `null` if they haven't
/// completed onboarding yet. Invalidate after `completeOnboarding` succeeds
/// so screens watching this pick up the new profile.
final userProfileProvider = FutureProvider<AppUserProfile?>((ref) {
  return ref.read(userProfileRepositoryProvider).getMyProfile();
});
