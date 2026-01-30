import 'package:flutter/material.dart';

import '../data/demo_data.dart';
import '../models/chat_message.dart';

class ChatState extends ChangeNotifier {
  final List<ChatMessage> _messages = List.from(DemoData.chatMessages);

  List<ChatMessage> get messages => List.unmodifiable(_messages);

  void sendMessage(ChatMessage message) {
    _messages.add(message);
    notifyListeners();
  }
}
