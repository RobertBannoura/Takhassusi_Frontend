import 'package:flutter/material.dart';

class StoredChatMessage {
  final String id;
  final String text;
  final bool isUser;
  final DateTime timestamp;

  const StoredChatMessage({
    required this.id,
    required this.text,
    required this.isUser,
    required this.timestamp,
  });
}

class ChatConversation {
  final String id;
  final String title;
  final List<StoredChatMessage> messages;
  final DateTime updatedAt;
  final bool isPinned;

  const ChatConversation({
    required this.id,
    required this.title,
    required this.messages,
    required this.updatedAt,
    this.isPinned = false,
  });

  String get lastMessagePreview => messages.isEmpty ? '' : messages.last.text;

  ChatConversation copyWith({
    String? id,
    String? title,
    List<StoredChatMessage>? messages,
    DateTime? updatedAt,
    bool? isPinned,
  }) {
    return ChatConversation(
      id: id ?? this.id,
      title: title ?? this.title,
      messages: messages ?? this.messages,
      updatedAt: updatedAt ?? this.updatedAt,
      isPinned: isPinned ?? this.isPinned,
    );
  }
}

class ChatHistoryService extends ChangeNotifier {
  static final ChatHistoryService _instance = ChatHistoryService._internal();

  factory ChatHistoryService() => _instance;

  ChatHistoryService._internal() {
    if (_conversations.isEmpty) {
      createConversation(
        title: 'Getting Started',
        seedAiMessage: 'Hi! I’m your Tkhasosi assistant. Start a new topic anytime using New Chat.',
      );
    }
  }

  final List<ChatConversation> _conversations = [];

  List<ChatConversation> get conversations {
    final list = [..._conversations];
    list.sort((a, b) {
      if (a.isPinned != b.isPinned) return a.isPinned ? -1 : 1;
      return b.updatedAt.compareTo(a.updatedAt);
    });
    return list;
  }

  ChatConversation? getById(String id) {
    for (final chat in _conversations) {
      if (chat.id == id) return chat;
    }
    return null;
  }

  ChatConversation createConversation({String? title, String? seedAiMessage}) {
    final now = DateTime.now();
    final id = 'chat_${now.microsecondsSinceEpoch}';
    final conversation = ChatConversation(
      id: id,
      title: title ?? 'New Chat',
      messages: seedAiMessage == null
          ? const []
          : [
              StoredChatMessage(
                id: 'm_${now.microsecondsSinceEpoch}',
                text: seedAiMessage,
                isUser: false,
                timestamp: now,
              ),
            ],
      updatedAt: now,
    );
    _conversations.add(conversation);
    notifyListeners();
    return conversation;
  }

  void renameConversation(String id, String title) {
    final index = _conversations.indexWhere((c) => c.id == id);
    if (index == -1) return;
    _conversations[index] = _conversations[index].copyWith(title: title.trim().isEmpty ? 'Untitled Chat' : title.trim());
    notifyListeners();
  }

  void togglePinConversation(String id) {
    final index = _conversations.indexWhere((c) => c.id == id);
    if (index == -1) return;
    final current = _conversations[index];
    _conversations[index] = current.copyWith(isPinned: !current.isPinned);
    notifyListeners();
  }

  void deleteConversation(String id) {
    _conversations.removeWhere((c) => c.id == id);
    notifyListeners();
  }

  void addMessage({required String conversationId, required String text, required bool isUser}) {
    final index = _conversations.indexWhere((c) => c.id == conversationId);
    if (index == -1) return;

    final now = DateTime.now();
    final chat = _conversations[index];
    final updatedMessages = [
      ...chat.messages,
      StoredChatMessage(
        id: 'm_${now.microsecondsSinceEpoch}',
        text: text,
        isUser: isUser,
        timestamp: now,
      ),
    ];

    final nextTitle = (chat.title == 'New Chat' || chat.title == 'Untitled Chat') && isUser
        ? _smartTitleFromPrompt(text)
        : chat.title;

    _conversations[index] = chat.copyWith(
      messages: updatedMessages,
      updatedAt: now,
      title: nextTitle,
    );
    notifyListeners();
  }

  String _smartTitleFromPrompt(String prompt) {
    final cleaned = prompt.trim().replaceAll('\n', ' ');
    if (cleaned.isEmpty) return 'New Chat';
    if (cleaned.length <= 36) return cleaned;
    return '${cleaned.substring(0, 36)}…';
  }
}