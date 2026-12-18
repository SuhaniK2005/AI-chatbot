import '../services/chat_api_service.dart';

class ChatSession {
  String? _userId;
  String? conversationId;
  List<ChatMessageData> messages = [];

  void ensureUser(String? userId) {
    if (_userId == userId) return;
    _userId = userId;
    clear();
  }

  void clear() {
    conversationId = null;
    messages = [];
  }

  void load(ChatConversation conversation) {
    conversationId = conversation.id;
    messages = List.of(conversation.messages);
  }
}

final chatSession = ChatSession();
