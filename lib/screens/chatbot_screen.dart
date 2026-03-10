import 'package:flutter/material.dart';

import '../services/chat_history_service.dart';
import '../services/language_service.dart';

class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final ChatHistoryService _chatService = ChatHistoryService();
  final LanguageService _languageService = LanguageService();
  final TextEditingController _searchController = TextEditingController();
  bool _didAutoOpenFirstChat = false;

  @override
  void initState() {
    super.initState();
    _chatService.addListener(_refresh);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _didAutoOpenFirstChat) return;
      _didAutoOpenFirstChat = true;
      final initial = _chatService.conversations.isNotEmpty
          ? _chatService.conversations.first
          : _chatService.createConversation();
      _openConversation(context, initial.id, autofocusComposer: true);
    });
  }

  @override
  void dispose() {
    _chatService.removeListener(_refresh);
    _searchController.dispose();
    super.dispose();
  }

  void _refresh() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = _languageService.isArabic;
    final all = _chatService.conversations;
    final query = _searchController.text.trim().toLowerCase();
    final filtered = all.where((chat) {
      if (query.isEmpty) return true;
      return chat.title.toLowerCase().contains(query) ||
          chat.lastMessagePreview.toLowerCase().contains(query);
    }).toList();

    final pinned = filtered.where((e) => e.isPinned).toList();
    final recent = filtered.where((e) => !e.isPinned).toList();

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: const Color(0xFFF6F8FC),
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            isArabic ? 'محادثات الذكاء الاصطناعي' : 'AI Conversations',
                            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                          ),
                        ),
                        ElevatedButton.icon(
                          onPressed: () {
                            final newChat = _chatService.createConversation();
                            _openConversation(context, newChat.id);
                          },
                          style: ElevatedButton.styleFrom(
                            elevation: 0,
                            backgroundColor: Colors.blue.shade700,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          ),
                          icon: const Icon(Icons.add_comment_outlined, size: 18),
                          label: Text(isArabic ? 'محادثة جديدة' : 'New Chat'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _searchController,
                      onChanged: (_) => setState(() {}),
                      decoration: InputDecoration(
                        hintText: isArabic ? 'ابحث في المحادثات...' : 'Search conversations...',
                        prefixIcon: const Icon(Icons.search_rounded),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(color: Colors.grey.shade200),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(color: Colors.grey.shade200),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: filtered.isEmpty
                    ? _ConversationsEmptyState(isArabic: isArabic)
                    : ListView(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                        children: [
                          if (pinned.isNotEmpty) ...[
                            _SectionTitle(label: isArabic ? 'مثبتة' : 'Pinned'),
                            ...pinned.map((chat) => _ConversationTile(
                                  chat: chat,
                                  isArabic: isArabic,
                                  onTap: () => _openConversation(context, chat.id),
                                  onRename: () => _showRenameDialog(chat),
                                  onDelete: () => _chatService.deleteConversation(chat.id),
                                  onPinToggle: () => _chatService.togglePinConversation(chat.id),
                                )),
                            const SizedBox(height: 6),
                          ],
                          _SectionTitle(label: isArabic ? 'الأحدث' : 'Recent'),
                          ...recent.map((chat) => _ConversationTile(
                                chat: chat,
                                isArabic: isArabic,
                                onTap: () => _openConversation(context, chat.id),
                                onRename: () => _showRenameDialog(chat),
                                onDelete: () => _chatService.deleteConversation(chat.id),
                                onPinToggle: () => _chatService.togglePinConversation(chat.id),
                              )),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openConversation(BuildContext context, String conversationId, {bool autofocusComposer = false}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => _ChatConversationScreen(
          conversationId: conversationId,
          chatService: _chatService,
          languageService: _languageService,
          autofocusComposer: autofocusComposer,
        ),
      ),
    );
  }

  void _showRenameDialog(ChatConversation chat) {
    final controller = TextEditingController(text: chat.title);
    final isArabic = _languageService.isArabic;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isArabic ? 'إعادة تسمية المحادثة' : 'Rename chat'),
        content: TextField(controller: controller),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(isArabic ? 'إلغاء' : 'Cancel')),
          ElevatedButton(
            onPressed: () {
              _chatService.renameConversation(chat.id, controller.text);
              Navigator.pop(context);
            },
            child: Text(isArabic ? 'حفظ' : 'Save'),
          ),
        ],
      ),
    );
  }
}

class _ChatConversationScreen extends StatefulWidget {
  final String conversationId;
  final ChatHistoryService chatService;
  final LanguageService languageService;
  final bool autofocusComposer;

  const _ChatConversationScreen({
    required this.conversationId,
    required this.chatService,
    required this.languageService,
    this.autofocusComposer = false,
  });

  @override
  State<_ChatConversationScreen> createState() => _ChatConversationScreenState();
}

