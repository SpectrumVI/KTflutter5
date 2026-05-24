class Message {
  final String userName;
  final String text;
  final DateTime timestamp;

  Message({
    required this.userName,
    required this.text,
    required this.timestamp,
  });

  // Преобразование в JSON
  Map<String, dynamic> toJson() {
    return {
      'userName': userName,
      'text': text,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  // Создание из JSON
  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      userName: json['userName'] ?? '',
      text: json['text'] ?? '',
      timestamp: DateTime.parse(json['timestamp'] ?? DateTime.now().toIso8601String()),
    );
  }
}