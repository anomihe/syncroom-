/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i1;
import 'package:serverpod_client/serverpod_client.dart' as _i2;
import 'dart:async' as _i3;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i4;
import 'package:syncroom_client/src/protocol/chat_message.dart' as _i5;
import 'package:syncroom_client/src/protocol/app_user_profile.dart' as _i6;
import 'package:syncroom_client/src/protocol/contact.dart' as _i7;
import 'package:syncroom_client/src/protocol/values/online_friend.dart' as _i8;
import 'package:syncroom_client/src/protocol/livekit_join_info.dart' as _i9;
import 'package:syncroom_client/src/protocol/app_notification.dart' as _i10;
import 'package:syncroom_client/src/protocol/room_payment.dart' as _i11;
import 'package:syncroom_client/src/protocol/values/room_permissions.dart'
    as _i12;
import 'package:syncroom_client/src/protocol/enums/member_role.dart' as _i13;
import 'package:syncroom_client/src/protocol/playlist.dart' as _i14;
import 'package:syncroom_client/src/protocol/values/playlist_detail.dart'
    as _i15;
import 'package:syncroom_client/src/protocol/playlist_item.dart' as _i16;
import 'package:syncroom_client/src/protocol/enums/track_source.dart' as _i17;
import 'package:syncroom_client/src/protocol/queue_item.dart' as _i18;
import 'package:syncroom_client/src/protocol/room.dart' as _i19;
import 'package:syncroom_client/src/protocol/enums/room_type.dart' as _i20;
import 'package:syncroom_client/src/protocol/room_member.dart' as _i21;
import 'package:syncroom_client/src/protocol/room_snapshot.dart' as _i22;
import 'package:syncroom_client/src/protocol/events/room_event.dart' as _i23;
import 'package:syncroom_client/src/protocol/values/last_session_detail.dart'
    as _i24;
import 'package:syncroom_client/src/protocol/scheduled_room.dart' as _i25;
import 'package:syncroom_client/src/protocol/values/upcoming_set_detail.dart'
    as _i26;
import 'protocol.dart' as _i27;

