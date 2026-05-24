import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_data.dart';

class StorageService {
  // Ключи для текущего пользователя
  static const String _currentUserNameKey = 'current_user_name';
  static const String _currentUserEmailKey = 'current_user_email';
  static const String _isLoggedInKey = 'is_logged_in';

  // Сохранение данных ТЕКУЩЕГО пользователя
  static Future<void> saveCurrentUser(UserData userData) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_currentUserNameKey, userData.name);
    await prefs.setString(_currentUserEmailKey, userData.email);
    await prefs.setBool(_isLoggedInKey, true);
  }

  // Загрузка данных ТЕКУЩЕГО пользователя
  static Future<UserData?> loadCurrentUser() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? name = prefs.getString(_currentUserNameKey);
    final String? email = prefs.getString(_currentUserEmailKey);
    
    if (name != null && email != null) {
      return UserData(name: name, email: email);
    }
    return null;
  }

  // Проверка авторизации
  static Future<bool> isLoggedIn() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isLoggedInKey) ?? false;
  }

  // Выход из аккаунта
  static Future<void> logout() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isLoggedInKey, false);
    // Опционально: очистить данные текущего пользователя
    // await prefs.remove(_currentUserNameKey);
    // await prefs.remove(_currentUserEmailKey);
  }
}