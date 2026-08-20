import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

class NotificationsEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<AppUserProfile> _requireProfile(Session session) async {
    final authUserId = session.authenticated!.authUserId;
    final profile = await AppUserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (profile == null) {
      throw ProfileNotFoundException(message: 'Complete onboarding first.');
    }
    return profile;
  }

  Future<List<AppNotification>> getMyNotifications(
    Session session, {
    int limit = 50,
  }) async {
    final me = await _requireProfile(session);
    return AppNotification.db.find(
      session,
      where: (t) => t.userId.equals(me.id!),
      orderBy: (t) => t.createdAt,
      orderDescending: true,
      limit: limit,
    );
  }

  Future<int> unreadCount(Session session) async {
    final me = await _requireProfile(session);
    return AppNotification.db.count(
      session,
      where: (t) => t.userId.equals(me.id!) & t.isRead.equals(false),
    );
  }

  Future<void> markRead(Session session, UuidValue notificationId) async {
    final me = await _requireProfile(session);
    final notification = await AppNotification.db.findById(session, notificationId);
    if (notification == null || notification.userId != me.id) return;
    await AppNotification.db.updateRow(session, notification.copyWith(isRead: true));
  }

  Future<void> markAllRead(Session session) async {
    final me = await _requireProfile(session);
    final unread = await AppNotification.db.find(
      session,
      where: (t) => t.userId.equals(me.id!) & t.isRead.equals(false),
    );
    for (final notification in unread) {
      await AppNotification.db.updateRow(session, notification.copyWith(isRead: true));
    }
  }

  /// Stored so [NotificationService] has somewhere to (eventually) push to —
  /// see its doc comment. Safe to call repeatedly as the token rotates.
  Future<void> registerFcmToken(Session session, String token) async {
    final me = await _requireProfile(session);
    await AppUserProfile.db.updateRow(session, me.copyWith(fcmToken: token));
  }
}