class _ChatConversationScreenState extends State<_ChatConversationScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isAiLoading = false;
  String? _errorText;

  List<String> get _starterPrompts => [
        'What majors fit my average?',
        'Compare Computer Science and Cybersecurity',
        'What universities in Nablus offer IT majors?',
        'What can I study with the scientific stream?',
      ];

  @override
  void initState() {
    super.initState();
    widget.chatService.addListener(_refresh);
  }

  @override
  void dispose() {
    widget.chatService.removeListener(_refresh);
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _refresh() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = widget.languageService.isArabic;
    final chat = widget.chatService.getById(widget.conversationId);

    if (chat == null) {
      return Scaffold(
        appBar: AppBar(title: Text(isArabic ? 'المحادثة غير موجودة' : 'Chat not found')),
        body: Center(child: Text(isArabic ? 'لم يتم العثور على المحادثة.' : 'Conversation was deleted.')),
      );
    }

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: const Color(0xFFF6F8FC),
        appBar: AppBar(
          elevation: 0,
          titleSpacing: 0,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(chat.title, maxLines: 1, overflow: TextOverflow.ellipsis),
              Text(
                isArabic ? 'موضوع منفصل' : 'Separate topic chat',
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              ),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              tooltip: isArabic ? 'إعادة تسمية' : 'Rename',
              onPressed: () => _showRenameDialog(chat, isArabic),
            ),
          ],
        ),
        body: Column(
          children: [
            if (_errorText != null)
              Container(
                width: double.infinity,
                margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.red.shade200),
                ),
                child: Text(_errorText!, style: TextStyle(color: Colors.red.shade700)),
              ),
            Expanded(
              child: chat.messages.isEmpty
                  ? _ChatEmptyState(
                      isArabic: isArabic,
                      prompts: _starterPrompts,
                      onPromptTap: (text) {
                        _messageController.text = text;
                        _sendMessage();
                      },
                    )
                  : ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                      itemCount: chat.messages.length,
                      itemBuilder: (context, index) {
                        final message = chat.messages[index];
                        return _MessageBubble(
                          text: message.text,
                          isUser: message.isUser,
                          time: _formatTime(message.timestamp),
                        );
                      },
                    ),
            ),
            if (_isAiLoading)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8, offset: const Offset(0, 3)),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.blue.shade700),
                        ),
                        const SizedBox(width: 8),
                        Text(isArabic ? 'المساعد يكتب...' : 'AI is typing...'),
                      ],
                    ),
                  ),
                ),
              ),
            _ChatComposer(
              controller: _messageController,
              enabled: !_isAiLoading,
              autofocus: widget.autofocusComposer,
              hint: isArabic ? 'اكتب سؤالك...' : 'Ask about universities, majors, or cutoffs...',
              sendLabel: isArabic ? 'إرسال' : 'Send',
              onSend: _sendMessage,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _sendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _errorText = null;
      _isAiLoading = true;
    });
    widget.chatService.addMessage(conversationId: widget.conversationId, text: text, isUser: true);
    _messageController.clear();
    _jumpToBottom();

    try {
      await Future.delayed(const Duration(milliseconds: 900));
      final aiReply = _mockReply(text, widget.languageService.isArabic);
      widget.chatService.addMessage(conversationId: widget.conversationId, text: aiReply, isUser: false);
    } catch (_) {
      _errorText = widget.languageService.isArabic
          ? 'تعذر إكمال الرد حالياً. حاول مرة أخرى.'
          : 'Could not complete AI reply now. Please try again.';
    } finally {
      if (mounted) {
        setState(() => _isAiLoading = false);
        _jumpToBottom();
      }
    }
  }

  void _jumpToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent + 120,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  String _mockReply(String userMessage, bool isArabic) {
    final msg = userMessage.toLowerCase();
    if (msg.contains('compare') || msg.contains('مقارنة')) {
      return isArabic
          ? 'يمكنني مساعدتك بالمقارنة حسب: فرص العمل، المعدلات المطلوبة، الرسوم، والجامعات المتاحة. أخبرني التخصصين.'
          : 'I can compare majors by career paths, required averages, tuition, and available universities. Tell me the two majors.';
    }
    if (msg.contains('nablus') || msg.contains('نابلس')) {
      return isArabic
          ? 'في نابلس، يمكننا البدء بجامعات المدينة ثم فلترة تخصصات IT أو الهندسة حسب معدل القبول.'
          : 'In Nablus, we can start with local universities and filter IT or engineering majors by cutoff average.';
    }
    return isArabic
        ? 'فكرة ممتازة 👌 أنصحك بفتح محادثة جديدة لكل موضوع (معدل، مقارنة، مدينة) حتى تبقى النتائج واضحة ومنظمة.'
        : 'Great question 👌 I recommend keeping one topic per chat (average, comparison, city) so results stay clear and organized.';
  }

  void _showRenameDialog(ChatConversation chat, bool isArabic) {
    final controller = TextEditingController(text: chat.title);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isArabic ? 'إعادة تسمية المحادثة' : 'Rename chat'),
        content: TextField(controller: controller),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(isArabic ? 'إلغاء' : 'Cancel')),
          ElevatedButton(
            onPressed: () {
              widget.chatService.renameConversation(chat.id, controller.text);
              Navigator.pop(context);
            },
            child: Text(isArabic ? 'حفظ' : 'Save'),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime dateTime) {
    final h = dateTime.hour.toString().padLeft(2, '0');
    final m = dateTime.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }
}

