import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/playback_repository.dart';

final playbackRepositoryProvider = Provider<PlaybackRepository>(
  (ref) => const PlaybackRepository(),
);
