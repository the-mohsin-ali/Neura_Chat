import 'package:flutter/material.dart';
import 'package:neura_chat/services/session_manager.dart';
import 'package:provider/provider.dart';

class ChatHistory extends StatelessWidget {
  const ChatHistory({super.key});

  @override
  Widget build(BuildContext context) {

    final sessions = Provider.of<SessionManager>(context).sessions;

    return Scaffold(
      appBar: AppBar(title: const Text("Chat History"),),
      body: ListView.builder(
        itemCount: sessions.length,
        itemBuilder: (context, index) {
          final s = sessions[index];

          return ListTile(
            title: Text(s.title),
            subtitle: Text(s.lastUpdated.toString()),
            onTap: () {
              Provider.of<SessionManager>(context, listen: false).loadSession(s.id);
              Navigator.pop(context);
            },
          );
        },
      ),
    );
  }
}