/// By extending [EmailIdpBaseEndpoint], the email identity provider endpoints
/// are made available on the server and enable the corresponding sign-in widget
/// on the client.
/// {@category Endpoint}
class EndpointEmailIdp extends _i1.EndpointEmailIdpBase {
  EndpointEmailIdp(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _i3.Future<_i4.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_i4.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Always returns a account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  @override
  _i3.Future<_i2.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_i2.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _i3.Future<String> verifyRegistrationCode({
    required _i2.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _i3.Future<_i4.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_i4.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _i3.Future<_i2.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_i2.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _i3.Future<String> verifyPasswordResetCode({
    required _i2.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _i3.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _i3.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// Lets someone join a room without an account — see
/// syncroom_master_prompt.md Section 7 ("Guest mode — join a room via link
/// without an account, listen only, no voice/chat"). Validates the invite
/// code before creating anything, so a bad code doesn't leave behind an
/// unused guest identity.
///
/// The client signs in with the returned tokens and then calls the normal
/// [RoomEndpoint.joinRoom] — that's where membership is actually created,
/// with [MemberRole.guest] once it sees [AppUserProfile.authProvider].
/// {@category Endpoint}
class EndpointGuest extends _i2.EndpointRef {
  EndpointGuest(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'guest';

  _i3.Future<_i4.AuthSuccess> createGuestSession({
    required String inviteCode,
    required String displayName,
  }) => caller.callServerEndpoint<_i4.AuthSuccess>(
    'guest',
    'createGuestSession',
    {
      'inviteCode': inviteCode,
      'displayName': displayName,
    },
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _i4.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _i3.Future<_i4.AuthSuccess> refreshAccessToken({
    required String refreshToken,
  }) => caller.callServerEndpoint<_i4.AuthSuccess>(
    'jwtRefresh',
    'refreshAccessToken',
    {'refreshToken': refreshToken},
    authenticated: false,
  );
}

/// {@category Endpoint}
class EndpointChat extends _i2.EndpointRef {
  EndpointChat(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'chat';

  _i3.Future<_i5.ChatMessage> sendMessage(
    _i2.UuidValue roomId,
    String content,
  ) => caller.callServerEndpoint<_i5.ChatMessage>(
    'chat',
    'sendMessage',
    {
      'roomId': roomId,
      'content': content,
    },
  );

  /// Floating emoji reaction — ephemeral, not persisted to chat history.
  _i3.Future<void> sendReaction(
    _i2.UuidValue roomId,
    String emoji,
  ) => caller.callServerEndpoint<void>(
    'chat',
    'sendReaction',
    {
      'roomId': roomId,
      'emoji': emoji,
    },
  );

  /// Host/co-host only — [PermissionChecker] always denies `chatDelete` for
  /// everyone else, per syncroom_master_prompt.md Section 19.
  _i3.Future<void> deleteMessage(
    _i2.UuidValue roomId,
    _i2.UuidValue messageId,
  ) => caller.callServerEndpoint<void>(
    'chat',
    'deleteMessage',
    {
      'roomId': roomId,
      'messageId': messageId,
    },
  );
}

/// Round-trip clock sync — see syncroom_master_prompt.md Section 9. A plain
/// request/response RPC rather than a broadcast event, since each client
/// syncs independently against the server, not against each other.
/// {@category Endpoint}
class EndpointClock extends _i2.EndpointRef {
  EndpointClock(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'clock';

  _i3.Future<double> ping() => caller.callServerEndpoint<double>(
    'clock',
    'ping',
    {},
  );
}

/// Friend/contact system — see syncroom_master_prompt.md's Contact/Friend
/// section and Section 17 ("Friends online now").
/// {@category Endpoint}
class EndpointContacts extends _i2.EndpointRef {
  EndpointContacts(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'contacts';

  /// Username-prefix search, excluding the caller — for finding someone to
  /// add as a friend.
  _i3.Future<List<_i6.AppUserProfile>> searchUsers(String query) =>
      caller.callServerEndpoint<List<_i6.AppUserProfile>>(
        'contacts',
        'searchUsers',
        {'query': query},
      );

  /// Sends a friend request. If [targetUserId] already sent one to the
  /// caller, accepts that instead of creating a mirrored duplicate row.
  _i3.Future<_i7.Contact> sendRequest(_i2.UuidValue targetUserId) =>
      caller.callServerEndpoint<_i7.Contact>(
        'contacts',
        'sendRequest',
        {'targetUserId': targetUserId},
      );

  _i3.Future<_i7.Contact> acceptRequest(_i2.UuidValue contactId) =>
      caller.callServerEndpoint<_i7.Contact>(
        'contacts',
        'acceptRequest',
        {'contactId': contactId},
      );

  /// Declines an incoming request, cancels an outgoing one, or removes an
  /// existing friend — same operation from either side of the relationship.
  _i3.Future<void> removeContact(_i2.UuidValue contactId) =>
      caller.callServerEndpoint<void>(
        'contacts',
        'removeContact',
        {'contactId': contactId},
      );

  _i3.Future<_i7.Contact> blockUser(_i2.UuidValue targetUserId) =>
      caller.callServerEndpoint<_i7.Contact>(
        'contacts',
        'blockUser',
        {'targetUserId': targetUserId},
      );

  /// All contact rows touching the caller, in either direction — the client
  /// sorts these into friends / incoming requests / outgoing requests based
  /// on which side of [Contact.userId] the caller is on.
  _i3.Future<List<_i7.Contact>> getContacts() =>
      caller.callServerEndpoint<List<_i7.Contact>>(
        'contacts',
        'getContacts',
        {},
      );

  /// Accepted friends who currently have an active [RoomMember] row
  /// somewhere — "Friends online now" on the home screen (Section 17).
  _i3.Future<List<_i8.OnlineFriend>> getOnlineFriends() =>
      caller.callServerEndpoint<List<_i8.OnlineFriend>>(
        'contacts',
        'getOnlineFriends',
        {},
      );
}

/// Broadcasts desktop DJ-booth actions to the room and logs them for the
/// analytics summary — see syncroom_master_prompt.md's desktop DJ booth
/// section. Host/co-host/DJ only, same gate as [PlaybackEndpoint].
/// {@category Endpoint}
class EndpointDj extends _i2.EndpointRef {
  EndpointDj(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'dj';

  _i3.Future<void> broadcastCrossfade(
    _i2.UuidValue roomId,
    double position,
  ) => caller.callServerEndpoint<void>(
    'dj',
    'broadcastCrossfade',
    {
      'roomId': roomId,
      'position': position,
    },
  );

  _i3.Future<void> broadcastSync(
    _i2.UuidValue roomId,
    double pitchRatio,
  ) => caller.callServerEndpoint<void>(
    'dj',
    'broadcastSync',
    {
      'roomId': roomId,
      'pitchRatio': pitchRatio,
    },
  );

  _i3.Future<void> logTrackLoad(_i2.UuidValue roomId) =>
      caller.callServerEndpoint<void>(
        'dj',
        'logTrackLoad',
        {'roomId': roomId},
      );

  /// Action counts for the room's DJ booth sessions — the whole of "DJ
  /// analytics" at this scope: a real, queryable log, not a dashboard.
  _i3.Future<Map<String, int>> getAnalyticsSummary(_i2.UuidValue roomId) =>
      caller.callServerEndpoint<Map<String, int>>(
        'dj',
        'getAnalyticsSummary',
        {'roomId': roomId},
      );
}

/// Issues Livekit access tokens. The secret never leaves the server — see
/// syncroom_master_prompt.md Section 11. Requires `livekitUrl`,
/// `livekitApiKey`, `livekitApiSecret` in config/passwords.yaml, matching
/// the `livekit` service in docker-compose.yaml.
/// {@category Endpoint}
class EndpointLivekit extends _i2.EndpointRef {
  EndpointLivekit(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'livekit';

  _i3.Future<_i9.LivekitJoinInfo> getToken(_i2.UuidValue roomId) =>
      caller.callServerEndpoint<_i9.LivekitJoinInfo>(
        'livekit',
        'getToken',
        {'roomId': roomId},
      );
}

/// {@category Endpoint}
class EndpointNotifications extends _i2.EndpointRef {
  EndpointNotifications(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'notifications';

  _i3.Future<List<_i10.AppNotification>> getMyNotifications({
    required int limit,
  }) => caller.callServerEndpoint<List<_i10.AppNotification>>(
    'notifications',
    'getMyNotifications',
    {'limit': limit},
  );

  _i3.Future<int> unreadCount() => caller.callServerEndpoint<int>(
    'notifications',
    'unreadCount',
    {},
  );

  _i3.Future<void> markRead(_i2.UuidValue notificationId) =>
      caller.callServerEndpoint<void>(
        'notifications',
        'markRead',
        {'notificationId': notificationId},
      );

  _i3.Future<void> markAllRead() => caller.callServerEndpoint<void>(
    'notifications',
    'markAllRead',
    {},
  );

  /// Stored so [NotificationService] has somewhere to (eventually) push to —
  /// see its doc comment. Safe to call repeatedly as the token rotates.
  _i3.Future<void> registerFcmToken(String token) =>
      caller.callServerEndpoint<void>(
        'notifications',
        'registerFcmToken',
        {'token': token},
      );
}

/// Paid-room entry — see syncroom_master_prompt.md Section 20. Provisioned,
/// inactive at launch: every method is gated on
/// [FeatureFlagsService.paymentsEnabled], which reads `PAYMENTS_ENABLED`
/// from the environment and defaults to `false`.
/// {@category Endpoint}
class EndpointPayment extends _i2.EndpointRef {
  EndpointPayment(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'payment';

  /// Creates a pending [RoomPayment] row. Once a real Paystack/Stripe
  /// integration exists, this is where you'd call the provider's
  /// "initialize transaction" API and return its hosted checkout URL for
  /// the client to open in a WebView — see the payment flow diagram in
  /// Section 20.
  _i3.Future<_i11.RoomPayment> initiatePayment(_i2.UuidValue roomId) =>
      caller.callServerEndpoint<_i11.RoomPayment>(
        'payment',
        'initiatePayment',
        {'roomId': roomId},
      );

  _i3.Future<bool> hasCompletedPayment(_i2.UuidValue roomId) =>
      caller.callServerEndpoint<bool>(
        'payment',
        'hasCompletedPayment',
        {'roomId': roomId},
      );
}

/// Host-level room controls — changing the default permission set, per-member
/// overrides, roles, and force-mute. All host/co-host only; unlike
/// [PlaybackEndpoint]/[ChatEndpoint]/[QueueEndpoint], none of this is ever
/// delegable to a guest, so it's checked by role directly rather than
/// through [PermissionChecker].
/// {@category Endpoint}
class EndpointPermission extends _i2.EndpointRef {
  EndpointPermission(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'permission';

  _i3.Future<void> updateRoomPermissions(
    _i2.UuidValue roomId,
    _i12.RoomPermissions permissions,
  ) => caller.callServerEndpoint<void>(
    'permission',
    'updateRoomPermissions',
    {
      'roomId': roomId,
      'permissions': permissions,
    },
  );

  _i3.Future<void> updateMemberOverrides(
    _i2.UuidValue roomId,
    _i2.UuidValue targetUserId,
    Map<String, bool> overrides,
  ) => caller.callServerEndpoint<void>(
    'permission',
    'updateMemberOverrides',
    {
      'roomId': roomId,
      'targetUserId': targetUserId,
      'overrides': overrides,
    },
  );

  /// Host only — promoting/demoting co-hosts and DJs changes who else can
  /// grant permissions, so it isn't delegated to co-hosts.
  _i3.Future<void> changeRole(
    _i2.UuidValue roomId,
    _i2.UuidValue targetUserId,
    _i13.MemberRole newRole,
  ) => caller.callServerEndpoint<void>(
    'permission',
    'changeRole',
    {
      'roomId': roomId,
      'targetUserId': targetUserId,
      'newRole': newRole,
    },
  );

  /// Host/co-host only. The host itself can't be kicked. Marks the member
  /// [MemberPresenceStatus.kicked] and broadcasts so their own client shows
  /// the "removed from this room" screen and everyone else's roster drops
  /// them — see syncroom_master_prompt.md's presence table.
  _i3.Future<void> kickMember(
    _i2.UuidValue roomId,
    _i2.UuidValue targetUserId,
  ) => caller.callServerEndpoint<void>(
    'permission',
    'kickMember',
    {
      'roomId': roomId,
      'targetUserId': targetUserId,
    },
  );

  _i3.Future<void> forceMute(
    _i2.UuidValue roomId,
    _i2.UuidValue targetUserId,
  ) => caller.callServerEndpoint<void>(
    'permission',
    'forceMute',
    {
      'roomId': roomId,
      'targetUserId': targetUserId,
    },
  );
}

/// {@category Endpoint}
class EndpointPlayback extends _i2.EndpointRef {
  EndpointPlayback(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'playback';

  _i3.Future<void> play(
    _i2.UuidValue roomId, {
    required _i2.UuidValue trackId,
    required double positionMs,
  }) => caller.callServerEndpoint<void>(
    'playback',
    'play',
    {
      'roomId': roomId,
      'trackId': trackId,
      'positionMs': positionMs,
    },
  );

  _i3.Future<void> pause(
    _i2.UuidValue roomId, {
    required double positionMs,
  }) => caller.callServerEndpoint<void>(
    'playback',
    'pause',
    {
      'roomId': roomId,
      'positionMs': positionMs,
    },
  );

  _i3.Future<void> seek(
    _i2.UuidValue roomId, {
    required double positionMs,
  }) => caller.callServerEndpoint<void>(
    'playback',
    'seek',
    {
      'roomId': roomId,
      'positionMs': positionMs,
    },
  );

  /// Advances to the next unplayed queue item, ordered by [QueueItem.position].
  /// Broadcasts [PlaybackEndedEvent] if the queue is empty.
  _i3.Future<void> next(_i2.UuidValue roomId) =>
      caller.callServerEndpoint<void>(
        'playback',
        'next',
        {'roomId': roomId},
      );

  /// Host-only silent heartbeat, refreshed every 5s while playing. Keeps
  /// Redis primed so a rejoining client's snapshot has an accurate position
  /// without waiting for the next playback event. Does not broadcast.
  _i3.Future<void> sendHeartbeat(
    _i2.UuidValue roomId, {
    required _i2.UuidValue trackId,
    required double positionMs,
  }) => caller.callServerEndpoint<void>(
    'playback',
    'sendHeartbeat',
    {
      'roomId': roomId,
      'trackId': trackId,
      'positionMs': positionMs,
    },
  );
}

/// Playlist CRUD + track management. No tier limits yet — see
/// [SubscriptionTier]'s doc comment: everything is unlocked until
/// `FeatureFlagsService.PAYMENTS_ENABLED` exists.
/// {@category Endpoint}
class EndpointPlaylist extends _i2.EndpointRef {
  EndpointPlaylist(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'playlist';

  _i3.Future<_i14.Playlist> createPlaylist({
    required String name,
    String? description,
    required bool isPublic,
  }) => caller.callServerEndpoint<_i14.Playlist>(
    'playlist',
    'createPlaylist',
    {
      'name': name,
      'description': description,
      'isPublic': isPublic,
    },
  );

  _i3.Future<List<_i14.Playlist>> getMyPlaylists() =>
      caller.callServerEndpoint<List<_i14.Playlist>>(
        'playlist',
        'getMyPlaylists',
        {},
      );

  _i3.Future<_i15.PlaylistDetail> getPlaylist(_i2.UuidValue playlistId) =>
      caller.callServerEndpoint<_i15.PlaylistDetail>(
        'playlist',
        'getPlaylist',
        {'playlistId': playlistId},
      );

  _i3.Future<_i14.Playlist> updatePlaylist(
    _i2.UuidValue playlistId, {
    String? name,
    String? description,
    String? coverImageUrl,
    bool? isPublic,
  }) => caller.callServerEndpoint<_i14.Playlist>(
    'playlist',
    'updatePlaylist',
    {
      'playlistId': playlistId,
      'name': name,
      'description': description,
      'coverImageUrl': coverImageUrl,
      'isPublic': isPublic,
    },
  );

  _i3.Future<void> deletePlaylist(_i2.UuidValue playlistId) =>
      caller.callServerEndpoint<void>(
        'playlist',
        'deletePlaylist',
        {'playlistId': playlistId},
      );

  /// Finds an existing [Track] by source+sourceId or creates one, then
  /// appends it — mirrors [QueueEndpoint.add]'s track resolution.
  _i3.Future<_i16.PlaylistItem> addTrack(
    _i2.UuidValue playlistId, {
    required _i17.TrackSource source,
    required String sourceId,
    required String title,
    String? artist,
    String? albumArt,
    required int durationMs,
    String? streamUrl,
  }) => caller.callServerEndpoint<_i16.PlaylistItem>(
    'playlist',
    'addTrack',
    {
      'playlistId': playlistId,
      'source': source,
      'sourceId': sourceId,
      'title': title,
      'artist': artist,
      'albumArt': albumArt,
      'durationMs': durationMs,
      'streamUrl': streamUrl,
    },
  );

  _i3.Future<void> removeTrack(
    _i2.UuidValue playlistId,
    _i2.UuidValue itemId,
  ) => caller.callServerEndpoint<void>(
    'playlist',
    'removeTrack',
    {
      'playlistId': playlistId,
      'itemId': itemId,
    },
  );

  _i3.Future<void> reorderTrack(
    _i2.UuidValue playlistId,
    _i2.UuidValue itemId,
    int newPosition,
  ) => caller.callServerEndpoint<void>(
    'playlist',
    'reorderTrack',
    {
      'playlistId': playlistId,
      'itemId': itemId,
      'newPosition': newPosition,
    },
  );
}

/// {@category Endpoint}
class EndpointQueue extends _i2.EndpointRef {
  EndpointQueue(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'queue';

  /// Finds an existing [Track] by source+sourceId or creates one, then adds
  /// it to the end of the room's queue. The full track descriptor is passed
  /// in because the client typically just resolved it from a search result
  /// (YouTube/podcast) that isn't in our DB yet — see Section 10.
  _i3.Future<_i18.QueueItem> add(
    _i2.UuidValue roomId, {
    required _i17.TrackSource source,
    required String sourceId,
    required String title,
    String? artist,
    String? albumArt,
    required int durationMs,
    String? streamUrl,
  }) => caller.callServerEndpoint<_i18.QueueItem>(
    'queue',
    'add',
    {
      'roomId': roomId,
      'source': source,
      'sourceId': sourceId,
      'title': title,
      'artist': artist,
      'albumArt': albumArt,
      'durationMs': durationMs,
      'streamUrl': streamUrl,
    },
  );

  /// Host/co-host/DJ can remove anything; anyone can remove a track they
  /// added themselves.
  _i3.Future<void> remove(
    _i2.UuidValue roomId,
    _i2.UuidValue queueItemId,
  ) => caller.callServerEndpoint<void>(
    'queue',
    'remove',
    {
      'roomId': roomId,
      'queueItemId': queueItemId,
    },
  );

  /// Host/co-host/DJ only — reordering the whole queue is a host-level
  /// control, not covered by the per-guest permission flags in Section 19.
  _i3.Future<void> reorder(
    _i2.UuidValue roomId,
    _i2.UuidValue queueItemId,
    int newPosition,
  ) => caller.callServerEndpoint<void>(
    'queue',
    'reorder',
    {
      'roomId': roomId,
      'queueItemId': queueItemId,
      'newPosition': newPosition,
    },
  );
}

/// {@category Endpoint}
class EndpointRoom extends _i2.EndpointRef {
  EndpointRoom(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'room';

  _i3.Future<_i19.Room> createRoom({
    required String name,
    String? description,
    required _i20.RoomType type,
    required int maxListeners,
  }) => caller.callServerEndpoint<_i19.Room>(
    'room',
    'createRoom',
    {
      'name': name,
      'description': description,
      'type': type,
      'maxListeners': maxListeners,
    },
  );

  _i3.Future<_i19.Room?> getRoom(_i2.UuidValue roomId) =>
      caller.callServerEndpoint<_i19.Room?>(
        'room',
        'getRoom',
        {'roomId': roomId},
      );

  _i3.Future<_i19.Room?> getRoomByInviteCode(String inviteCode) =>
      caller.callServerEndpoint<_i19.Room?>(
        'room',
        'getRoomByInviteCode',
        {'inviteCode': inviteCode},
      );

  /// Rooms the caller has ever been a member of, most recently joined
  /// first — backs the "Your rooms" section of the home screen (see
  /// syncroom_master_prompt.md Section 17).
  _i3.Future<List<_i19.Room>> getMyRooms() =>
      caller.callServerEndpoint<List<_i19.Room>>(
        'room',
        'getMyRooms',
        {},
      );

  /// Joins (or rejoins) a room. Idempotent — safe to call again after a
  /// disconnect to flip the member back to active.
  _i3.Future<_i21.RoomMember> joinRoom(_i2.UuidValue roomId) =>
      caller.callServerEndpoint<_i21.RoomMember>(
        'room',
        'joinRoom',
        {'roomId': roomId},
      );

  /// Deliberate leave — distinct from a network disconnect, which is
  /// handled by [subscribe]'s cleanup instead.
  _i3.Future<void> leaveRoom(_i2.UuidValue roomId) =>
      caller.callServerEndpoint<void>(
        'room',
        'leaveRoom',
        {'roomId': roomId},
      );

  /// Host-only. Ends the room for everyone.
  _i3.Future<void> endRoom(_i2.UuidValue roomId) =>
      caller.callServerEndpoint<void>(
        'room',
        'endRoom',
        {'roomId': roomId},
      );

  /// Full state snapshot — call right after [subscribe] on first join, and
  /// again after any reconnect. See syncroom_master_prompt.md Section 13.
  _i3.Future<_i22.RoomSnapshot> getSnapshot(_i2.UuidValue roomId) =>
      caller.callServerEndpoint<_i22.RoomSnapshot>(
        'room',
        'getSnapshot',
        {'roomId': roomId},
      );

  /// The room's live event stream. One call per client per room — kept open
  /// for the room's lifetime and shared with any other open `Stream<T>`
  /// endpoint calls over the same multiplexed connection.
  _i3.Stream<_i23.RoomEvent> subscribe(_i2.UuidValue roomId) => caller
      .callStreamingServerEndpoint<_i3.Stream<_i23.RoomEvent>, _i23.RoomEvent>(
        'room',
        'subscribe',
        {'roomId': roomId},
        {},
      );
}

/// Powers the "Continue listening" resume card — see
/// syncroom_master_prompt.md Section 21.
/// {@category Endpoint}
class EndpointRoomSession extends _i2.EndpointRef {
  EndpointRoomSession(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'roomSession';

  /// Sent every 10s while a client is in a room, playing or not — see
  /// Section 21's heartbeat note. Cheap upsert; not gated on room
  /// membership since a stale/left client's last heartbeat is still useful
  /// resume data.
  _i3.Future<void> heartbeat(
    _i2.UuidValue roomId, {
    _i2.UuidValue? trackId,
    double? positionMs,
  }) => caller.callServerEndpoint<void>(
    'roomSession',
    'heartbeat',
    {
      'roomId': roomId,
      'trackId': trackId,
      'positionMs': positionMs,
    },
  );

  /// Null if there's no session, or the most recent one is older than 7
  /// days — see Section 21 ("Show 'Continue listening' card if lastActiveAt
  /// within 7 days").
  _i3.Future<_i24.LastSessionDetail?> getLastSession() =>
      caller.callServerEndpoint<_i24.LastSessionDetail?>(
        'roomSession',
        'getLastSession',
        {},
      );
}

/// Set scheduling — backs the home screen's "Upcoming sets" section
/// (Section 17) and the schedule-a-set flow. See
/// syncroom_master_prompt.md's ScheduledRoom model.
/// {@category Endpoint}
class EndpointSchedule extends _i2.EndpointRef {
  EndpointSchedule(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'schedule';

  _i3.Future<_i25.ScheduledRoom> createScheduledSet({
    required String title,
    required DateTime scheduledAt,
    String? description,
    String? coverImageUrl,
  }) => caller.callServerEndpoint<_i25.ScheduledRoom>(
    'schedule',
    'createScheduledSet',
    {
      'title': title,
      'scheduledAt': scheduledAt,
      'description': description,
      'coverImageUrl': coverImageUrl,
    },
  );

  /// The caller's own upcoming sets plus their accepted friends' — soonest
  /// first, past sets excluded. Backs "Upcoming sets" on the home screen.
  _i3.Future<List<_i26.UpcomingSetDetail>> getUpcomingSets() =>
      caller.callServerEndpoint<List<_i26.UpcomingSetDetail>>(
        'schedule',
        'getUpcomingSets',
        {},
      );

  _i3.Future<void> cancelScheduledSet(_i2.UuidValue id) =>
      caller.callServerEndpoint<void>(
        'schedule',
        'cancelScheduledSet',
        {'id': id},
      );
}

/// Manages the SyncRoom-specific [AppUserProfile], layered on top of the
/// Serverpod auth core identity (email/social sign-in, credentials).
/// {@category Endpoint}
class EndpointUserProfile extends _i2.EndpointRef {
  EndpointUserProfile(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'userProfile';

  /// Returns the caller's profile, or `null` if onboarding hasn't been
  /// completed yet.
  _i3.Future<_i6.AppUserProfile?> getMyProfile() =>
      caller.callServerEndpoint<_i6.AppUserProfile?>(
        'userProfile',
        'getMyProfile',
        {},
      );

  /// Batch lookup so the room UI can resolve display name/avatar for a
  /// member roster without one request per user.
  _i3.Future<List<_i6.AppUserProfile>> getProfilesByIds(
    List<_i2.UuidValue> userIds,
  ) => caller.callServerEndpoint<List<_i6.AppUserProfile>>(
    'userProfile',
    'getProfilesByIds',
    {'userIds': userIds},
  );

  _i3.Future<bool> isUsernameAvailable(String username) =>
      caller.callServerEndpoint<bool>(
        'userProfile',
        'isUsernameAvailable',
        {'username': username},
      );

  /// Creates the caller's profile. Idempotent — calling this again after a
  /// profile already exists just returns it unchanged.
  _i3.Future<_i6.AppUserProfile> completeOnboarding({
    required String username,
    required String displayName,
    String? avatarUrl,
  }) => caller.callServerEndpoint<_i6.AppUserProfile>(
    'userProfile',
    'completeOnboarding',
    {
      'username': username,
      'displayName': displayName,
      'avatarUrl': avatarUrl,
    },
  );

  /// Last step of onboarding — see syncroom_master_prompt.md Section 7
  /// ("Choose interests ... used to personalise home screen and discovery").
  _i3.Future<_i6.AppUserProfile> updateInterests(List<String> interests) =>
      caller.callServerEndpoint<_i6.AppUserProfile>(
        'userProfile',
        'updateInterests',
        {'interests': interests},
      );
}

/// Avatar-state signals only (mute glow, speaking glow, hand-raise queue).
/// Actual audio routing goes through Livekit directly, not through this
/// endpoint — see syncroom_master_prompt.md Section 11.
/// {@category Endpoint}
class EndpointVoiceUi extends _i2.EndpointRef {
  EndpointVoiceUi(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'voiceUi';

  _i3.Future<void> setMuted(
    _i2.UuidValue roomId,
    bool muted,
  ) => caller.callServerEndpoint<void>(
    'voiceUi',
    'setMuted',
    {
      'roomId': roomId,
      'muted': muted,
    },
  );

  /// Relayed from the client's Livekit speaker-detection callback.
  _i3.Future<void> setSpeaking(
    _i2.UuidValue roomId,
    bool isSpeaking,
  ) => caller.callServerEndpoint<void>(
    'voiceUi',
    'setSpeaking',
    {
      'roomId': roomId,
      'isSpeaking': isSpeaking,
    },
  );

  _i3.Future<void> raiseHand(_i2.UuidValue roomId) =>
      caller.callServerEndpoint<void>(
        'voiceUi',
        'raiseHand',
        {'roomId': roomId},
      );

  _i3.Future<void> approveSpeak(
    _i2.UuidValue roomId,
    _i2.UuidValue targetUserId,
  ) => caller.callServerEndpoint<void>(
    'voiceUi',
    'approveSpeak',
    {
      'roomId': roomId,
      'targetUserId': targetUserId,
    },
  );

  _i3.Future<void> denySpeak(
    _i2.UuidValue roomId,
    _i2.UuidValue targetUserId,
  ) => caller.callServerEndpoint<void>(
    'voiceUi',
    'denySpeak',
    {
      'roomId': roomId,
      'targetUserId': targetUserId,
    },
  );
}

class Modules {
  Modules(Client client) {
    serverpod_auth_idp = _i1.Caller(client);
    serverpod_auth_core = _i4.Caller(client);
  }

  late final _i1.Caller serverpod_auth_idp;

  late final _i4.Caller serverpod_auth_core;
}

class Client extends _i2.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    @Deprecated(
      'Use authKeyProvider instead. This will be removed in future releases.',
    )
    super.authenticationKeyManager,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _i2.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_i2.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
  }) : super(
         host,
         _i27.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
       ) {
    emailIdp = EndpointEmailIdp(this);
    guest = EndpointGuest(this);
    jwtRefresh = EndpointJwtRefresh(this);
    chat = EndpointChat(this);
    clock = EndpointClock(this);
    contacts = EndpointContacts(this);
    dj = EndpointDj(this);
    livekit = EndpointLivekit(this);
    notifications = EndpointNotifications(this);
    payment = EndpointPayment(this);
    permission = EndpointPermission(this);
    playback = EndpointPlayback(this);
    playlist = EndpointPlaylist(this);
    queue = EndpointQueue(this);
    room = EndpointRoom(this);
    roomSession = EndpointRoomSession(this);
    schedule = EndpointSchedule(this);
    userProfile = EndpointUserProfile(this);
    voiceUi = EndpointVoiceUi(this);
    modules = Modules(this);
  }

  late final EndpointEmailIdp emailIdp;

  late final EndpointGuest guest;

  late final EndpointJwtRefresh jwtRefresh;

  late final EndpointChat chat;

  late final EndpointClock clock;

  late final EndpointContacts contacts;

  late final EndpointDj dj;

  late final EndpointLivekit livekit;

  late final EndpointNotifications notifications;

  late final EndpointPayment payment;

  late final EndpointPermission permission;

  late final EndpointPlayback playback;

  late final EndpointPlaylist playlist;

  late final EndpointQueue queue;

  late final EndpointRoom room;

  late final EndpointRoomSession roomSession;

  late final EndpointSchedule schedule;

  late final EndpointUserProfile userProfile;

  late final EndpointVoiceUi voiceUi;

  late final Modules modules;

  @override
  Map<String, _i2.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'guest': guest,
    'jwtRefresh': jwtRefresh,
    'chat': chat,
    'clock': clock,
    'contacts': contacts,
    'dj': dj,
    'livekit': livekit,
    'notifications': notifications,
    'payment': payment,
    'permission': permission,
    'playback': playback,
    'playlist': playlist,
    'queue': queue,
    'room': room,
    'roomSession': roomSession,
    'schedule': schedule,
    'userProfile': userProfile,
    'voiceUi': voiceUi,
  };

  @override
  Map<String, _i2.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
