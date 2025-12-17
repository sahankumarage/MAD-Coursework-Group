
import 'package:fitlife_pro/core/services/hive_service.dart';
import 'package:fitlife_pro/shared/themes/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'features/dashboard/presentation/dashboard_screen.dart'; // Will create this next

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive
  await HiveService().init();

  // Firebase removed in favor of custom Node.js Backend

  runApp(const ProviderScope(child: FitLifeProApp()));
}

class FitLifeProApp extends StatelessWidget {
  const FitLifeProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FitLife Pro',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const DashboardScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
