import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:neura_chat/data/models/chat_message.dart';
import 'package:neura_chat/presentation/widgets/chat_input_bar.dart';
import 'package:neura_chat/presentation/widgets/message_bubble.dart';
import 'package:neura_chat/services/ollama_service.dart';
import 'package:neura_chat/services/session_manager.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final controller = TextEditingController();
  final uuid = const Uuid();

  @override
  Widget build(BuildContext context) {
    final session = Provider.of<SessionManager>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Neura Chat'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, "/history");
            },
            icon: const Icon(Icons.history),
          ),
          IconButton(
            onPressed: () {
              session.createNewSession();
            },
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: session.messages.length,
                  itemBuilder: (context, index) {
                    final msg = session.messages[index];
                    return MessageBubble(msg: msg);
                  },
                ),
              ),

              if (session.isTyping)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      SizedBox(width: 5),
                      Text(
                        "OLlama is typing...",
                        style: TextStyle(
                          fontStyle: FontStyle.italic,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),

              Padding(
                padding: EdgeInsets.all(8.w),
                child: ChatInputBar(
                  onSend: (text) async {
                    final userMsg = ChatMessage(
                      id: uuid.v4(),
                      sender: "user",
                      text: text,
                      timeStamp: DateTime.now(),
                    );

                    session.addMessage(userMsg);

                    if (kDebugMode) {
                      print("[chat screen] USER: $text");
                    }

                    // Add empty bot message to fill with streamed text
                    final botId = uuid.v4();

                    session.addMessage(
                      ChatMessage(
                        id: botId,
                        sender: "bot",
                        text: "",
                        timeStamp: DateTime.now(),
                      ),
                    );

                    session.setTyping(true);

                    await OllamaService.streamToLlama(
                      prompt: text,
                      onDelta: (chunk) {
                        // update the bubble text chunk by chunk
                        session.appendToMessage(botId, chunk);
                      },
                      onDone: () {
                        session.setTyping(false);
                        if (kDebugMode) {
                          print("[chat screen] Stream Finished.");
                        }
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
