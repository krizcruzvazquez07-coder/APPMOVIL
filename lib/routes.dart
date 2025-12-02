import 'package:flutter/material.dart';
import 'views/login_view.dart';
import 'views/register_view.dart';
import 'views/main_app_view.dart';
import 'views/add_pet_view.dart';
import 'services/session_service.dart';
//import 'views/sensors_view.dart';

final Map<String, WidgetBuilder> appRoutes = {
  '/login': (context) => const LoginView(),
  '/register': (context) => const RegisterView(),
  '/home': (context) => const MainAppView(),
  '/addpet': (context) {
    final userId = SessionService().userId;
    if (userId != null) {
      return AddPetView(userId: userId);
    }
    // Si no hay sesión, redirigir a login
    return const LoginView();
  },
};
