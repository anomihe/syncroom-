import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

/// Lets someone join a room without an account — see
/// syncroom_master_prompt.md Section 7 ("Guest mode — join a room via link
/// without an account, listen only, no voice/chat"). Validates the invite
/// code before creating anything, so a bad code doesn't leave behind an
/// unused guest identity.
///
/// The client signs in with the returned tokens and then calls the normal
/// [RoomEndpoint.joinRoom] — that's where membership is actually created,
/// with [MemberRole.guest] once it sees [AppUserProfile.authProvider].
class GuestEndpoint extends Endpoint {
  @override
  bool get requireLogin => false;

  Future<AuthSuccess> createGuestSession(
    Session session, {
    required String inviteCode,
    required String displayName,
  }) async {
    final trimmedName = displayName.trim();
    if (trimmedName.isEmpty) {
      throw Exception('Display name cannot be empty.');
    }

    final room = await Room.db.findFirstRow(
      session,
      where: (t) => t.inviteCode.equals(inviteCode.trim().toUpperCase()),
    );
    if (room == null) {
      throw RoomNotFoundException(message: 'Room not found.');
    }
    if (room.status != RoomStatus.active) {
      throw RoomNotJoinableException(message: 'This room is not active.');
    }

    final authUser = await const AuthUsers().create(session);
    await AppUserProfile.db.insertRow(
      session,
      AppUserProfile(
        authUserId: authUser.id,
        username: 'guest_${authUser.id.uuid.replaceAll('-', '').substring(0, 12)}',
        displayName: trimmedName,
        authProvider: AuthProviderType.guest,
        settings: UserSettings(),
        tier: SubscriptionTier.free,
      ),
    );

    return AuthServices.getTokenManager<JwtTokenManager>().issueToken(
      session,
      authUserId: authUser.id,
      method: 'guest',
    );
  }
}
