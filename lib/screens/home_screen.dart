import 'package:flutter/material.dart';
import '../models/user_data.dart';
import '../services/storage_service.dart';
import '../widgets/user_info_card.dart';
import 'login_screen.dart';
import 'message_board_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  UserData? _userData;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final data = await StorageService.loadCurrentUser(); // ИЗМЕНЕНО
    if (mounted) {
      setState(() {
        _userData = data;
      });
    }
  }

  Future<void> _onLogout() async {
    await StorageService.logout();
    if (mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Главная'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Выйти',
            onPressed: _onLogout,
          ),
        ],
      ),
      body: Center(
        child: _userData != null
            ? UserInfoCard(userData: _userData!)
            : const CircularProgressIndicator(),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const MessageBoardScreen()),
          );
        },
        icon: const Icon(Icons.message),
        label: const Text('Доска сообщений'),
        backgroundColor: Colors.indigo,
      ),
    );
  }
}