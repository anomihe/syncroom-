import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:syncroom_client/syncroom_client.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../chat/presentation/providers/chat_provider.dart';
import '../providers/member_profiles_provider.dart';
import '../providers/my_membership_provider.dart';
import '../providers/room_controller.dart';
import '../room_permission_utils.dart';

class ChatPanel extends ConsumerStatefulWidget {
  const ChatPanel({super.key, required this.roomId});

  final UuidValue roomId;

  @override
  ConsumerState<ChatPanel> createState() => _ChatPanelState();
}

class _ChatPanelState extends ConsumerState<ChatPanel> {
  final _controller = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    _controller.clear();
    try {
      await ref.read(chatRepositoryProvider).sendMessage(widget.roomId, text);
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
    final state = ref.watch(roomControllerProvider(widget.roomId)).valueOrNull;
    final member = ref.watch(myMembershipProvider(widget.roomId));
    final profiles = ref.watch(memberProfilesProvider(widget.roomId));

    if (state == null) return const SizedBox.shrink();
    final visibleMessages = state.chat.where((m) => !m.isDeleted).toList();
    final canSend = member != null && canChat(member, state.room);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      }
    });

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            controller: _scrollController,
            padding: const EdgeInsets.all(AppSpacing.md),
            itemCount: visibleMessages.length,
            itemBuilder: (context, index) {
              final message = visibleMessages[index];
              final isSystem = message.type == ChatMessageType.system;
              final senderName = profiles[message.userId]?.displayName ?? '…';

              if (isSystem) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
                  child: Center(
                    child: Text(message.content, style: AppTextStyles.caption),
                  ),
                );
              }

              return Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
                child: RichText(
                  text: TextSpan(
                    style: AppTextStyles.body,
                    children: [
                      TextSpan(
                        text: '$senderName  ',
                        style: AppTextStyles.label.copyWith(
                          color: AppColors.brandLight,
                        ),
                      ),
                      TextSpan(text: message.content),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  enabled: canSend,
                  decoration: InputDecoration(
                    hintText: canSend
                        ? 'Type a message'
                        : 'Chat is disabled for you',
                  ),
                  onSubmitted: (_) => _send(),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              IconButton(
                icon: const Icon(Icons.send, color: AppColors.brand),
                onPressed: canSend ? _send : null,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
