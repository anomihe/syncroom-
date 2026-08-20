import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:syncroom_client/syncroom_client.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../providers/permissions_provider.dart';

/// Host/co-host controls for the room's default guest permissions —
/// syncroom_master_prompt.md Section 19.
class PermissionSheet extends ConsumerStatefulWidget {
  const PermissionSheet({
    super.key,
    required this.roomId,
    required this.permissions,
  });

  final UuidValue roomId;
  final RoomPermissions permissions;

  static void show(
    BuildContext context,
    UuidValue roomId,
    RoomPermissions permissions,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.card),
        ),
      ),
      builder: (_) => PermissionSheet(roomId: roomId, permissions: permissions),
    );
  }

  @override
  ConsumerState<PermissionSheet> createState() => _PermissionSheetState();
}

class _PermissionSheetState extends ConsumerState<PermissionSheet> {
  late RoomPermissions _permissions;

  @override
  void initState() {
    super.initState();
    _permissions = widget.permissions;
  }

  Future<void> _update(RoomPermissions updated) async {
    setState(() => _permissions = updated);
    try {
      await ref
          .read(permissionRepositoryProvider)
          .updateRoomPermissions(widget.roomId, updated);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('$e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Room permissions', style: AppTextStyles.title),
            const SizedBox(height: AppSpacing.sm),
            _switchRow(
              'Guests can pause/play',
              _permissions.guestsCanPause,
              (v) => _update(_permissions.copyWith(guestsCanPause: v)),
            ),
            _switchRow(
              'Guests can skip',
              _permissions.guestsCanSkip,
              (v) => _update(_permissions.copyWith(guestsCanSkip: v)),
            ),
            _switchRow(
              'Guests can add to queue',
              _permissions.guestsCanAddToQueue,
              (v) => _update(_permissions.copyWith(guestsCanAddToQueue: v)),
            ),
            _switchRow(
              'Guests can speak',
              _permissions.guestsCanSpeak,
              (v) => _update(_permissions.copyWith(guestsCanSpeak: v)),
            ),
            _switchRow(
              'Guests can chat',
              _permissions.guestsCanChat,
              (v) => _update(_permissions.copyWith(guestsCanChat: v)),
            ),
            _switchRow(
              'Guests can react',
              _permissions.guestsCanReact,
              (v) => _update(_permissions.copyWith(guestsCanReact: v)),
            ),
            _switchRow(
              'Join muted',
              _permissions.joinMuted,
              (v) => _update(_permissions.copyWith(joinMuted: v)),
            ),
            _switchRow(
              'Hand raise to speak',
              _permissions.handRaiseEnabled,
              (v) => _update(_permissions.copyWith(handRaiseEnabled: v)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _switchRow(String label, bool value, ValueChanged<bool> onChanged) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(label, style: AppTextStyles.body),
      value: value,
      activeThumbColor: AppColors.brand,
      onChanged: onChanged,
    );
  }
}
