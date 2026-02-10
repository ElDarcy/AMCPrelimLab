import 'package:flutter/material.dart';
import '../models/assistant.dart';
import '../models/chat_message.dart';
import '../services/gemini_service.dart';
import '../state/chat_history.dart';
import '../widgets/chat_bubble.dart';
import '../widgets/chat_input.dart';
import '../widgets/empty_state.dart';

class ChatScreen extends StatefulWidget {
  final Assistant assistant;

  const ChatScreen({super.key, required this.assistant});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<ChatMessage> _messages = [];
  final ScrollController _scrollController = ScrollController();
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _messages.addAll(ChatStore.get(widget.assistant.id));
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> sendMessage() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(ChatMessage(
        role: 'user',
        content: text,
        timestamp: DateTime.now(),
      ));
      _loading = true;
    });
    _controller.clear();
    _scrollToBottom();

    final reply = await GeminiService.sendMultiTurnMessage(
      history: _messages,
      systemPrompt: widget.assistant.systemPrompt,
    );

    setState(() {
      _messages.add(ChatMessage(
        role: 'assistant',
        content: reply,
        timestamp: DateTime.now(),
      ));
      _loading = false;
    });

    ChatStore.save(widget.assistant.id, _messages);
    _scrollToBottom();
  }

  void clearChat() {
    setState(() => _messages.clear());
    ChatStore.clear(widget.assistant.id);
  }

  Color getAssistantColor() {
    switch (widget.assistant.id) {
      case 'navigator':
        return Colors.blueAccent;
      case 'legal':
        return Colors.deepPurpleAccent;
      case 'creative':
        return Colors.pinkAccent;
      case 'web':
        return Colors.greenAccent;
      case 'health':
        return Colors.tealAccent;
      default:
        return Colors.grey;
    }
  }

  IconData getAssistantIcon() {
    switch (widget.assistant.id) {
      case 'navigator':
        return Icons.directions;
      case 'legal':
        return Icons.gavel;
      case 'creative':
        return Icons.brush;
      case 'web':
        return Icons.code;
      case 'health':
        return Icons.health_and_safety;
      default:
        return Icons.smart_toy;
    }
  }

  @override
  Widget build(BuildContext context) {
    final assistantColor = getAssistantColor();
    final assistantIcon = getAssistantIcon();
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(
              backgroundColor: assistantColor.withOpacity(0.2),
              child: Icon(
                assistantIcon,
                color: assistantColor,
              ),
            ),
            const SizedBox(width: 12),
            Text(widget.assistant.name),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: clearChat,
            tooltip: 'Clear Chat',
          )
        ],
        backgroundColor: assistantColor.withOpacity(0.1),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              assistantColor.withOpacity(0.05),
              Colors.white,
            ],
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: _messages.isEmpty
                  ? EmptyState(
                text: 'Start chatting with ${widget.assistant.name}',
                icon: Icons.chat_bubble_outline,
                color: assistantColor,
              )
                  : ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.symmetric(vertical: 16),
                itemCount: _messages.length,
                itemBuilder: (_, i) => ChatBubble(
                  message: _messages[i],
                  assistantColor: assistantColor,
                ),
              ),
            ),
            ChatInput(
              controller: _controller,
              onSend: sendMessage,
              loading: _loading,
              assistantColor: assistantColor,
            ),
          ],
        ),
      ),
    );
  }
}