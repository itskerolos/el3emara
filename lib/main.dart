import 'package:el3emara/app/routes/app_router.dart';
import 'package:flutter/material.dart';

import 'package:el3emara/core/theme/app_theme.dart';
import 'package:el3emara/features/splash/presentation/views/splash_view.dart';

import 'app/routes/app_routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'العمارة',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
      initialRoute: AppRoutes.splash,
      routes: AppRouter.routes,
    );
  }
}