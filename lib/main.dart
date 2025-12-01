import 'package:flutter/material.dart';
import 'routes.dart';
import 'views/login_view.dart';

void main() {
  runApp(const PatitasApp());
}

class PatitasApp extends StatelessWidget {
  const PatitasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Patitas Perdidas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Poppins'),
      routes: appRoutes,
      home: const LoginView(),
    );
  }
}
