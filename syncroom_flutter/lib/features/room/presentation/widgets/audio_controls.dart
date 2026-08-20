import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:syncroom_client/syncroom_client.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../playback/presentation/providers/playback_provider.dart';
import '../providers/my_membership_provider.dart';
import '../providers/room_controller.dart';
import '../room_permission_utils.dart';

/// Seek bar + play/pause/skip. Drives the real-time protocol — every
/// client, including the one that tapped, waits for the broadcast to come
/// back before the local player actually moves (see `PlaybackService`).
class AudioControls extends ConsumerWidget {
  const AudioControls({super.key, required this.roomId});

  final UuidValue roomId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(roomControllerProvider(roomId)).valueOrNull;
    final member = ref.watch(myMembershipProvider(roomId));
    if (state == null || member == null) return const SizedBox.shrink();

    final canControl = canControlPlayback(member, state.room);
    final canSkipTrack = canSkip(member, state.room);
    final isPlaying = state.playback?.isPlaying ?? false;
    final repo = ref.read(playbackRepositoryProvider);
    final player = ref
        .watch(roomControllerProvider(roomId).notifier)
        .playbackService
        .player;

    Future<void> handleError(Future<void> Function() action) async {
      try {
        await action();
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$e')),
          );
        }
      }
    }

    return Column(
      children: [
        _SeekBar(
          player: player,
          canSeek: canControl,
          onSeekEnd: (positionMs) =>
              handleError(() => repo.seek(roomId, positionMs: positionMs)),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              iconSize: 32,
              color: canControl ? AppColors.textPrimary : AppColors.textMuted,
              icon: Icon(isPlaying ? LucideIcons.pause : LucideIcons.play),
              onPressed: !canControl || state.room.lastPlayedTrackId == null
                  ? null
                  : () => handleError(() async {
                      if (isPlaying) {
                        await repo.pause(
                          roomId,
                          positionMs: player.position.inMilliseconds.toDouble(),
                        );
                      } else {
                        await repo.play(
                          roomId,
                          trackId: state.room.lastPlayedTrackId!,
                          positionMs: state.playback?.positionMs ?? 0,
                        );
                      }
                    }),
            ),
            const SizedBox(width: 16),
            IconButton(
              iconSize: 28,
              color: canSkipTrack ? AppColors.textPrimary : AppColors.textMuted,
              icon: const Icon(LucideIcons.skipForward),
              onPressed: !canSkipTrack
                  ? null
                  : () => handleError(() => repo.next(roomId)),
            ),
          ],
        ),
      ],
    );
  }
}

class _SeekBar extends StatefulWidget {
  const _SeekBar({
    required this.player,
    required this.canSeek,
    required this.onSeekEnd,
  });

  final AudioPlayer player;
  final bool canSeek;
  final ValueChanged<double> onSeekEnd;

  @override
  State<_SeekBar> createState() => _SeekBarState();
}

class _SeekBarState extends State<_SeekBar> {
  double? _dragValueMs;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<Duration>(
      stream: widget.player.positionStream,
      builder: (context, positionSnapshot) {
        final positionMs = (positionSnapshot.data ?? Duration.zero)
            .inMilliseconds
            .toDouble();
        final durationMs = (widget.player.duration ?? Duration.zero)
            .inMilliseconds
            .toDouble();
        final sliderMax = durationMs > 0 ? durationMs : 1.0;
        final sliderValue = (_dragValueMs ?? positionMs)
            .clamp(0, sliderMax)
            .toDouble();

        return Column(
          children: [
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: AppColors.brand,
                inactiveTrackColor: AppColors.surfaceHigh,
                thumbColor: AppColors.brand,
                overlayShape: SliderComponentShape.noOverlay,
              ),
              child: Slider(
                value: sliderValue,
                max: sliderMax,
                onChanged: widget.canSeek
                    ? (v) => setState(() => _dragValueMs = v)
                    : null,
                onChangeEnd: widget.canSeek
                    ? (v) {
                        widget.onSeekEnd(v);
                        setState(() => _dragValueMs = null);
                      }
                    : null,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(_formatMs(sliderValue), style: AppTextStyles.caption),
                  Text(_formatMs(durationMs), style: AppTextStyles.caption),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  String _formatMs(double ms) {
    final duration = Duration(milliseconds: ms.round());
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }
}
