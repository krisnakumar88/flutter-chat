import 'package:chat_item/chat_item.dart';
import 'package:flutter/material.dart';

class ChatList extends StatelessWidget {
  ChatList({super.key});

  final data = [
    ChatItem(nama: "Selwa Nander Kumar", message: "?", date: "November"),
    ChatItem(nama: "David Gultom", message: "okey?", date: "Oktober"),
    ChatItem(nama: "Eka Agustina", message: "dimana?", date: "September"),
    ChatItem(nama: "Krisna", message: "kapan?", date: "Agustus"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Quiz PM 223303030455")), //223303030311
      body: ListView.separated(
        separatorBuilder: (context, index) {
          return Divider();
        },
        itemCount: data.length,
        itemBuilder: (context, index) {
          var item = data[index];
          return item;
        },
      ),
    );
  }
}
