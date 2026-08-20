import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/clock_sync_engine.dart';

/// One [ClockSyncEngine] per app session — the offset is a property of this
/// device's connection to the server, not of any particular room.
final clockSyncEngineProvider = Provider<ClockSyncEngine>(
  (ref) => ClockSyncEngine(),
);
