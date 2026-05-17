class ChatMessageModel {
  final String sender;
  final String message;
  final String time;
  final bool isMe;
  final bool isSystem;
  final String? avatarUrl;

  ChatMessageModel({
    required this.sender,
    required this.message,
    required this.time,
    this.isMe = false,
    this.isSystem = false,
    this.avatarUrl,
  });
}