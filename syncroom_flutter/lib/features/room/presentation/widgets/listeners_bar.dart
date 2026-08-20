import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:syncroom_client/syncroom_client.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../shared/widgets/user_avatar.dart';
import '../providers/member_profiles_provider.dart';
import '../providers/my_membership_provider.dart';
import '../providers/permissions_provider.dart';
import '../room_permission_utils.dart';

class ListenersBar extends ConsumerWidget {
  const ListenersBar({super.key, required this.roomId, required this.members});

  final UuidValue roomId;
  final List<RoomMember> members;

  static const _maxShown = 5;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profiles = ref.watch(memberProfilesProvider(roomId));
    final me = ref.watch(myMembershipProvider(roomId));
    final canKick = me != null && isHostOrCoHost(me);
    final active = members
        .where(
          (m) =>
              m.presenceStatus != MemberPresenceStatus.left &&
              m.presenceStatus != MemberPresenceStatus.kicked,
        )
        .toList();
    final shown = active.take(_maxShown).toList();
    final overflow = active.length - shown.length;

    return SizedBox(
      height: 56,
      child: Row(
        children: [
          ...shown.map((member) {
            final profile = profiles[member.userId];
            final canKickThis = canKick && member.role != MemberRole.host;
            return Padding(
              padding: const EdgeInsets.only(right: AppSpacing.sm),
              child: GestureDetector(
                onLongPress: canKickThis
                    ? () => _showKickSheet(
                        context,
                        ref,
                        member: member,
                        displayName: profile?.displayName ?? 'This listener',
                      )
                    : null,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    UserAvatar(
                      displayName: profile?.displayName ?? '?',
                      avatarUrl: profile?.avatarUrl,
                      isAway:
                          member.presenceStatus == MemberPresenceStatus.away,
                    ),
                    const SizedBox(height: 2),
                    SizedBox(
                      width: 40,
                      child: Text(
                        profile?.displayName ?? '…',
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.caption,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
          if (overflow > 0)
            Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                color: AppColors.surfaceHigh,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text('+$overflow', style: AppTextStyles.label),
            ),
        ],
      ),
    );
  }

  void _showKickSheet(
    BuildContext context,
    WidgetRef ref, {
    required RoomMember member,
    required String displayName,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.card),
        ),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(displayName, style: AppTextStyles.title),
              const SizedBox(height: AppSpacing.md),
              TextButton(
                onPressed: () async {
                  Navigator.of(sheetContext).pop();
                  try {
                    await ref
                        .read(permissionRepositoryProvider)
                        .kickMember(roomId, member.userId);
                  } catch (e) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text('$e')));
                    }
                  }
                },
                child: const Text(
                  'Remove from room',
                  style: TextStyle(color: AppColors.error),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
