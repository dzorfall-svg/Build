enum MessageType { text, image, video, file }

class ChatMessage {
  final String text;
  final bool isMe;
  final String time;
  final MessageType type;

  ChatMessage({
    required this.text,
    required this.isMe,
    required this.time,
    required this.type,
  });
}
