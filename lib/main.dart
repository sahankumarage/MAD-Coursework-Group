
import 'package:fitlife_pro/core/services/hive_service.dart';
import 'package:fitlife_pro/features/dashboard/presentation/dashboard_screen.dart';
import 'package:fitlife_pro/features/medical_analysis/data/models/medical_report_model.dart';
import 'package:fitlife_pro/features/onboarding/data/models/user_profile_model.dart';
import 'package:fitlife_pro/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:fitlife_pro/shared/themes/app_theme.dart';
import 'package:fitlife_pro/features/workout/data/models/workout_model.dart';
import 'package:fitlife_pro/features/nutrition/data/models/meal_model.dart';
import 'package:fitlife_pro/features/goals/data/models/goal_model.dart';
import 'package:fitlife_pro/features/metrics/data/models/metrics_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive
  await HiveService().init();

  // Register All Adapters Centrally
  // ID 0: Workout
  if (!Hive.isAdapterRegistered(0)) Hive.registerAdapter(WorkoutModelAdapter());
  // ID 1: Meal
  if (!Hive.isAdapterRegistered(1)) Hive.registerAdapter(MealModelAdapter());
  // ID 2: UserProfile
  if (!Hive.isAdapterRegistered(2)) Hive.registerAdapter(UserProfileModelAdapter());
  // ID 3: MedicalReport
  if (!Hive.isAdapterRegistered(3)) Hive.registerAdapter(MedicalReportModelAdapter());
  // ID 4: Metrics
  if (!Hive.isAdapterRegistered(4)) Hive.registerAdapter(MetricsModelAdapter());
  // ID 5: Goal
  if (!Hive.isAdapterRegistered(5)) Hive.registerAdapter(GoalModelAdapter());


  // Check Profile
  bool hasProfile = false;
  try {
    // Attempt to open the box. If schema mismatch occurs, this might fail unless we clear it.
    final box = await HiveService().openBox<UserProfileModel>('user_profile_v2');
    if (box.isNotEmpty) {
      hasProfile = true;
    }
  } catch (e) {
    debugPrint("Error checking profile (Schema mismatch possible, clearing box): $e");
    // Optional: Hive.deleteBoxFromDisk('user_profile');
    // For now, let's rely on user uninstalling to clean full state if needed.
  }

  runApp(ProviderScope(child: FitLifeProApp(startScreen: hasProfile ? const DashboardScreen() : const OnboardingScreen())));
}

class FitLifeProApp extends StatelessWidget {
  final Widget startScreen;
  const FitLifeProApp({super.key, required this.startScreen});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FitLife Pro',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system, // Respect system or force light
      home: startScreen,
      debugShowCheckedModeBanner: false,
    );
  }
}
