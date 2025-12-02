import 'package:flutter/material.dart';
import 'home_view.dart';
import 'profile_view.dart';
import 'my_pets_view.dart';
import 'comments_view.dart';
import 'reports_view.dart';
import '../services/session_service.dart';

class MainAppView extends StatefulWidget {
  const MainAppView({super.key});

  @override
  State<MainAppView> createState() => _MainAppViewState();
}

class _MainAppViewState extends State<MainAppView> {
  int _currentIndex = 0;

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    final userId = SessionService().userId ?? 0; // Si no hay userId, usar 0
    _screens = [
      const HomeView(),
      const MyPetsView(),
      ReportsView(userId: userId),
      const CommentsView(),
      const ProfileView(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        backgroundColor: const Color(0xFFFFF3CD),
        selectedItemColor: const Color(0xFFB67B00),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(
            icon: Icon(Icons.pets),
            label: 'Mis Mascotas',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.report), label: 'Reportes'),
          BottomNavigationBarItem(
            icon: Icon(Icons.comment),
            label: 'Comentarios',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }
}
