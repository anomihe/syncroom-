import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:syncroom_client/syncroom_client.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../queue/presentation/providers/queue_provider.dart';
import '../providers/my_membership_provider.dart';
import '../providers/room_controller.dart';
import '../room_permission_utils.dart';

class QueuePanel extends ConsumerWidget {
  const QueuePanel({super.key, required this.roomId});

  final UuidValue roomId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(roomControllerProvider(roomId)).valueOrNull;
    final member = ref.watch(myMembershipProvider(roomId));
    if (state == null || member == null) return const SizedBox.shrink();

    final items = [...state.queue]
      ..sort((a, b) => a.position.compareTo(b.position));
    final canRemoveAny = isHostOrCoHost(member) || member.role == MemberRole.dj;
    final repo = ref.read(queueRepositoryProvider);

    if (items.isEmpty) {
      return const EmptyState(
        icon: LucideIcons.listMusic,
        title: 'Queue is empty',
        message: 'Add a track to get the room going.',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.md),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final track = state.tracks[item.trackId];
        final canRemoveThis =
            canRemoveAny || item.addedByUserId == member.userId;

        return ListTile(
          contentPadding: EdgeInsets.zero,
          leading: CircleAvatar(
            backgroundColor: AppColors.surfaceHigh,
            child: Text('${index + 1}', style: AppTextStyles.label),
          ),
          title: Text(
            track?.title ?? 'Loading…',
            style: AppTextStyles.body,
            overflow: TextOverflow.ellipsis,
          ),
          subtitle: track?.artist != null
              ? Text(track!.artist!, style: AppTextStyles.caption)
              : null,
          trailing: canRemoveThis
              ? IconButton(
                  icon: const Icon(LucideIcons.x, color: AppColors.textMuted),
                  onPressed: () async {
                    try {
                      await repo.remove(roomId, item.id!);
                    } catch (e) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text('$e')));
                      }
                    }
                  },
                )
              : null,
        );
      },
    );
  }
}
