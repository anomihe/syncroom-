import 'package:serverpod/serverpod.dart';

import '../business/permission_checker.dart';
import '../business/room_service.dart';
import '../generated/protocol.dart';

class ChatEndpoint extends Endpoint {
  static const _roomService = RoomService();

  @override
  bool get requireLogin => true;

  Future<ChatMessage> sendMessage(
    Session session,
    UuidValue roomId,
    String content,
  ) async {
    final trimmed = content.trim();
    if (trimmed.isEmpty) {
      throw PermissionDeniedException(message: 'Message cannot be empty.');
    }

    final (_, _, profile) = await _roomService.requirePermission(
      session,
      roomId,
      RoomAction.chatSend,
    );

    return _roomService.postChatMessage(
      session,
      roomId,
      userId: profile.id!,
      content: trimmed,
      type: ChatMessageType.text,
    );
  }

  /// Floating emoji reaction — ephemeral, not persisted to chat history.
  Future<void> sendReaction(Session session, UuidValue roomId, String emoji) async {
    final trimmed = emoji.trim();
    if (trimmed.isEmpty || trimmed.length > 8) {
      throw PermissionDeniedException(message: 'Invalid reaction.');
    }

    final (_, _, profile) = await _roomService.requirePermission(
      session,
      roomId,
      RoomAction.reactionSend,
    );

    await _roomService.broadcast(
      session,
      roomId,
      ReactionEmojiEvent(
        roomId: roomId,
        fromUserId: profile.id,
        createdAt: DateTime.now(),
        emoji: trimmed,
        fromDisplayName: profile.displayName,
      ),
    );
  }

  /// Host/co-host only — [PermissionChecker] always denies `chatDelete` for
  /// everyone else, per syncroom_master_prompt.md Section 19.
  Future<void> deleteMessage(
    Session session,
    UuidValue roomId,
    UuidValue messageId,
  ) async {
    await _roomService.requirePermission(session, roomId, RoomAction.chatDelete);

    final message = await ChatMessage.db.findById(session, messageId);
    if (message == null || message.roomId != roomId) {
      throw RoomNotFoundException(message: 'Message not found.');
    }

    await ChatMessage.db.updateRow(session, message.copyWith(isDeleted: true));

    await _roomService.broadcast(
      session,
      roomId,
      ChatDeletedEvent(roomId: roomId, createdAt: DateTime.now(), messageId: messageId),
    );
  }
}
