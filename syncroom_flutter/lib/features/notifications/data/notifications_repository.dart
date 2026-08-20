import 'package:syncroom_client/syncroom_client.dart';

import '../../../main.dart';

class NotificationsRepository {
  const NotificationsRepository();

  Future<List<AppNotification>> getMyNotifications({int limit = 50}) =>
      client.notifications.getMyNotifications(limit: limit);

  Future<int> unreadCount() => client.notifications.unreadCount();

  Future<void> markRead(UuidValue notificationId) =>
      client.notifications.markRead(notificationId);

  Future<void> markAllRead() => client.notifications.markAllRead();

  Future<void> registerFcmToken(String token) =>
      client.notifications.registerFcmToken(token);
}
