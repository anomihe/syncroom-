import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:syncroom_client/syncroom_client.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../shared/widgets/bottom_nav_bar.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/user_avatar.dart';
import '../../../auth/presentation/providers/user_profile_provider.dart';
import '../../../contacts/presentation/providers/contacts_provider.dart';
import '../../../notifications/presentation/providers/notifications_provider.dart';
import '../../../schedule/presentation/providers/schedule_provider.dart';
import '../providers/home_providers.dart';

/// See syncroom_master_prompt.md Section 17. Every section is backed by a
/// real endpoint; "Upcoming sets" combines the caller's own scheduled sets
/// with their accepted friends' via ScheduleEndpoint.getUpcomingSets.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(userProfileProvider);
    final myRooms = ref.watch(myRoomsProvider);
    final onlineFriends = ref.watch(onlineFriendsProvider);
    final lastSession = ref.watch(lastSessionProvider);
    final upcomingSets = ref.watch(upcomingSetsProvider);

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(myRoomsProvider);
            ref.invalidate(onlineFriendsProvider);
            ref.invalidate(lastSessionProvider);
            ref.invalidate(upcomingSetsProvider);
          },
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              _Header(profile: profile.valueOrNull),
              const SizedBox(height: AppSpacing.lg),
              _SectionTitle('Continue listening'),
              const SizedBox(height: AppSpacing.sm),
              lastSession.when(
                data: (session) => session == null
                    ? const EmptyState(
                        icon: LucideIcons.history,
                        message:
                            'Nothing to resume yet — join a room to get started.',
                      )
                    : _ContinueListeningCard(session: session),
                loading: () => const Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
                    child: CircularProgressIndicator(),
                  ),
                ),
                error: (error, _) => EmptyState(
                  icon: LucideIcons.alertTriangle,
                  message: 'Could not load your last session: $error',
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              _SectionTitle('Friends online now'),
              const SizedBox(height: AppSpacing.sm),
              onlineFriends.when(
                data: (friends) => friends.isEmpty
                    ? const EmptyState(
                        icon: LucideIcons.users,
                        message: 'No friends online right now.',
                      )
                    : _OnlineFriendsRow(friends: friends),
                loading: () => const Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
                    child: CircularProgressIndicator(),
                  ),
                ),
                error: (error, _) => EmptyState(
                  icon: LucideIcons.alertTriangle,
                  message: 'Could not load friends: $error',
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _SectionTitle('Upcoming sets'),
                  IconButton(
                    icon: const Icon(LucideIcons.plus, size: 20),
                    tooltip: 'Schedule a set',
                    onPressed: () => context.go('/schedule-set'),
                  ),
                ],
              ),
              upcomingSets.when(
                data: (sets) => sets.isEmpty
                    ? const EmptyState(
                        icon: LucideIcons.calendar,
                        message: 'No scheduled sets yet.',
                      )
                    : Column(
                        children: [
                          for (final set in sets) _UpcomingSetCard(set: set),
                        ],
                      ),
                loading: () => const Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
                    child: CircularProgressIndicator(),
                  ),
                ),
                error: (error, _) => EmptyState(
                  icon: LucideIcons.alertTriangle,
                  message: 'Could not load upcoming sets: $error',
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              _SectionTitle('Your rooms'),
              const SizedBox(height: AppSpacing.sm),
              myRooms.when(
                data: (rooms) => rooms.isEmpty
                    ? const EmptyState(
                        icon: LucideIcons.radio,
                        message: 'You haven\'t joined a room yet.',
                      )
                    : Column(
                        children: [
                          for (final room in rooms) _RoomCard(room: room),
                        ],
                      ),
                loading: () => const Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
                    child: CircularProgressIndicator(),
                  ),
                ),
                error: (error, _) => EmptyState(
                  icon: LucideIcons.alertTriangle,
                  message: 'Could not load your rooms: $error',
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const SyncRoomBottomNav(currentIndex: 0),
    );
  }
}

class _Header extends ConsumerWidget {
  const _Header({required this.profile});

  final AppUserProfile? profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unreadCount =
        ref.watch(unreadNotificationCountProvider).valueOrNull ?? 0;

