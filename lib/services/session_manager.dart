import 'package:flutter/material.dart';
import 'package:neura_chat/data/models/chat_message.dart';
import 'package:neura_chat/data/models/chat_session.dart';
import 'package:neura_chat/data/storage/hive_services.dart';
import 'package:uuid/uuid.dart';

class SessionManager extends ChangeNotifier {
  String? currentSessionId;
  final uuid = const Uuid();

  List<ChatSession> get sessions => HiveServices.sessionsBox.values.toList();

  List<ChatMessage> get messages => currentSessionId == null
      ? []
      : HiveServices.getMessages(currentSessionId!);

  void createNewSession() {
    final id = uuid.v4();
    final session = ChatSession(
      id: id,
      title: "New Chat",
      lastUpdated: DateTime.now(),
    );

    HiveServices.saveSession(session);
    HiveServices.saveMessages(id, []);

    currentSessionId = id;
    notifyListeners();
  }

  void loadSession(String sessionId) {
    currentSessionId = sessionId;
    notifyListeners();
  }

  void addMessage(ChatMessage msg) {
    if (currentSessionId == null) return;

    final msgs = HiveServices.getMessages(currentSessionId!);
    msgs.add(msg);
    HiveServices.saveMessages(currentSessionId!, msgs);

    final session = HiveServices.sessionsBox.get(currentSessionId!)!;
    HiveServices.saveSession(session.copyWith(lastUpdated: DateTime.now()));

    notifyListeners();
  }

  void appendToMessage(String id, String chunk) {
  if (currentSessionId == null) return;

  final msgs = HiveServices.getMessages(currentSessionId!);
  final index = msgs.indexWhere((m) => m.id == id);
  if (index == -1) return;

  // update text
  msgs[index] = msgs[index].copyWith(
    text: msgs[index].text + chunk,
  );

  // save back into Hive
  HiveServices.saveMessages(currentSessionId!, msgs);

  notifyListeners();
}


  void setTyping(bool val) {
    _isTyping = val;
    notifyListeners();
  }

  bool _isTyping = false;
  bool get isTyping => _isTyping;
}
