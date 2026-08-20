import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:syncroom_client/syncroom_client.dart';

import '../../data/schedule_repository.dart';

final scheduleRepositoryProvider = Provider<ScheduleRepository>(
  (ref) => const ScheduleRepository(),
);

/// Backs the "Upcoming sets" section of the home screen — see
/// syncroom_master_prompt.md Section 17.
final upcomingSetsProvider = FutureProvider<List<UpcomingSetDetail>>((ref) {
  return ref.read(scheduleRepositoryProvider).getUpcomingSets();
});
