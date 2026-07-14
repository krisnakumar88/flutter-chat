import 'package:chat_item/chat_item.dart';
import 'package:chat_item/chat_list.dart';
import 'package:flutter/material.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ChatList()
    );
  }
}
