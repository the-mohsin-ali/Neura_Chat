import 'package:hive_ce/hive.dart';
import 'package:neura_chat/data/models/chat_message.dart';
import 'package:neura_chat/data/models/chat_session.dart';
import 'package:neura_chat/data/storage/hive_boxes.dart';

class HiveServices {
  static Future<void> init()async {
    await Hive.openBox<ChatSession>(HiveBoxes.sessionsBox);
    await Hive.openBox<List>(HiveBoxes.messagesBox);
  }

  static Box<ChatSession> get sessionsBox => Hive.box<ChatSession>(HiveBoxes.sessionsBox);

  static Box<List> get messagesBox => Hive.box<List>(HiveBoxes.messagesBox);

  static Future<void> saveSession(ChatSession session) async {
    await sessionsBox.put(session.id, session);
  }

  static Future<void> saveMessages(String sessionId, List messages) async {
    await messagesBox.put(sessionId, messages);
  }

  static List<ChatMessage> getMessages(String sessionId){
    return (messagesBox.get(sessionId, defaultValue: []) as List).cast<ChatMessage>();
  }
}