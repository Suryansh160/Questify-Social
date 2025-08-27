import 'package:flutter/material.dart';
import 'pages/AuthPage.dart';
import 'pages/LoginPage.dart';

class AppRoutes {
  static const String auth = '/';
  static const String login = '/login';

  static Map<String, WidgetBuilder> routes = {
    auth: (context) => const AuthPage(),
    login: (context) => LoginPage(),
  };
}
