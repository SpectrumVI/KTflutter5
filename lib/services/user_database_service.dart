import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_data.dart';

class UserDatabaseService {
  // Ключ для хранения списка всех пользователей
  static const String _allUsersKey = 'all_registered_users';

  // Проверка: существует ли пользователь с таким email
  static Future<bool> isEmailRegistered(String email) async {
    final List<UserData> allUsers = await getAllUsers();
    
    // Ищем пользователя с таким email (без учета регистра)
    return allUsers.any((user) => 
      user.email.toLowerCase() == email.toLowerCase()
    );
  }

  // Добавление нового пользователя в общую базу
  static Future<void> addUser(UserData userData) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    
    // Получаем текущий список всех пользователей
    final List<UserData> allUsers = await getAllUsers();
    
    // Добавляем нового пользователя
    allUsers.add(userData);
    
    // Сохраняем обновленный список в JSON формате
    final List<String> usersJson = allUsers.map((user) => 
      '${user.name}|${user.email}'
    ).toList();
    
    await prefs.setStringList(_allUsersKey, usersJson);
  }

  // Получение всех зарегистрированных пользователей
  static Future<List<UserData>> getAllUsers() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final List<String>? usersJson = prefs.getStringList(_allUsersKey);
    
    if (usersJson == null || usersJson.isEmpty) {
      return [];
    }

    // Парсим данные пользователей
    return usersJson.map((jsonStr) {
      final parts = jsonStr.split('|');
      return UserData(
        name: parts[0],
        email: parts[1],
      );
    }).toList();
  }

  // Получение общего количества зарегистрированных пользователей
  static Future<int> getUserCount() async {
    final List<UserData> allUsers = await getAllUsers();
    return allUsers.length;
  }

  // Удаление пользователя (если нужна такая функция)
  static Future<void> removeUser(String email) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final List<UserData> allUsers = await getAllUsers();
    
    // Удаляем пользователя с указанным email
    allUsers.removeWhere((user) => 
      user.email.toLowerCase() == email.toLowerCase()
    );
    
    // Сохраняем обновленный список
    final List<String> usersJson = allUsers.map((user) => 
      '${user.name}|${user.email}'
    ).toList();
    
    await prefs.setStringList(_allUsersKey, usersJson);
  }
}