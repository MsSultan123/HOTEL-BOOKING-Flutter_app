import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/chat_message.dart';
import '../../models/user_profile.dart';
import '../../state/auth_state.dart';
import '../../state/chat_state.dart';
import '../../widgets/chat_bubble.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final messages = context.watch<ChatState>().messages;
    final profile = context.watch<AuthState>().currentUser;

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: messages.map((msg) => ChatBubble(message: msg)).toList(),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: const InputDecoration(
                    hintText: 'Message support...',
                  ),
                ),
              ),
              const SizedBox(width: 12),
              IconButton(
                onPressed: () {
                  if (_controller.text.trim().isEmpty) return;
                  final message = ChatMessage(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    conversationId: 'support',
                    senderId: profile.id,
                    senderName: profile.name,
                    message: _controller.text.trim(),
                    sentAt: DateTime.now(),
                    isAdmin: profile.role == UserRole.admin,
                  );
                  context.read<ChatState>().sendMessage(message);
                  _controller.clear();
                },
                icon: const Icon(Icons.send),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
