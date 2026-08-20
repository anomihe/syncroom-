import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:syncroom_client/syncroom_client.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/platform/platform_detector.dart';
import '../../../chat/presentation/providers/chat_provider.dart';
import '../../data/room_event_channel.dart';
import '../providers/my_membership_provider.dart';
import '../providers/room_controller.dart';
import '../room_permission_utils.dart';
import '../widgets/audio_controls.dart';
import '../widgets/chat_panel.dart';
import '../widgets/listeners_bar.dart';
import '../widgets/network_quality_indicator.dart';
import '../widgets/now_playing_card.dart';
import '../widgets/permission_sheet.dart';
import '../widgets/queue_panel.dart';
import '../widgets/reaction_overlay.dart';
import '../widgets/room_invite_sheet.dart';
import '../widgets/voice_controls.dart';

class RoomScreen extends ConsumerWidget {
  const RoomScreen({super.key, required this.roomId});

  final UuidValue roomId;

  static const _reactionEmojis = ['🔥', '❤️', '😂', '👏', '🎶'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncState = ref.watch(roomControllerProvider(roomId));
    final member = ref.watch(myMembershipProvider(roomId));

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: asyncState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Text('$error', style: AppTextStyles.body),
          ),
        ),
        data: (state) {
          if (member?.presenceStatus == MemberPresenceStatus.kicked) {
            return _KickedView(onLeave: () => context.go('/home'));
          }
          if (state.room.status == RoomStatus.ended) {
            return _RoomEndedView(onLeave: () => context.go('/home'));
          }

          return Stack(
            children: [
              SafeArea(
                child: Column(
                  children: [
                    _RoomAppBar(
                      roomId: roomId,
                      room: state.room,
                      isHost: member?.role == MemberRole.host,
                      isDj: member != null &&
                          (member.role == MemberRole.host ||
                              member.role == MemberRole.coHost ||
                              member.role == MemberRole.dj),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                        vertical: AppSpacing.sm,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: AppColors.live,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Text(
                            'LIVE',
                            style: AppTextStyles.label.copyWith(
                              color: AppColors.live,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Text(
                            '${state.activeListenerCount} listening',
                            style: AppTextStyles.caption,
                          ),
                          const Spacer(),
                          NetworkQualityIndicator(roomId: roomId),
                          const SizedBox(width: AppSpacing.sm),
                          _ConnectionIndicator(connection: state.connection),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                      ),
                      child: ListenersBar(
                        roomId: roomId,
                        members: state.members,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.lg,
                        ),
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              NowPlayingCard(track: state.currentTrack),
                              const SizedBox(height: AppSpacing.lg),
                              AudioControls(roomId: roomId),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const Divider(height: 1, color: AppColors.border),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                        vertical: AppSpacing.sm,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Expanded(child: VoiceControls(roomId: roomId)),
                          _BottomBarAction(
                            icon: LucideIcons.messageCircle,
                            label: 'Chat',
                            onTap: () =>
                                _showPanel(context, ChatPanel(roomId: roomId)),
                          ),
                          _BottomBarAction(
                            icon: LucideIcons.listMusic,
                            label: 'Queue',
                            onTap: () =>
                                _showPanel(context, QueuePanel(roomId: roomId)),
                          ),
                          if (member != null && canReact(member, state.room))
                            _ReactionButton(
                              roomId: roomId,
                              emojis: _reactionEmojis,
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Positioned.fill(child: ReactionOverlay(roomId: roomId)),
              if (state.connection == RoomConnectionState.disconnected)
                _DisconnectedOverlay(
                  onRetry: () => ref
                      .read(roomControllerProvider(roomId).notifier)
                      .retryConnection(),
                ),
              if (state.connection == RoomConnectionState.reconnecting)
                const Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: _ReconnectingBanner(),
                ),
            ],
          );
        },
      ),
    );
  }

  void _showPanel(BuildContext context, Widget panel) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.card),
        ),
      ),
      builder: (_) => FractionallySizedBox(heightFactor: 0.75, child: panel),
    );
  }
}

class _RoomAppBar extends ConsumerWidget {
  const _RoomAppBar({
    required this.roomId,
    required this.room,
    required this.isHost,
    required this.isDj,
  });

