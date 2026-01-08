import 'package:hive_ce/hive.dart'; 

part 'chat_session.g.dart';

@HiveType(typeId: 2)
class ChatSession {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final DateTime lastUpdated;

  ChatSession({
    required this.id,
    required this.title,
    required this.lastUpdated
  });

  ChatSession copyWith({
    String? title,
    DateTime? lastUpdated,
  }){
    return 
    ChatSession(
      id: id,
      title: title?? this.title, 
      lastUpdated: lastUpdated?? this.lastUpdated
    );
  }
}