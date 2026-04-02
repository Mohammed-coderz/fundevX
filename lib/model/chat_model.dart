class ChatModel {
  final String name;
  final String lastMessage;
  final String time;
  final String imageURL;
  final bool isRead;

  ChatModel({
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.imageURL,
    this.isRead = true,
  });
}
