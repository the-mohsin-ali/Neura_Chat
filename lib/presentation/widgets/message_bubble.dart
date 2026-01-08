import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:neura_chat/data/models/chat_message.dart';

class MessageBubble extends StatelessWidget {

  final ChatMessage msg;

  const MessageBubble({super.key, required this.msg});

  @override
  Widget build(BuildContext context) {

    final isUser = msg.sender == 'user';

    if (kDebugMode) {
      print("[message_bubble]rendering bubble -> sender: ${msg.sender}, text: ${msg.text}");
    }

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin:  EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isUser ? Colors.blue : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(12.r)
        ),
        child: Text(
          msg.text.trimRight(),
          style: TextStyle(color: isUser ? Colors.white : Colors.black, fontSize: 16),
        ),
      ),
    );
  }
}