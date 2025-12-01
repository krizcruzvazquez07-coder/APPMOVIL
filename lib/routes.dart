import 'package:flutter/material.dart';
import 'views/login_view.dart';
import 'views/register_view.dart';
import 'views/main_app_view.dart';
import 'views/add_pet_view.dart';

final Map<String, WidgetBuilder> appRoutes = {
  '/login': (context) => const LoginView(),
  '/register': (context) => const RegisterView(),
  '/home': (context) => const MainAppView(),
  '/addpet': (context) => const AddPetView(),
};
