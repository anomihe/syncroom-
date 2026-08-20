import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:syncroom_client/syncroom_client.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/user_avatar.dart';
import '../../../contacts/presentation/providers/contacts_provider.dart';

class FriendRequestsScreen extends ConsumerWidget {
  const FriendRequestsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final relationships = ref.watch(contactRelationshipsProvider);
    final profiles = ref.watch(contactProfilesProvider).valueOrNull ?? {};

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(title: const Text('Friend requests')),
      body: SafeArea(
        child: relationships == null
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                padding: const EdgeInsets.all(AppSpacing.lg),
                children: [
                  Text('Incoming', style: AppTextStyles.label),
                  const SizedBox(height: AppSpacing.sm),
                  if (relationships.incomingRequests.isEmpty)
                    const EmptyState(
                      icon: LucideIcons.inbox,
                      message: 'No pending requests.',
                    )
                  else
                    for (final contact in relationships.incomingRequests)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        child: _IncomingRequestTile(
                          contact: contact,
                          profile: profiles[contact.userId],
                        ),
                      ),
                  const SizedBox(height: AppSpacing.lg),
                  Text('Sent', style: AppTextStyles.label),
                  const SizedBox(height: AppSpacing.sm),
                  if (relationships.outgoingRequests.isEmpty)
                    const EmptyState(
                      icon: LucideIcons.send,
                      message: 'No requests waiting on anyone.',
                    )
                  else
                    for (final contact in relationships.outgoingRequests)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        child: _OutgoingRequestTile(
                          contact: contact,
                          profile: profiles[contact.contactUserId],
                        ),
                      ),
                ],
              ),
      ),
    );
  }
}

class _IncomingRequestTile extends ConsumerWidget {
  const _IncomingRequestTile({required this.contact, required this.profile});

  final Contact contact;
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
            icon: const Icon(LucideIcons.check, color: AppColors.success),
            onPressed: () => _respond(
              context,
              ref,
              () => ref
                  .read(contactsRepositoryProvider)
                  .acceptRequest(contact.id!),
            ),
          ),
          IconButton(
            icon: const Icon(LucideIcons.x, color: AppColors.error),
            onPressed: () => _respond(
              context,
              ref,
              () => ref
                  .read(contactsRepositoryProvider)
                  .removeContact(contact.id!),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _respond(
    BuildContext context,
    WidgetRef ref,
    Future<void> Function() action,
  ) async {
    try {
      await action();
      ref.invalidate(contactsProvider);
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('$e')));
      }
    }
  }
}

class _OutgoingRequestTile extends ConsumerWidget {
  const _OutgoingRequestTile({required this.contact, required this.profile});

  final Contact contact;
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
          Text(
            'Pending',
            style: AppTextStyles.caption.copyWith(color: AppColors.textMuted),
          ),
          IconButton(
            icon: const Icon(LucideIcons.x, color: AppColors.textMuted),
            onPressed: () async {
              try {
                await ref
                    .read(contactsRepositoryProvider)
                    .removeContact(contact.id!);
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