    return Row(
      children: [
        Text('SyncRoom', style: AppTextStyles.title),
        const Spacer(),
        IconButton(
          onPressed: () => context.go('/notifications'),
          icon: Badge(
            isLabelVisible: unreadCount > 0,
            label: Text('$unreadCount'),
            child: const Icon(LucideIcons.bell, color: AppColors.textPrimary),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        GestureDetector(
          onTap: () => context.go('/profile'),
          child: UserAvatar(
            displayName: profile?.displayName ?? '?',
            avatarUrl: profile?.avatarUrl,
            size: 36,
          ),
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(label, style: AppTextStyles.label);
  }
}

class _ContinueListeningCard extends StatelessWidget {
  const _ContinueListeningCard({required this.session});

  final LastSessionDetail session;

  @override
  Widget build(BuildContext context) {
    final track = session.track;
    final isActive = session.room.status == RoomStatus.active;

    return InkWell(
      onTap: () => context.go('/room/${session.room.id}'),
      borderRadius: BorderRadius.circular(AppRadius.card),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.surfaceHigh,
                borderRadius: BorderRadius.circular(AppRadius.button),
              ),
              child: const Icon(
                LucideIcons.history,
                color: AppColors.brandLight,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    track != null
                        ? '${track.title}${track.artist != null ? ' - ${track.artist}' : ''}'
                        : session.room.name,
                    style: AppTextStyles.body,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    isActive
                        ? 'with ${session.activeListenerCount} others'
                        : 'Room ended',
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(LucideIcons.chevronRight, color: AppColors.textMuted),
          ],
        ),
      ),
    );
  }
}

class _OnlineFriendsRow extends StatelessWidget {
  const _OnlineFriendsRow({required this.friends});

  final List<OnlineFriend> friends;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 76,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: friends.length,
        separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
        itemBuilder: (context, index) {
          final friend = friends[index];
          return GestureDetector(
            onTap: () => context.go('/room/${friend.roomId}'),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                UserAvatar(
                  displayName: friend.profile.displayName,
                  avatarUrl: friend.profile.avatarUrl,
                ),
                const SizedBox(height: 2),
                SizedBox(
                  width: 48,
                  child: Text(
                    friend.profile.displayName,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.caption,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _UpcomingSetCard extends ConsumerWidget {
  const _UpcomingSetCard({required this.set});

  final UpcomingSetDetail set;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final myId = ref.watch(userProfileProvider).valueOrNull?.id;
    final isMine = myId != null && myId == set.host.id;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.card),
        onTap: isMine ? () => _confirmCancel(context, ref) : null,
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.surfaceHigh,
                  borderRadius: BorderRadius.circular(AppRadius.button),
                ),
                child: const Icon(
                  LucideIcons.calendar,
                  color: AppColors.brandLight,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(set.scheduledRoom.title, style: AppTextStyles.body),
                    Text(
                      '${set.host.displayName} · ${_formatWhen(set.scheduledRoom.scheduledAt)}',
                      style: AppTextStyles.label.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              if (isMine)
                const Icon(LucideIcons.x, color: AppColors.textMuted),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _confirmCancel(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancel this set?'),
        content: Text('This removes "${set.scheduledRoom.title}" for everyone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Keep it'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Cancel set'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    await ref
        .read(scheduleRepositoryProvider)
        .cancelScheduledSet(set.scheduledRoom.id!);
    ref.invalidate(upcomingSetsProvider);
  }

  String _formatWhen(DateTime scheduledAt) {
    final now = DateTime.now();
    final isToday =
        scheduledAt.year == now.year &&
        scheduledAt.month == now.month &&
        scheduledAt.day == now.day;
    final hour = scheduledAt.hour % 12 == 0 ? 12 : scheduledAt.hour % 12;
    final minute = scheduledAt.minute.toString().padLeft(2, '0');
    final period = scheduledAt.hour >= 12 ? 'PM' : 'AM';
    final time = '$hour:$minute $period';
    if (isToday) return 'Today $time';

    final tomorrow = now.add(const Duration(days: 1));
    final isTomorrow =
        scheduledAt.year == tomorrow.year &&
        scheduledAt.month == tomorrow.month &&
        scheduledAt.day == tomorrow.day;
    if (isTomorrow) return 'Tomorrow $time';

    return '${scheduledAt.month}/${scheduledAt.day} $time';
  }
}

class _RoomCard extends StatelessWidget {
  const _RoomCard({required this.room});

  final Room room;

  @override
  Widget build(BuildContext context) {
    final isActive = room.status == RoomStatus.active;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: InkWell(
        onTap: () => context.go('/room/${room.id}'),
        borderRadius: BorderRadius.circular(AppRadius.card),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.surfaceHigh,
                  borderRadius: BorderRadius.circular(AppRadius.button),
                ),
                child: const Icon(
                  LucideIcons.radio,
                  color: AppColors.brandLight,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(room.name, style: AppTextStyles.body),
                    Text(
                      isActive ? 'Active' : 'Ended',
                      style: AppTextStyles.label.copyWith(
                        color: isActive
                            ? AppColors.success
                            : AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(LucideIcons.chevronRight, color: AppColors.textMuted),
            ],
          ),
        ),
      ),
    );
  }
}