class _SectionTitle extends StatelessWidget {
  final String label;
  const _SectionTitle({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 2),
      child: Text(
        label,
        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.grey.shade700),
      ),
    );
  }
}

class _ConversationTile extends StatelessWidget {
  final ChatConversation chat;
  final bool isArabic;
  final VoidCallback onTap;
  final VoidCallback onRename;
  final VoidCallback onDelete;
  final VoidCallback onPinToggle;

  const _ConversationTile({
    required this.chat,
    required this.isArabic,
    required this.onTap,
    required this.onRename,
    required this.onDelete,
    required this.onPinToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14), side: BorderSide(color: Colors.grey.shade200)),
      child: ListTile(
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        title: Text(chat.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(
          chat.lastMessagePreview.isEmpty
              ? (isArabic ? 'لا توجد رسائل بعد' : 'No messages yet')
              : chat.lastMessagePreview,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            if (value == 'rename') onRename();
            if (value == 'delete') onDelete();
            if (value == 'pin') onPinToggle();
          },
          itemBuilder: (_) => [
            PopupMenuItem(value: 'rename', child: Text(isArabic ? 'إعادة تسمية' : 'Rename')),
            PopupMenuItem(value: 'pin', child: Text(chat.isPinned ? (isArabic ? 'إلغاء التثبيت' : 'Unpin') : (isArabic ? 'تثبيت' : 'Pin'))),
            PopupMenuItem(value: 'delete', child: Text(isArabic ? 'حذف' : 'Delete')),
          ],
        ),
      ),
    );
  }
}

class _ConversationsEmptyState extends StatelessWidget {
  final bool isArabic;
  const _ConversationsEmptyState({required this.isArabic});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 130,
              height: 130,
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Icon(Icons.forum_outlined, size: 56, color: Colors.blue.shade400),
            ),
            const SizedBox(height: 14),
            Text(
              isArabic ? 'لا توجد محادثات بعد' : 'No conversations yet',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text(
              isArabic
                  ? 'ابدأ محادثة جديدة لكل موضوع لتحصل على نتائج أدق.'
                  : 'Start a new chat per topic for clearer answers.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChatEmptyState extends StatelessWidget {
  final bool isArabic;
  final List<String> prompts;
  final ValueChanged<String> onPromptTap;

  const _ChatEmptyState({
    required this.isArabic,
    required this.prompts,
    required this.onPromptTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 3)),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isArabic ? 'ابدأ هذه المحادثة' : 'Start this conversation',
                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
              ),
              const SizedBox(height: 10),
              ...prompts.map(
                (prompt) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      alignment: AlignmentDirectional.centerStart,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      side: BorderSide(color: Colors.blue.shade100),
                    ),
                    onPressed: () => onPromptTap(prompt),
                    child: Text(prompt),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MessageBubble extends StatelessWidget {
  final String text;
  final bool isUser;
  final String time;

  const _MessageBubble({required this.text, required this.isUser, required this.time});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isUser ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 330),
        child: Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: isUser ? Colors.blue.shade700 : Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8, offset: const Offset(0, 3)),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                text,
                style: TextStyle(
                  color: isUser ? Colors.white : const Color(0xFF1F2937),
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                time,
                style: TextStyle(
                  color: isUser ? Colors.white70 : Colors.grey.shade500,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChatComposer extends StatelessWidget {
  final TextEditingController controller;
  final bool enabled;
  final bool autofocus;
  final String hint;
  final String sendLabel;
  final VoidCallback onSend;

  const _ChatComposer({
    required this.controller,
    required this.enabled,
    this.autofocus = false,
    required this.hint,
    required this.sendLabel,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 12, offset: const Offset(0, -2)),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              enabled: enabled,
              autofocus: autofocus,
              minLines: 1,
              maxLines: 4,
              textInputAction: TextInputAction.newline,
              decoration: InputDecoration(
                hintText: hint,
                filled: true,
                fillColor: const Color(0xFFF7F9FC),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: Colors.grey.shade200),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: Colors.grey.shade200),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: enabled ? onSend : null,
            style: ElevatedButton.styleFrom(
              elevation: 0,
              backgroundColor: Colors.blue.shade700,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.send_rounded, size: 18),
                const SizedBox(width: 6),
                Text(sendLabel),
              ],
            ),
          ),
        ],
      ),
    );
  }
}