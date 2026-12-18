import 'dart:async';

import 'package:flutter/material.dart';

import 'package:el3emara/app/routes/app_routes.dart';
import 'package:el3emara/core/theme/app_colors.dart';
import 'package:el3emara/core/widgets/app_logo.dart';

class StartScreen extends StatefulWidget {
  const StartScreen({super.key});

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  late final Timer timer;

  @override
  void initState() {
    super.initState();

    timer = Timer(
      const Duration(milliseconds: 1600),
          () {
        if (!mounted) return;

        Navigator.pushReplacementNamed(
          context,
          AppRoutes.login,
        );
      },
    );
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Brand(width: 150),

              SizedBox(height: 32),

              SizedBox(
                width: 96,
                child: LinearProgressIndicator(
                  color: AppColors.blue,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}