import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:syncroom_client/syncroom_client.dart';

import '../../../../core/constants/app_colors.dart';
import '../providers/room_controller.dart';

/// Round-trip time to the server, from the same clock sync engine that
/// drives playback compensation — see syncroom_master_prompt.md Section 9.
/// Thresholds are round-trip, not one-way latency.
class NetworkQualityIndicator extends ConsumerWidget {
  const NetworkQualityIndicator({super.key, required this.roomId});

  final UuidValue roomId;

  static const _goodThresholdMs = 150;
  static const _fairThresholdMs = 400;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rttMs = ref.watch(roomControllerProvider(roomId)).valueOrNull?.rttMs;

    if (rttMs == null) {
      return const Icon(
        LucideIcons.signalZero,
        size: 16,
        color: AppColors.textMuted,
      );
    }

    final (icon, color) = switch (rttMs) {
      <= _goodThresholdMs => (LucideIcons.signalHigh, AppColors.success),
      <= _fairThresholdMs => (LucideIcons.signalMedium, AppColors.warning),
      _ => (LucideIcons.signalLow, AppColors.error),
    };

    return Tooltip(
      message: '${rttMs.round()}ms',
      child: Icon(icon, size: 16, color: color),
    );
  }
}
