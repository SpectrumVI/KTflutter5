class UserData {
  final String name;
  final String email;

  UserData({required this.name, required this.email});

  // Преобразование в JSON для сохранения
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
    };
  }

  // Создание из JSON при загрузке
  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      name: json['name'] ?? '',
      email: json['email'] ?? '',
    );
  }
}