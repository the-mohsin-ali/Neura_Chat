import 'package:hive_ce/hive.dart'; 

part 'chat_message.g.dart';

@HiveType(typeId: 1)
class ChatMessage {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String sender;

  @HiveField(2)
  final String text;

  @HiveField(3)
  final DateTime timeStamp;

  ChatMessage({
    required this.id,
    required this.sender,
    required this.text,
    required this.timeStamp,
  });

  ChatMessage copyWith({
    String? id,
    String? sender,
    String? text,
    DateTime? timeStamp,
  }) {
    return ChatMessage(
      id: id ?? this.id,
      sender: sender ?? this.sender,
      text: text ?? this.text,
      timeStamp: timeStamp ?? this.timeStamp,
    );
  }
}
