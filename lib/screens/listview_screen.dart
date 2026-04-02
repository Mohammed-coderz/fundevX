import 'package:flutter/material.dart';

import '../model/chat_model.dart';

class ListviewScreen extends StatefulWidget {
  const ListviewScreen({super.key});

  @override
  State<ListviewScreen> createState() => _ListviewScreenState();
}

class _ListviewScreenState extends State<ListviewScreen> {
  List<ChatModel> chats = [
    ChatModel(
      name: "funDev x",
      lastMessage: "task ?",
      time: "11:00",
      imageURL:
          "https://upload.wikimedia.org/wikipedia/commons/b/b6/Image_created_with_a_mobile_phone.png",
    ),
    ChatModel(
      name: "mohammed",
      lastMessage: "task ?",
      time: "11:00",
      imageURL:
          "https://upload.wikimedia.org/wikipedia/commons/b/b6/Image_created_with_a_mobile_phone.png",
    ),
    ChatModel(
      name: "zaid",
      lastMessage: "task ?",
      time: "11:00",
      imageURL:
          "https://upload.wikimedia.org/wikipedia/commons/b/b6/Image_created_with_a_mobile_phone.png",
      isRead: false,
    ),
    ChatModel(
      name: "musab",
      lastMessage: "task ?",
      time: "11:00",
      imageURL:
          "https://upload.wikimedia.org/wikipedia/commons/b/b6/Image_created_with_a_mobile_phone.png",
    ),
    ChatModel(
      name: "mutaz",
      lastMessage: "task ?",
      time: "11:00",
      imageURL:
          "https://upload.wikimedia.org/wikipedia/commons/b/b6/Image_created_with_a_mobile_phone.png",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: Text("Listview Screen"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: ListView.separated(
        itemCount: chats.length,
        separatorBuilder: (context, index) {
          return Divider();
        },
        itemBuilder: (context, index) {
          return Container(
            padding: EdgeInsetsGeometry.symmetric(
              horizontal: size.width * 0.02,
              vertical: size.height * 0.02,
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundImage: NetworkImage(chats[index].imageURL),
                ),
                SizedBox(width: size.width * 0.02),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(chats[index].name),
                    Text(chats[index].lastMessage),
                  ],
                ),
                Spacer(),
                Column(
                  children: [
                    Text(chats[index].time),
                    chats[index].isRead ? Icon(Icons.read_more) : SizedBox(),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
