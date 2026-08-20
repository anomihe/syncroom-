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
import 'package:serverpod/serverpod.dart' as _i1;
import '../auth/email_idp_endpoint.dart' as _i2;
import '../auth/guest_endpoint.dart' as _i3;
import '../auth/jwt_refresh_endpoint.dart' as _i4;
import '../endpoints/chat_endpoint.dart' as _i5;
import '../endpoints/clock_endpoint.dart' as _i6;
import '../endpoints/contacts_endpoint.dart' as _i7;
import '../endpoints/dj_endpoint.dart' as _i8;
import '../endpoints/livekit_endpoint.dart' as _i9;
import '../endpoints/notifications_endpoint.dart' as _i10;
import '../endpoints/payment_endpoint.dart' as _i11;
import '../endpoints/permission_endpoint.dart' as _i12;
import '../endpoints/playback_endpoint.dart' as _i13;
import '../endpoints/playlist_endpoint.dart' as _i14;
import '../endpoints/queue_endpoint.dart' as _i15;
import '../endpoints/room_endpoint.dart' as _i16;
import '../endpoints/room_session_endpoint.dart' as _i17;
import '../endpoints/schedule_endpoint.dart' as _i18;
import '../endpoints/user_profile_endpoint.dart' as _i19;
import '../endpoints/voice_ui_endpoint.dart' as _i20;
import 'package:syncroom_server/src/generated/values/room_permissions.dart'
    as _i21;
import 'package:syncroom_server/src/generated/enums/member_role.dart' as _i22;
import 'package:syncroom_server/src/generated/enums/track_source.dart' as _i23;
import 'package:syncroom_server/src/generated/enums/room_type.dart' as _i24;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _i25;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _i26;
import 'package:syncroom_server/src/generated/future_calls.dart' as _i27;
export 'future_calls.dart' show ServerpodFutureCallsGetter;

