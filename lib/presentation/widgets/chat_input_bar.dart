import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChatInputBar extends StatefulWidget {

  final Function(String) onSend; 

  const ChatInputBar({super.key, required this.onSend});

  @override
  State<ChatInputBar> createState() => _ChatInputBarState();
}

class _ChatInputBarState extends State<ChatInputBar> {

  final TextEditingController controller = TextEditingController();
  bool isTyping = false;

  @override
  void initState(){
    super.initState();

    controller.addListener((){
      setState(() {
        isTyping = controller.text.trim().isNotEmpty;
      });
    }
    );
  }

  void _handleSend(){
    final text = controller.text.trim();
    if(text.isEmpty) return;

    widget.onSend(text);
    controller.clear();
  }
  
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25.r),
        border: Border.all(color: Colors.grey.shade300)
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              maxLines: null,
              decoration: const InputDecoration(
                hintText: "Ask Anything",
                border: InputBorder.none
              ),
            )
          ),

          GestureDetector(
            onTap: isTyping ? _handleSend : null,
            child: Icon(Icons.send, color: isTyping ? Colors.black : Colors.grey.shade400, size: 22.sp,),
          )
        ],
      ),
    );
  }
}