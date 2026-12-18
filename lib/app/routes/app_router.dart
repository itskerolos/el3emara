import 'package:flutter/material.dart';

import 'package:el3emara/app/routes/app_routes.dart';
import 'package:el3emara/features/splash/presentation/views/splash_view.dart';

import '../../features/auth/presentation/login_view.dart';

abstract final class AppRouter {
  static final Map<String, WidgetBuilder> routes = {
    AppRoutes.splash: (context) => const StartScreen(),
    AppRoutes.login: (context) => const LoginScreen(),
  };
}