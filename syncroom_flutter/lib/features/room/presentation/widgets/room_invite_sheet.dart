import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:syncroom_client/syncroom_client.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../shared/widgets/syncroom_button.dart';

class RoomInviteSheet extends StatelessWidget {
  const RoomInviteSheet({super.key, required this.room});

  final Room room;

  static void show(BuildContext context, Room room) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.card),
        ),
      ),
      builder: (_) => RoomInviteSheet(room: room),
    );
  }

  @override
  Widget build(BuildContext context) {
    final link = 'https://syncroom.app/room/${room.inviteCode}';

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Invite to ${room.name}', style: AppTextStyles.title),
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.surfaceHigh,
              borderRadius: BorderRadius.circular(AppRadius.input),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    room.inviteCode,
                    style: AppTextStyles.title.copyWith(letterSpacing: 2),
                  ),
                ),
                IconButton(
                  icon: const Icon(
                    LucideIcons.copy,
                    color: AppColors.textSecondary,
                  ),
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: link));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Invite link copied')),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            link,
            style: AppTextStyles.caption,
          ),
          const SizedBox(height: AppSpacing.lg),
          SyncRoomButton(
            label: 'Done',
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}
