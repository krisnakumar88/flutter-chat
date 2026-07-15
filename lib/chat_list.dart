import 'package:chat_item/chat_item.dart';
import 'package:flutter/material.dart';

class ChatList extends StatelessWidget {
  ChatList({super.key});

  // final data = [
  //   ChatItem(nama: "Selwa Nander Kumar", message: "asdnasjkdaskjdlkasjdlkasj", date: "November"),
  //   ChatItem(nama: "David Gultom", message: "okey?", date: "Oktober"),
  //   ChatItem(nama: "Eka Agustina", message: "dimana?", date: "September"),
  //   ChatItem(nama: "Krisna", message: "kapan?", date: "Agustus"),
  // ];

  final data = [
    ChatItem(nama: "Selwa", message: "Apa Cerita?", date: "November"),
    ChatItem(nama: "David", message: "Mana Lekku?", date: "Oktober"),
    ChatItem(nama: "Putri", message: "Sayang, kamu dimana?", date: "September"),
    ChatItem(nama: "Krisna", message: "Ngab", date: "Agustus"),
    ChatItem(nama: "Surya", message: "sipp", date: "Agustus"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Quiz PM 223303030311")), //223303030455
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
