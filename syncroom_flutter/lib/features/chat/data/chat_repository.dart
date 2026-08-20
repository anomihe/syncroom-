import 'package:syncroom_client/syncroom_client.dart';

import '../../../main.dart';

class ChatRepository {
  const ChatRepository();

  Future<ChatMessage> sendMessage(UuidValue roomId, String content) {
    return client.chat.sendMessage(roomId, content);
  }

  Future<void> deleteMessage(UuidValue roomId, UuidValue messageId) {
    return client.chat.deleteMessage(roomId, messageId);
  }

  Future<void> sendReaction(UuidValue roomId, String emoji) {
    return client.chat.sendReaction(roomId, emoji);
  }
}
