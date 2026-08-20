import 'package:syncroom_client/syncroom_client.dart';

import '../../../main.dart';

class UserProfileRepository {
  const UserProfileRepository();

  Future<AppUserProfile?> getMyProfile() => client.userProfile.getMyProfile();

  Future<bool> isUsernameAvailable(String username) =>
      client.userProfile.isUsernameAvailable(username);

  Future<List<AppUserProfile>> getProfilesByIds(List<UuidValue> userIds) =>
      client.userProfile.getProfilesByIds(userIds);

  Future<AppUserProfile> completeOnboarding({
    required String username,
    required String displayName,
    String? avatarUrl,
  }) => client.userProfile.completeOnboarding(
    username: username,
    displayName: displayName,
    avatarUrl: avatarUrl,
  );

  Future<AppUserProfile> updateInterests(List<String> interests) =>
      client.userProfile.updateInterests(interests);
}