  final UuidValue roomId;
  final Room room;
  final bool isHost;
  final bool isDj;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(LucideIcons.x),
            // autoDispose tears the controller down once nothing watches
            // it anymore, which is what actually calls leaveRoom().
            onPressed: () => context.go('/home'),
          ),
          Expanded(
            child: Text(
              room.name,
              style: AppTextStyles.title,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ),
          if (isDj && PlatformDetector.isDesktop)
            IconButton(
              icon: const Icon(LucideIcons.disc3),
              onPressed: () => context.go('/dj-booth?roomId=$roomId'),
            ),
          if (isHost)
            IconButton(
              icon: const Icon(LucideIcons.settings),
              onPressed: () => PermissionSheet.show(
                context,
                roomId,
                room.defaultPermissions,
              ),
            ),
          IconButton(
            icon: const Icon(LucideIcons.share2),
            onPressed: () => RoomInviteSheet.show(context, room),
          ),
        ],
      ),
    );
  }
}

class _BottomBarAction extends StatelessWidget {
  const _BottomBarAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onTap,
      icon: Icon(icon, color: AppColors.textPrimary),
      label: Text(label),
    );
  }
}

class _ReactionButton extends ConsumerWidget {
  const _ReactionButton({required this.roomId, required this.emojis});

  final UuidValue roomId;
  final List<String> emojis;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IconButton(
      icon: const Icon(LucideIcons.smilePlus, color: AppColors.warning),
      onPressed: () => showModalBottomSheet(
        context: context,
        backgroundColor: AppColors.surface,
        builder: (_) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Wrap(
              spacing: AppSpacing.md,
              children: emojis
                  .map(
                    (emoji) => IconButton(
                      icon: Text(emoji, style: const TextStyle(fontSize: 28)),
                      onPressed: () {
                        Navigator.of(context).pop();
                        ref
                            .read(chatRepositoryProvider)
                            .sendReaction(roomId, emoji);
                      },
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
      ),
    );
  }
}

class _ConnectionIndicator extends StatelessWidget {
  const _ConnectionIndicator({required this.connection});

  final RoomConnectionState connection;

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (connection) {
      RoomConnectionState.connected => (LucideIcons.wifi, AppColors.success),
      RoomConnectionState.connecting || RoomConnectionState.reconnecting => (
        LucideIcons.loader,
        AppColors.warning,
      ),
      RoomConnectionState.disconnected => (
        LucideIcons.wifiOff,
        AppColors.error,
      ),
    };
    return Icon(icon, size: 16, color: color);
  }
}

class _ReconnectingBanner extends StatelessWidget {
  const _ReconnectingBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.warning.withValues(alpha: 0.15),
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Center(
        child: Text(
          'Reconnecting…',
          style: AppTextStyles.caption.copyWith(color: AppColors.warning),
        ),
      ),
    );
  }
}

class _DisconnectedOverlay extends StatelessWidget {
  const _DisconnectedOverlay({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Container(
        color: AppColors.bg.withValues(alpha: 0.92),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(LucideIcons.wifiOff, size: 40, color: AppColors.error),
              const SizedBox(height: AppSpacing.md),
              Text('Connection lost', style: AppTextStyles.title),
              const SizedBox(height: AppSpacing.md),
              ElevatedButton(onPressed: onRetry, child: const Text('Retry')),
            ],
          ),
        ),
      ),
    );
  }
}

class _KickedView extends StatelessWidget {
  const _KickedView({required this.onLeave});

  final VoidCallback onLeave;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(LucideIcons.userX, size: 40, color: AppColors.error),
          const SizedBox(height: AppSpacing.md),
          Text('You were removed from this room', style: AppTextStyles.title),
          const SizedBox(height: AppSpacing.md),
          ElevatedButton(onPressed: onLeave, child: const Text('Back to home')),
        ],
      ),
    );
  }
}

class _RoomEndedView extends StatelessWidget {
  const _RoomEndedView({required this.onLeave});

  final VoidCallback onLeave;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            LucideIcons.radioTower,
            size: 40,
            color: AppColors.textMuted,
          ),
          const SizedBox(height: AppSpacing.md),
          Text('Room ended', style: AppTextStyles.title),
          const SizedBox(height: AppSpacing.md),
          ElevatedButton(onPressed: onLeave, child: const Text('Back to home')),
        ],
      ),
    );
  }
}
