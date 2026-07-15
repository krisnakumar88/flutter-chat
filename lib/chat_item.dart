import 'package:chat_item/chat_detail.dart';
import 'package:flutter/material.dart';

class ChatItem extends StatefulWidget {
  final String nama;
  final String message;
  final String date;

  const ChatItem({
    super.key,
    required this.nama,
    required this.message,
    required this.date,
  });

  @override
  State<ChatItem> createState() => _ChatItemState();
}

class _ChatItemState extends State<ChatItem> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) {
              return ChatDetail(nama: widget.nama, text: widget.message, date: widget.date,);
            },
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.all(16),
        margin: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.blueGrey,
          border: Border.all(color: Colors.blue, width: 2),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundImage: AssetImage('images/avatar2.jpeg'),
            ), // cuman ganti ini
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.nama,
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Padding(padding: EdgeInsets.all(2)),
                    Row(
                      children: [
                        Icon(Icons.check, size: 18, color: Colors.blue),
                        Text(
                          widget.message,
                          style: TextStyle(color: Colors.black),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Text(widget.date, style: TextStyle(color: Colors.black)),
          ],
        ),
      ),
    );
  }
}
