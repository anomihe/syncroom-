import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:syncroom_client/syncroom_client.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../voice/presentation/providers/voice_ui_provider.dart';
import '../providers/my_membership_provider.dart';
import '../providers/room_controller.dart';
import '../room_permission_utils.dart';

/// Mute/unmute + hand-raise. Avatar-state signals only — actual mic audio
/// goes through Livekit, which isn't wired up yet (Section 11).
class VoiceControls extends ConsumerWidget {
  const VoiceControls({super.key, required this.roomId});

  final UuidValue roomId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(roomControllerProvider(roomId)).valueOrNull;
    final member = ref.watch(myMembershipProvider(roomId));
    if (state == null || member == null) return const SizedBox.shrink();

    final repo = ref.read(voiceUiRepositoryProvider);
    final controller = ref.read(roomControllerProvider(roomId).notifier);
    final allowedToSpeak = canSpeak(member, state.room);

    Future<void> handleError(Future<void> Function() action) async {
      try {
        await action();
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('$e')));
        }
      }
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        TextButton.icon(
          onPressed: () =>
              handleError(() => controller.setMuted(!member.isMuted)),
          icon: Icon(
            member.isMuted ? LucideIcons.micOff : LucideIcons.mic,
            color: member.isMuted ? AppColors.textMuted : AppColors.success,
          ),
          label: Text(member.isMuted ? 'Unmute' : 'Mute'),
        ),
        if (!allowedToSpeak && handRaiseEnabled(state.room))
          TextButton.icon(
            onPressed: member.hasRaisedHand
                ? null
                : () => handleError(() => repo.raiseHand(roomId)),
            icon: Icon(
              LucideIcons.hand,
              color: member.hasRaisedHand
                  ? AppColors.warning
                  : AppColors.textPrimary,
            ),
            label: Text(member.hasRaisedHand ? 'Requested' : 'Raise hand'),
          ),
      ],
    );
  }
}
