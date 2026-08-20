import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:syncroom_client/syncroom_client.dart';

import '../../data/notifications_repository.dart';

final notificationsRepositoryProvider = Provider<NotificationsRepository>(
  (ref) => const NotificationsRepository(),
);

final notificationsProvider = FutureProvider<List<AppNotification>>((ref) {
  return ref.read(notificationsRepositoryProvider).getMyNotifications();
});

final unreadNotificationCountProvider = FutureProvider<int>((ref) {
  return ref.read(notificationsRepositoryProvider).unreadCount();
});
