import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

/// Manages the SyncRoom-specific [AppUserProfile], layered on top of the
/// Serverpod auth core identity (email/social sign-in, credentials).
class UserProfileEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Returns the caller's profile, or `null` if onboarding hasn't been
  /// completed yet.
  Future<AppUserProfile?> getMyProfile(Session session) async {
    final authUserId = session.authenticated!.authUserId;
    return AppUserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
  }

  /// Batch lookup so the room UI can resolve display name/avatar for a
  /// member roster without one request per user.
  Future<List<AppUserProfile>> getProfilesByIds(
    Session session,
    List<UuidValue> userIds,
  ) async {
    if (userIds.isEmpty) return [];
    return AppUserProfile.db.find(
      session,
      where: (t) => t.id.inSet(userIds.toSet()),
    );
  }

  Future<bool> isUsernameAvailable(Session session, String username) async {
    final normalized = _normalizeUsername(username);
    final existing = await AppUserProfile.db.findFirstRow(
      session,
      where: (t) => t.username.equals(normalized),
    );
    return existing == null;
  }

  /// Creates the caller's profile. Idempotent — calling this again after a
  /// profile already exists just returns it unchanged.
  Future<AppUserProfile> completeOnboarding(
    Session session, {
    required String username,
    required String displayName,
    String? avatarUrl,
  }) async {
    final authUserId = session.authenticated!.authUserId;

    final existingProfile = await AppUserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (existingProfile != null) return existingProfile;

    final normalizedUsername = _normalizeUsername(username);
    if (normalizedUsername.isEmpty) {
      throw Exception('Username cannot be empty.');
    }

    final usernameTaken = await AppUserProfile.db.findFirstRow(
      session,
      where: (t) => t.username.equals(normalizedUsername),
    );
    if (usernameTaken != null) {
      throw Exception('Username is already taken.');
    }

    return AppUserProfile.db.insertRow(
      session,
      AppUserProfile(
        authUserId: authUserId,
        username: normalizedUsername,
        displayName: displayName.trim(),
        avatarUrl: avatarUrl,
        authProvider: AuthProviderType.email,
        settings: UserSettings(),
        tier: SubscriptionTier.free,
      ),
    );
  }

  /// Last step of onboarding — see syncroom_master_prompt.md Section 7
  /// ("Choose interests ... used to personalise home screen and discovery").
  Future<AppUserProfile> updateInterests(
    Session session,
    List<String> interests,
  ) async {
    final authUserId = session.authenticated!.authUserId;

    final profile = await AppUserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (profile == null) {
      throw ProfileNotFoundException(
        message: 'Complete onboarding before setting interests.',
      );
    }

    return AppUserProfile.db.updateRow(
      session,
      profile.copyWith(
        settings: profile.settings.copyWith(interests: interests),
      ),
    );
  }

  String _normalizeUsername(String username) {
    return username.trim().toLowerCase().replaceAll(RegExp(r'\s+'), '');
  }
}