class Endpoints extends _i1.EndpointDispatch {
  @override
  void initializeEndpoints(_i1.Server server) {
    var endpoints = <String, _i1.Endpoint>{
      'emailIdp': _i2.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'guest': _i3.GuestEndpoint()
        ..initialize(
          server,
          'guest',
          null,
        ),
      'jwtRefresh': _i4.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'chat': _i5.ChatEndpoint()
        ..initialize(
          server,
          'chat',
          null,
        ),
      'clock': _i6.ClockEndpoint()
        ..initialize(
          server,
          'clock',
          null,
        ),
      'contacts': _i7.ContactsEndpoint()
        ..initialize(
          server,
          'contacts',
          null,
        ),
      'dj': _i8.DjEndpoint()
        ..initialize(
          server,
          'dj',
          null,
        ),
      'livekit': _i9.LivekitEndpoint()
        ..initialize(
          server,
          'livekit',
          null,
        ),
      'notifications': _i10.NotificationsEndpoint()
        ..initialize(
          server,
          'notifications',
          null,
        ),
      'payment': _i11.PaymentEndpoint()
        ..initialize(
          server,
          'payment',
          null,
        ),
      'permission': _i12.PermissionEndpoint()
        ..initialize(
          server,
          'permission',
          null,
        ),
      'playback': _i13.PlaybackEndpoint()
        ..initialize(
          server,
          'playback',
          null,
        ),
      'playlist': _i14.PlaylistEndpoint()
        ..initialize(
          server,
          'playlist',
          null,
        ),
      'queue': _i15.QueueEndpoint()
        ..initialize(
          server,
          'queue',
          null,
        ),
      'room': _i16.RoomEndpoint()
        ..initialize(
          server,
          'room',
          null,
        ),
      'roomSession': _i17.RoomSessionEndpoint()
        ..initialize(
          server,
          'roomSession',
          null,
        ),
      'schedule': _i18.ScheduleEndpoint()
        ..initialize(
          server,
          'schedule',
          null,
        ),
      'userProfile': _i19.UserProfileEndpoint()
        ..initialize(
          server,
          'userProfile',
          null,
        ),
      'voiceUi': _i20.VoiceUiEndpoint()
        ..initialize(
          server,
          'voiceUi',
          null,
        ),
    };
    connectors['emailIdp'] = _i1.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'login': _i1.MethodConnector(
          name: 'login',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'password': _i1.ParameterDescription(
              name: 'password',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint).login(
                session,
                email: params['email'],
                password: params['password'],
              ),
        ),
        'startRegistration': _i1.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _i1.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _i1.ParameterDescription(
              name: 'accountRequestId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _i1.ParameterDescription(
              name: 'verificationCode',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _i1.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _i1.ParameterDescription(
              name: 'registrationToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'password': _i1.ParameterDescription(
              name: 'password',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _i1.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _i1.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _i1.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _i1.ParameterDescription(
              name: 'verificationCode',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _i1.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _i1.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'newPassword': _i1.ParameterDescription(
              name: 'newPassword',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _i1.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['guest'] = _i1.EndpointConnector(
      name: 'guest',
      endpoint: endpoints['guest']!,
      methodConnectors: {
        'createGuestSession': _i1.MethodConnector(
          name: 'createGuestSession',
          params: {
            'inviteCode': _i1.ParameterDescription(
              name: 'inviteCode',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'displayName': _i1.ParameterDescription(
              name: 'displayName',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['guest'] as _i3.GuestEndpoint).createGuestSession(
                    session,
                    inviteCode: params['inviteCode'],
                    displayName: params['displayName'],
                  ),
        ),
      },
    );
    connectors['jwtRefresh'] = _i1.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _i1.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _i1.ParameterDescription(
              name: 'refreshToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['jwtRefresh'] as _i4.JwtRefreshEndpoint)
                  .refreshAccessToken(
                    session,
                    refreshToken: params['refreshToken'],
                  ),
        ),
      },
    );
    connectors['chat'] = _i1.EndpointConnector(
      name: 'chat',
      endpoint: endpoints['chat']!,
      methodConnectors: {
        'sendMessage': _i1.MethodConnector(
          name: 'sendMessage',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'content': _i1.ParameterDescription(
              name: 'content',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['chat'] as _i5.ChatEndpoint).sendMessage(
                session,
                params['roomId'],
                params['content'],
              ),
        ),
        'sendReaction': _i1.MethodConnector(
          name: 'sendReaction',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'emoji': _i1.ParameterDescription(
              name: 'emoji',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['chat'] as _i5.ChatEndpoint).sendReaction(
                session,
                params['roomId'],
                params['emoji'],
              ),
        ),
        'deleteMessage': _i1.MethodConnector(
          name: 'deleteMessage',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'messageId': _i1.ParameterDescription(
              name: 'messageId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['chat'] as _i5.ChatEndpoint).deleteMessage(
                session,
                params['roomId'],
                params['messageId'],
              ),
        ),
      },
    );
    connectors['clock'] = _i1.EndpointConnector(
      name: 'clock',
      endpoint: endpoints['clock']!,
      methodConnectors: {
        'ping': _i1.MethodConnector(
          name: 'ping',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['clock'] as _i6.ClockEndpoint).ping(session),
        ),
      },
    );
    connectors['contacts'] = _i1.EndpointConnector(
      name: 'contacts',
      endpoint: endpoints['contacts']!,
      methodConnectors: {
        'searchUsers': _i1.MethodConnector(
          name: 'searchUsers',
          params: {
            'query': _i1.ParameterDescription(
              name: 'query',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['contacts'] as _i7.ContactsEndpoint).searchUsers(
                    session,
                    params['query'],
                  ),
        ),
        'sendRequest': _i1.MethodConnector(
          name: 'sendRequest',
          params: {
            'targetUserId': _i1.ParameterDescription(
              name: 'targetUserId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['contacts'] as _i7.ContactsEndpoint).sendRequest(
                    session,
                    params['targetUserId'],
                  ),
        ),
        'acceptRequest': _i1.MethodConnector(
          name: 'acceptRequest',
          params: {
            'contactId': _i1.ParameterDescription(
              name: 'contactId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['contacts'] as _i7.ContactsEndpoint).acceptRequest(
                    session,
                    params['contactId'],
                  ),
        ),
        'removeContact': _i1.MethodConnector(
          name: 'removeContact',
          params: {
            'contactId': _i1.ParameterDescription(
              name: 'contactId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['contacts'] as _i7.ContactsEndpoint).removeContact(
                    session,
                    params['contactId'],
                  ),
        ),
        'blockUser': _i1.MethodConnector(
          name: 'blockUser',
          params: {
            'targetUserId': _i1.ParameterDescription(
              name: 'targetUserId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['contacts'] as _i7.ContactsEndpoint).blockUser(
                    session,
                    params['targetUserId'],
                  ),
        ),
        'getContacts': _i1.MethodConnector(
          name: 'getContacts',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['contacts'] as _i7.ContactsEndpoint)
                  .getContacts(session),
        ),
        'getOnlineFriends': _i1.MethodConnector(
          name: 'getOnlineFriends',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['contacts'] as _i7.ContactsEndpoint)
                  .getOnlineFriends(session),
        ),
      },
    );
    connectors['dj'] = _i1.EndpointConnector(
      name: 'dj',
      endpoint: endpoints['dj']!,
      methodConnectors: {
        'broadcastCrossfade': _i1.MethodConnector(
          name: 'broadcastCrossfade',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'position': _i1.ParameterDescription(
              name: 'position',
              type: _i1.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dj'] as _i8.DjEndpoint).broadcastCrossfade(
                session,
                params['roomId'],
                params['position'],
              ),
        ),
        'broadcastSync': _i1.MethodConnector(
          name: 'broadcastSync',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'pitchRatio': _i1.ParameterDescription(
              name: 'pitchRatio',
              type: _i1.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dj'] as _i8.DjEndpoint).broadcastSync(
                session,
                params['roomId'],
                params['pitchRatio'],
              ),
        ),
        'logTrackLoad': _i1.MethodConnector(
          name: 'logTrackLoad',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dj'] as _i8.DjEndpoint).logTrackLoad(
                session,
                params['roomId'],
              ),
        ),
        'getAnalyticsSummary': _i1.MethodConnector(
          name: 'getAnalyticsSummary',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['dj'] as _i8.DjEndpoint).getAnalyticsSummary(
                    session,
                    params['roomId'],
                  ),
        ),
      },
    );
    connectors['livekit'] = _i1.EndpointConnector(
      name: 'livekit',
      endpoint: endpoints['livekit']!,
      methodConnectors: {
        'getToken': _i1.MethodConnector(
          name: 'getToken',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['livekit'] as _i9.LivekitEndpoint).getToken(
                session,
                params['roomId'],
              ),
        ),
      },
    );
    connectors['notifications'] = _i1.EndpointConnector(
      name: 'notifications',
      endpoint: endpoints['notifications']!,
      methodConnectors: {
        'getMyNotifications': _i1.MethodConnector(
          name: 'getMyNotifications',
          params: {
            'limit': _i1.ParameterDescription(
              name: 'limit',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notifications'] as _i10.NotificationsEndpoint)
                      .getMyNotifications(
                        session,
                        limit: params['limit'],
                      ),
        ),
        'unreadCount': _i1.MethodConnector(
          name: 'unreadCount',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notifications'] as _i10.NotificationsEndpoint)
                      .unreadCount(session),
        ),
        'markRead': _i1.MethodConnector(
          name: 'markRead',
          params: {
            'notificationId': _i1.ParameterDescription(
              name: 'notificationId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notifications'] as _i10.NotificationsEndpoint)
                      .markRead(
                        session,
                        params['notificationId'],
                      ),
        ),
        'markAllRead': _i1.MethodConnector(
          name: 'markAllRead',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notifications'] as _i10.NotificationsEndpoint)
                      .markAllRead(session),
        ),
        'registerFcmToken': _i1.MethodConnector(
          name: 'registerFcmToken',
          params: {
            'token': _i1.ParameterDescription(
              name: 'token',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notifications'] as _i10.NotificationsEndpoint)
                      .registerFcmToken(
                        session,
                        params['token'],
                      ),
        ),
      },
    );
    connectors['payment'] = _i1.EndpointConnector(
      name: 'payment',
      endpoint: endpoints['payment']!,
      methodConnectors: {
        'initiatePayment': _i1.MethodConnector(
          name: 'initiatePayment',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['payment'] as _i11.PaymentEndpoint)
                  .initiatePayment(
                    session,
                    params['roomId'],
                  ),
        ),
        'hasCompletedPayment': _i1.MethodConnector(
          name: 'hasCompletedPayment',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['payment'] as _i11.PaymentEndpoint)
                  .hasCompletedPayment(
                    session,
                    params['roomId'],
                  ),
        ),
      },
    );
    connectors['permission'] = _i1.EndpointConnector(
      name: 'permission',
      endpoint: endpoints['permission']!,
      methodConnectors: {
        'updateRoomPermissions': _i1.MethodConnector(
          name: 'updateRoomPermissions',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'permissions': _i1.ParameterDescription(
              name: 'permissions',
              type: _i1.getType<_i21.RoomPermissions>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['permission'] as _i12.PermissionEndpoint)
                  .updateRoomPermissions(
                    session,
                    params['roomId'],
                    params['permissions'],
                  ),
        ),
        'updateMemberOverrides': _i1.MethodConnector(
          name: 'updateMemberOverrides',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'targetUserId': _i1.ParameterDescription(
              name: 'targetUserId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'overrides': _i1.ParameterDescription(
              name: 'overrides',
              type: _i1.getType<Map<String, bool>>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['permission'] as _i12.PermissionEndpoint)
                  .updateMemberOverrides(
                    session,
                    params['roomId'],
                    params['targetUserId'],
                    params['overrides'],
                  ),
        ),
        'changeRole': _i1.MethodConnector(
          name: 'changeRole',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'targetUserId': _i1.ParameterDescription(
              name: 'targetUserId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'newRole': _i1.ParameterDescription(
              name: 'newRole',
              type: _i1.getType<_i22.MemberRole>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['permission'] as _i12.PermissionEndpoint)
                  .changeRole(
                    session,
                    params['roomId'],
                    params['targetUserId'],
                    params['newRole'],
                  ),
        ),
        'kickMember': _i1.MethodConnector(
          name: 'kickMember',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'targetUserId': _i1.ParameterDescription(
              name: 'targetUserId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['permission'] as _i12.PermissionEndpoint)
                  .kickMember(
                    session,
                    params['roomId'],
                    params['targetUserId'],
                  ),
        ),
        'forceMute': _i1.MethodConnector(
          name: 'forceMute',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'targetUserId': _i1.ParameterDescription(
              name: 'targetUserId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['permission'] as _i12.PermissionEndpoint)
                  .forceMute(
                    session,
                    params['roomId'],
                    params['targetUserId'],
                  ),
        ),
      },
    );
    connectors['playback'] = _i1.EndpointConnector(
      name: 'playback',
      endpoint: endpoints['playback']!,
      methodConnectors: {
        'play': _i1.MethodConnector(
          name: 'play',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'trackId': _i1.ParameterDescription(
              name: 'trackId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'positionMs': _i1.ParameterDescription(
              name: 'positionMs',
              type: _i1.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['playback'] as _i13.PlaybackEndpoint).play(
                session,
                params['roomId'],
                trackId: params['trackId'],
                positionMs: params['positionMs'],
              ),
        ),
        'pause': _i1.MethodConnector(
          name: 'pause',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'positionMs': _i1.ParameterDescription(
              name: 'positionMs',
              type: _i1.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['playback'] as _i13.PlaybackEndpoint).pause(
                session,
                params['roomId'],
                positionMs: params['positionMs'],
              ),
        ),
        'seek': _i1.MethodConnector(
          name: 'seek',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'positionMs': _i1.ParameterDescription(
              name: 'positionMs',
              type: _i1.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['playback'] as _i13.PlaybackEndpoint).seek(
                session,
                params['roomId'],
                positionMs: params['positionMs'],
              ),
        ),
        'next': _i1.MethodConnector(
          name: 'next',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['playback'] as _i13.PlaybackEndpoint).next(
                session,
                params['roomId'],
              ),
        ),
        'sendHeartbeat': _i1.MethodConnector(
          name: 'sendHeartbeat',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'trackId': _i1.ParameterDescription(
              name: 'trackId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'positionMs': _i1.ParameterDescription(
              name: 'positionMs',
              type: _i1.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['playback'] as _i13.PlaybackEndpoint)
                  .sendHeartbeat(
                    session,
                    params['roomId'],
                    trackId: params['trackId'],
                    positionMs: params['positionMs'],
                  ),
        ),
      },
    );
    connectors['playlist'] = _i1.EndpointConnector(
      name: 'playlist',
      endpoint: endpoints['playlist']!,
      methodConnectors: {
        'createPlaylist': _i1.MethodConnector(
          name: 'createPlaylist',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'description': _i1.ParameterDescription(
              name: 'description',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'isPublic': _i1.ParameterDescription(
              name: 'isPublic',
              type: _i1.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['playlist'] as _i14.PlaylistEndpoint)
                  .createPlaylist(
                    session,
                    name: params['name'],
                    description: params['description'],
                    isPublic: params['isPublic'],
                  ),
        ),
        'getMyPlaylists': _i1.MethodConnector(
          name: 'getMyPlaylists',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['playlist'] as _i14.PlaylistEndpoint)
                  .getMyPlaylists(session),
        ),
        'getPlaylist': _i1.MethodConnector(
          name: 'getPlaylist',
          params: {
            'playlistId': _i1.ParameterDescription(
              name: 'playlistId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['playlist'] as _i14.PlaylistEndpoint).getPlaylist(
                    session,
                    params['playlistId'],
                  ),
        ),
        'updatePlaylist': _i1.MethodConnector(
          name: 'updatePlaylist',
          params: {
            'playlistId': _i1.ParameterDescription(
              name: 'playlistId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'description': _i1.ParameterDescription(
              name: 'description',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'coverImageUrl': _i1.ParameterDescription(
              name: 'coverImageUrl',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'isPublic': _i1.ParameterDescription(
              name: 'isPublic',
              type: _i1.getType<bool?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['playlist'] as _i14.PlaylistEndpoint)
                  .updatePlaylist(
                    session,
                    params['playlistId'],
                    name: params['name'],
                    description: params['description'],
                    coverImageUrl: params['coverImageUrl'],
                    isPublic: params['isPublic'],
                  ),
        ),
        'deletePlaylist': _i1.MethodConnector(
          name: 'deletePlaylist',
          params: {
            'playlistId': _i1.ParameterDescription(
              name: 'playlistId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['playlist'] as _i14.PlaylistEndpoint)
                  .deletePlaylist(
                    session,
                    params['playlistId'],
                  ),
        ),
        'addTrack': _i1.MethodConnector(
          name: 'addTrack',
          params: {
            'playlistId': _i1.ParameterDescription(
              name: 'playlistId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'source': _i1.ParameterDescription(
              name: 'source',
              type: _i1.getType<_i23.TrackSource>(),
              nullable: false,
            ),
            'sourceId': _i1.ParameterDescription(
              name: 'sourceId',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'title': _i1.ParameterDescription(
              name: 'title',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'artist': _i1.ParameterDescription(
              name: 'artist',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'albumArt': _i1.ParameterDescription(
              name: 'albumArt',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'durationMs': _i1.ParameterDescription(
              name: 'durationMs',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'streamUrl': _i1.ParameterDescription(
              name: 'streamUrl',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['playlist'] as _i14.PlaylistEndpoint).addTrack(
                    session,
                    params['playlistId'],
                    source: params['source'],
                    sourceId: params['sourceId'],
                    title: params['title'],
                    artist: params['artist'],
                    albumArt: params['albumArt'],
                    durationMs: params['durationMs'],
                    streamUrl: params['streamUrl'],
                  ),
        ),
        'removeTrack': _i1.MethodConnector(
          name: 'removeTrack',
          params: {
            'playlistId': _i1.ParameterDescription(
              name: 'playlistId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'itemId': _i1.ParameterDescription(
              name: 'itemId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['playlist'] as _i14.PlaylistEndpoint).removeTrack(
                    session,
                    params['playlistId'],
                    params['itemId'],
                  ),
        ),
        'reorderTrack': _i1.MethodConnector(
          name: 'reorderTrack',
          params: {
            'playlistId': _i1.ParameterDescription(
              name: 'playlistId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'itemId': _i1.ParameterDescription(
              name: 'itemId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'newPosition': _i1.ParameterDescription(
              name: 'newPosition',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['playlist'] as _i14.PlaylistEndpoint).reorderTrack(
                    session,
                    params['playlistId'],
                    params['itemId'],
                    params['newPosition'],
                  ),
        ),
      },
    );
    connectors['queue'] = _i1.EndpointConnector(
      name: 'queue',
      endpoint: endpoints['queue']!,
      methodConnectors: {
        'add': _i1.MethodConnector(
          name: 'add',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'source': _i1.ParameterDescription(
              name: 'source',
              type: _i1.getType<_i23.TrackSource>(),
              nullable: false,
            ),
            'sourceId': _i1.ParameterDescription(
              name: 'sourceId',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'title': _i1.ParameterDescription(
              name: 'title',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'artist': _i1.ParameterDescription(
              name: 'artist',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'albumArt': _i1.ParameterDescription(
              name: 'albumArt',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'durationMs': _i1.ParameterDescription(
              name: 'durationMs',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'streamUrl': _i1.ParameterDescription(
              name: 'streamUrl',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['queue'] as _i15.QueueEndpoint).add(
                session,
                params['roomId'],
                source: params['source'],
                sourceId: params['sourceId'],
                title: params['title'],
                artist: params['artist'],
                albumArt: params['albumArt'],
                durationMs: params['durationMs'],
                streamUrl: params['streamUrl'],
              ),
        ),
        'remove': _i1.MethodConnector(
          name: 'remove',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'queueItemId': _i1.ParameterDescription(
              name: 'queueItemId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['queue'] as _i15.QueueEndpoint).remove(
                session,
                params['roomId'],
                params['queueItemId'],
              ),
        ),
        'reorder': _i1.MethodConnector(
          name: 'reorder',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'queueItemId': _i1.ParameterDescription(
              name: 'queueItemId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'newPosition': _i1.ParameterDescription(
              name: 'newPosition',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['queue'] as _i15.QueueEndpoint).reorder(
                session,
                params['roomId'],
                params['queueItemId'],
                params['newPosition'],
              ),
        ),
      },
    );
    connectors['room'] = _i1.EndpointConnector(
      name: 'room',
      endpoint: endpoints['room']!,
      methodConnectors: {
        'createRoom': _i1.MethodConnector(
          name: 'createRoom',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'description': _i1.ParameterDescription(
              name: 'description',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'type': _i1.ParameterDescription(
              name: 'type',
              type: _i1.getType<_i24.RoomType>(),
              nullable: false,
            ),
            'maxListeners': _i1.ParameterDescription(
              name: 'maxListeners',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['room'] as _i16.RoomEndpoint).createRoom(
                session,
                name: params['name'],
                description: params['description'],
                type: params['type'],
                maxListeners: params['maxListeners'],
              ),
        ),
        'getRoom': _i1.MethodConnector(
          name: 'getRoom',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['room'] as _i16.RoomEndpoint).getRoom(
                session,
                params['roomId'],
              ),
        ),
        'getRoomByInviteCode': _i1.MethodConnector(
          name: 'getRoomByInviteCode',
          params: {
            'inviteCode': _i1.ParameterDescription(
              name: 'inviteCode',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['room'] as _i16.RoomEndpoint).getRoomByInviteCode(
                    session,
                    params['inviteCode'],
                  ),
        ),
        'getMyRooms': _i1.MethodConnector(
          name: 'getMyRooms',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['room'] as _i16.RoomEndpoint).getMyRooms(session),
        ),
        'joinRoom': _i1.MethodConnector(
          name: 'joinRoom',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['room'] as _i16.RoomEndpoint).joinRoom(
                session,
                params['roomId'],
              ),
        ),
        'leaveRoom': _i1.MethodConnector(
          name: 'leaveRoom',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['room'] as _i16.RoomEndpoint).leaveRoom(
                session,
                params['roomId'],
              ),
        ),
        'endRoom': _i1.MethodConnector(
          name: 'endRoom',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['room'] as _i16.RoomEndpoint).endRoom(
                session,
                params['roomId'],
              ),
        ),
        'getSnapshot': _i1.MethodConnector(
          name: 'getSnapshot',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['room'] as _i16.RoomEndpoint).getSnapshot(
                session,
                params['roomId'],
              ),
        ),
        'subscribe': _i1.MethodStreamConnector(
          name: 'subscribe',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _i1.MethodStreamReturnType.streamType,
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['room'] as _i16.RoomEndpoint).subscribe(
                session,
                params['roomId'],
              ),
        ),
      },
    );
    connectors['roomSession'] = _i1.EndpointConnector(
      name: 'roomSession',
      endpoint: endpoints['roomSession']!,
      methodConnectors: {
        'heartbeat': _i1.MethodConnector(
          name: 'heartbeat',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'trackId': _i1.ParameterDescription(
              name: 'trackId',
              type: _i1.getType<_i1.UuidValue?>(),
              nullable: true,
            ),
            'positionMs': _i1.ParameterDescription(
              name: 'positionMs',
              type: _i1.getType<double?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['roomSession'] as _i17.RoomSessionEndpoint)
                  .heartbeat(
                    session,
                    params['roomId'],
                    trackId: params['trackId'],
                    positionMs: params['positionMs'],
                  ),
        ),
        'getLastSession': _i1.MethodConnector(
          name: 'getLastSession',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['roomSession'] as _i17.RoomSessionEndpoint)
                  .getLastSession(session),
        ),
      },
    );
    connectors['schedule'] = _i1.EndpointConnector(
      name: 'schedule',
      endpoint: endpoints['schedule']!,
      methodConnectors: {
        'createScheduledSet': _i1.MethodConnector(
          name: 'createScheduledSet',
          params: {
            'title': _i1.ParameterDescription(
              name: 'title',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'scheduledAt': _i1.ParameterDescription(
              name: 'scheduledAt',
              type: _i1.getType<DateTime>(),
              nullable: false,
            ),
            'description': _i1.ParameterDescription(
              name: 'description',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'coverImageUrl': _i1.ParameterDescription(
              name: 'coverImageUrl',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['schedule'] as _i18.ScheduleEndpoint)
                  .createScheduledSet(
                    session,
                    title: params['title'],
                    scheduledAt: params['scheduledAt'],
                    description: params['description'],
                    coverImageUrl: params['coverImageUrl'],
                  ),
        ),
        'getUpcomingSets': _i1.MethodConnector(
          name: 'getUpcomingSets',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['schedule'] as _i18.ScheduleEndpoint)
                  .getUpcomingSets(session),
        ),
        'cancelScheduledSet': _i1.MethodConnector(
          name: 'cancelScheduledSet',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['schedule'] as _i18.ScheduleEndpoint)
                  .cancelScheduledSet(
                    session,
                    params['id'],
                  ),
        ),
      },
    );
    connectors['userProfile'] = _i1.EndpointConnector(
      name: 'userProfile',
      endpoint: endpoints['userProfile']!,
      methodConnectors: {
        'getMyProfile': _i1.MethodConnector(
          name: 'getMyProfile',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['userProfile'] as _i19.UserProfileEndpoint)
                  .getMyProfile(session),
        ),
        'getProfilesByIds': _i1.MethodConnector(
          name: 'getProfilesByIds',
          params: {
            'userIds': _i1.ParameterDescription(
              name: 'userIds',
              type: _i1.getType<List<_i1.UuidValue>>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['userProfile'] as _i19.UserProfileEndpoint)
                  .getProfilesByIds(
                    session,
                    params['userIds'],
                  ),
        ),
        'isUsernameAvailable': _i1.MethodConnector(
          name: 'isUsernameAvailable',
          params: {
            'username': _i1.ParameterDescription(
              name: 'username',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['userProfile'] as _i19.UserProfileEndpoint)
                  .isUsernameAvailable(
                    session,
                    params['username'],
                  ),
        ),
        'completeOnboarding': _i1.MethodConnector(
          name: 'completeOnboarding',
          params: {
            'username': _i1.ParameterDescription(
              name: 'username',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'displayName': _i1.ParameterDescription(
              name: 'displayName',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'avatarUrl': _i1.ParameterDescription(
              name: 'avatarUrl',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['userProfile'] as _i19.UserProfileEndpoint)
                  .completeOnboarding(
                    session,
                    username: params['username'],
                    displayName: params['displayName'],
                    avatarUrl: params['avatarUrl'],
                  ),
        ),
        'updateInterests': _i1.MethodConnector(
          name: 'updateInterests',
          params: {
            'interests': _i1.ParameterDescription(
              name: 'interests',
              type: _i1.getType<List<String>>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['userProfile'] as _i19.UserProfileEndpoint)
                  .updateInterests(
                    session,
                    params['interests'],
                  ),
        ),
      },
    );
    connectors['voiceUi'] = _i1.EndpointConnector(
      name: 'voiceUi',
      endpoint: endpoints['voiceUi']!,
      methodConnectors: {
        'setMuted': _i1.MethodConnector(
          name: 'setMuted',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'muted': _i1.ParameterDescription(
              name: 'muted',
              type: _i1.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['voiceUi'] as _i20.VoiceUiEndpoint).setMuted(
                    session,
                    params['roomId'],
                    params['muted'],
                  ),
        ),
        'setSpeaking': _i1.MethodConnector(
          name: 'setSpeaking',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'isSpeaking': _i1.ParameterDescription(
              name: 'isSpeaking',
              type: _i1.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['voiceUi'] as _i20.VoiceUiEndpoint).setSpeaking(
                    session,
                    params['roomId'],
                    params['isSpeaking'],
                  ),
        ),
        'raiseHand': _i1.MethodConnector(
          name: 'raiseHand',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['voiceUi'] as _i20.VoiceUiEndpoint).raiseHand(
                    session,
                    params['roomId'],
                  ),
        ),
        'approveSpeak': _i1.MethodConnector(
          name: 'approveSpeak',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'targetUserId': _i1.ParameterDescription(
              name: 'targetUserId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['voiceUi'] as _i20.VoiceUiEndpoint).approveSpeak(
                    session,
                    params['roomId'],
                    params['targetUserId'],
                  ),
        ),
        'denySpeak': _i1.MethodConnector(
          name: 'denySpeak',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'targetUserId': _i1.ParameterDescription(
              name: 'targetUserId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['voiceUi'] as _i20.VoiceUiEndpoint).denySpeak(
                    session,
                    params['roomId'],
                    params['targetUserId'],
                  ),
        ),
      },
    );
    modules['serverpod_auth_idp'] = _i25.Endpoints()
      ..initializeEndpoints(server);
    modules['serverpod_auth_core'] = _i26.Endpoints()
      ..initializeEndpoints(server);
  }

  @override
  _i1.FutureCallDispatch? get futureCalls {
    return _i27.FutureCalls();
  }
}
