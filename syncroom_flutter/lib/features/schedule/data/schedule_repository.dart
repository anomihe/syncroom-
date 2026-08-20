import 'package:syncroom_client/syncroom_client.dart';

import '../../../main.dart';

class ScheduleRepository {
  const ScheduleRepository();

  Future<ScheduledRoom> createScheduledSet({
    required String title,
    required DateTime scheduledAt,
    String? description,
    String? coverImageUrl,
  }) => client.schedule.createScheduledSet(
    title: title,
    scheduledAt: scheduledAt,
    description: description,
    coverImageUrl: coverImageUrl,
  );

  Future<List<UpcomingSetDetail>> getUpcomingSets() =>
      client.schedule.getUpcomingSets();

  Future<void> cancelScheduledSet(UuidValue id) =>
      client.schedule.cancelScheduledSet(id);
}
