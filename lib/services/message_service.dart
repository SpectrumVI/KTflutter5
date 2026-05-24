import 'package:shared_preferences/shared_preferences.dart';
import '../models/message.dart';

class MessageService {
  static const String _messagesKey = 'board_messages';
  
  // Для того чтобы все пользователи видели сообщения друг друга,
  // нужно использовать серверную базу данных (Firebase, Supabase и т.д.)
  
  // Сохранение нового сообщения
  static Future<void> saveMessage(Message message) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    
    // Получаем существующие сообщения
    final List<Message> messages = await getMessages();
    
    // Добавляем новое
    messages.add(message);
    
    // Преобразуем в JSON и сохраняем
    final List<String> jsonMessages = messages.map((m) => 
      '${m.userName}|${m.text}|${m.timestamp.toIso8601String()}'
    ).toList();
    
    await prefs.setStringList(_messagesKey, jsonMessages);
  }

  // Получение всех сообщений
  static Future<List<Message>> getMessages() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final List<String>? jsonMessages = prefs.getStringList(_messagesKey);
    
    if (jsonMessages == null || jsonMessages.isEmpty) {
      return [];
    }

    // Парсим сообщения
    return jsonMessages.map((jsonStr) {
      final parts = jsonStr.split('|');
      return Message(
        userName: parts[0],
        text: parts[1],
        timestamp: DateTime.parse(parts[2]),
      );
    }).toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp)); // Сортировка: новые сверху
  }
}