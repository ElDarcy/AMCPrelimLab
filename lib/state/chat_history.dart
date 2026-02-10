import '../models/chat_message.dart';

class ChatStore {
  static final Map<String, List<ChatMessage>> _history = {};

  static List<ChatMessage> get(String assistantId) {
    return _history[assistantId] ?? [];
  }

  static void save(String assistantId, List<ChatMessage> messages) {
    _history[assistantId] = messages;
  }

  static void clear(String assistantId) {
    _history.remove(assistantId);
  }
}
