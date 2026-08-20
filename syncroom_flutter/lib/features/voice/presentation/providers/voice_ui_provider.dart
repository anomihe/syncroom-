import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/voice_ui_repository.dart';

final voiceUiRepositoryProvider = Provider<VoiceUiRepository>(
  (ref) => const VoiceUiRepository(),
);
