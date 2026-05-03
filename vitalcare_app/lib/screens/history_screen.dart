import 'package:flutter/material.dart';

class HistoryScreen extends StatelessWidget {
  final List<Map<String, String>> chats = [
    {"user": "I have fever", "ai": "Take rest and drink water"},
    {"user": "Headache", "ai": "Try to relax and sleep"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Chat History"),
        backgroundColor: Color(0xFF3E7F65),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(10),
        itemCount: chats.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              title: Text("You: ${chats[index]["user"]}"),
              subtitle: Text("AI: ${chats[index]["ai"]}"),
            ),
          );
        },
      ),
    );
  }
}