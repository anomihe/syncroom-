import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Creates the in-app notification row and (would) dispatch a push via FCM.
/// No Firebase project is configured yet, so [_sendPush] just logs — same
/// pattern as the email verification codes in server.dart. Swap that one
/// method out for a real `firebase_messaging`/Admin SDK call once a project
/// exists; nothing else in this class needs to change.
class NotificationService {
  const NotificationService();

  Future<AppNotification> notify(
    Session session, {
    required UuidValue userId,
    required NotificationType type,
    required String title,
    required String body,
    Map<String, String>? data,
  }) async {
    final notification = await AppNotification.db.insertRow(
      session,
      AppNotification(
        userId: userId,
        type: type,
        title: title,
        body: body,
        data: data,
      ),
    );

    await _sendPush(session, userId: userId, title: title, body: body);

    return notification;
  }

  Future<void> _sendPush(
    Session session, {
    required UuidValue userId,
    required String title,
    required String body,
  }) async {
    final profile = await AppUserProfile.db.findById(session, userId);
    final token = profile?.fcmToken;
    if (token == null) return;

    // NOTE: No Firebase project configured yet. Once one exists, replace
    // this with a real FCM send using [token].
    session.log('[FCM] Would push to $userId ($token): $title — $body');
  }
}
