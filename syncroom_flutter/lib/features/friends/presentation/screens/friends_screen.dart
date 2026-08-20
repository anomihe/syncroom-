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
import '../../../contacts/presentation/providers/contacts_provider.dart';

class FriendsScreen extends ConsumerWidget {
  const FriendsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final relationships = ref.watch(contactRelationshipsProvider);
    final profiles = ref.watch(contactProfilesProvider).valueOrNull ?? {};
    final requestCount = relationships?.incomingRequests.length ?? 0;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: const Text('Friends'),
        actions: [
          IconButton(
            icon: Badge(
              isLabelVisible: requestCount > 0,
              label: Text('$requestCount'),
              child: const Icon(
                LucideIcons.userPlus,
                color: AppColors.textPrimary,
              ),
            ),
            onPressed: () => context.go('/friends/requests'),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              OutlinedButton.icon(
                onPressed: () => _AddFriendSheet.show(context, ref),
                icon: const Icon(
                  LucideIcons.search,
                  color: AppColors.textPrimary,
                ),
                label: const Text('Find friends'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  foregroundColor: AppColors.textPrimary,
                  side: const BorderSide(color: AppColors.border),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.button),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Expanded(
                child: relationships == null
                    ? const Center(child: CircularProgressIndicator())
                    : relationships.friends.isEmpty
                    ? const EmptyState(
                        icon: LucideIcons.users,
                        message: "You haven't added any friends yet.",
                      )
                    : ListView.separated(
                        itemCount: relationships.friends.length,
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: AppSpacing.sm),
                        itemBuilder: (context, index) {
                          final contact = relationships.friends[index];
                          final otherId = profiles.containsKey(contact.userId)
                              ? contact.userId
                              : contact.contactUserId;
                          final profile = profiles[otherId];
                          return _FriendTile(
                            contactId: contact.id!,
                            profile: profile,
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const SyncRoomBottomNav(currentIndex: 3),
    );
  }
}

class _FriendTile extends ConsumerWidget {
  const _FriendTile({required this.contactId, required this.profile});

  final UuidValue contactId;
  final AppUserProfile? profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          UserAvatar(
            displayName: profile?.displayName ?? '?',
            avatarUrl: profile?.avatarUrl,
            size: 44,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(profile?.displayName ?? '…', style: AppTextStyles.body),
          ),
          IconButton(
            icon: const Icon(LucideIcons.userMinus, color: AppColors.textMuted),
            onPressed: () async {
              try {
                await ref
                    .read(contactsRepositoryProvider)
                    .removeContact(contactId);
                ref.invalidate(contactsProvider);
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('$e')));
                }
              }
            },
          ),
        ],
      ),
    );
  }
}

class _AddFriendSheet extends ConsumerStatefulWidget {
  const _AddFriendSheet();

  static void show(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.card),
        ),
      ),
      builder: (_) => const FractionallySizedBox(
        heightFactor: 0.75,
        child: _AddFriendSheet(),
      ),
    );
  }

  @override
  ConsumerState<_AddFriendSheet> createState() => _AddFriendSheetState();
}

class _AddFriendSheetState extends ConsumerState<_AddFriendSheet> {
  final _controller = TextEditingController();
  List<AppUserProfile> _results = [];
  bool _isSearching = false;
  final Set<UuidValue> _sentTo = {};

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _search(String query) async {
    setState(() => _isSearching = true);
    try {
      final results = await ref
          .read(contactsRepositoryProvider)
          .searchUsers(query);
      if (mounted) setState(() => _results = results);
    } finally {
      if (mounted) setState(() => _isSearching = false);
    }
  }

  Future<void> _sendRequest(UuidValue targetUserId) async {
    try {
      await ref.read(contactsRepositoryProvider).sendRequest(targetUserId);
      ref.invalidate(contactsProvider);
      setState(() => _sentTo.add(targetUserId));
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
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Find friends', style: AppTextStyles.title),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _controller,
              autofocus: true,
              onChanged: (value) {
                if (value.trim().length >= 2) _search(value);
              },
              decoration: const InputDecoration(hintText: 'Search by username'),
            ),
            const SizedBox(height: AppSpacing.md),
            if (_isSearching) const Center(child: CircularProgressIndicator()),
            Expanded(
              child: ListView.builder(
                itemCount: _results.length,
                itemBuilder: (context, index) {
                  final profile = _results[index];
                  final alreadySent = _sentTo.contains(profile.id);
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: UserAvatar(
                      displayName: profile.displayName,
                      avatarUrl: profile.avatarUrl,
                    ),
                    title: Text(profile.displayName, style: AppTextStyles.body),
                    subtitle: Text(
                      '@${profile.username}',
                      style: AppTextStyles.caption,
                    ),
                    trailing: TextButton(
                      onPressed: alreadySent
                          ? null
                          : () => _sendRequest(profile.id!),
                      child: Text(alreadySent ? 'Sent' : 'Add'),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
