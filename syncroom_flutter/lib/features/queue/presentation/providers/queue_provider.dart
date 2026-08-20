import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/queue_repository.dart';

final queueRepositoryProvider = Provider<QueueRepository>(
  (ref) => const QueueRepository(),
);
