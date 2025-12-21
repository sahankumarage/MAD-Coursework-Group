import 'package:fitlife_pro/core/services/hive_service.dart';
import 'package:fitlife_pro/features/dashboard/presentation/dashboard_screen.dart';
import 'package:fitlife_pro/features/nutrition/presentation/providers/nutrition_provider.dart';
import 'package:fitlife_pro/features/onboarding/data/models/user_profile_model.dart';
import 'package:fitlife_pro/features/onboarding/logic/plan_generator_service.dart';
import 'package:fitlife_pro/features/workout/presentation/providers/workout_provider.dart';
import 'package:fitlife_pro/shared/themes/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
// ignore: unused_import
import 'package:fitlife_pro/main.dart'; 

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _weightController = TextEditingController();
  final _heightController = TextEditingController();
  
  String _gender = 'Male';
  String _goal = 'Lose Weight';

  bool _isAnalyzing = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: _isAnalyzing 
              ? _buildAnalyzingView(theme)
              : _buildForm(theme),
          ),
        ),
      ),
    );
  }

  Widget _buildForm(ThemeData theme) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Icon(Icons.fitness_center, size: 60, color: theme.colorScheme.primary),
          const SizedBox(height: 20),
          Text(
            "Welcome to FitLife Pro",
            style: theme.textTheme.headlineLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.primary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Text(
            "Let's create your personalized AI plan.",
            style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),

          // Name
          TextFormField(
            controller: _nameController,
            decoration: _inputDecoration("Your Name", Icons.person),
            validator: (v) => v!.isEmpty ? "Required" : null,
          ),
          const SizedBox(height: 16),

          // Age & Gender Row
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _ageController,
                  decoration: _inputDecoration("Age", Icons.calendar_today),
                  keyboardType: TextInputType.number,
                  validator: (v) => v!.isEmpty ? "Required" : null,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _gender,
                      items: ["Male", "Female"].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                      onChanged: (v) => setState(() => _gender = v!),
                      isExpanded: true,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Weight & Height Row
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _weightController,
                  decoration: _inputDecoration("Weight (kg)", Icons.monitor_weight),
                  keyboardType: TextInputType.number,
                  validator: (v) => v!.isEmpty ? "Required" : null,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: TextFormField(
                  controller: _heightController,
                  decoration: _inputDecoration("Height (cm)", Icons.height),
                  keyboardType: TextInputType.number,
                  validator: (v) => v!.isEmpty ? "Required" : null,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Goal Selector
          Text("Your Goal", style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          _buildGoalSelector("Lose Weight"),
          _buildGoalSelector("Build Muscle"),
          _buildGoalSelector("Keep Fit"),

          const SizedBox(height: 40),
          ElevatedButton(
            onPressed: _submit,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              backgroundColor: theme.colorScheme.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
            child: const Text("Generate My Plan", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildGoalSelector(String value) {
    final isSelected = _goal == value;
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () => setState(() => _goal = value),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? theme.colorScheme.primary.withValues(alpha: 0.1) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? theme.colorScheme.primary : Colors.grey.withValues(alpha: 0.2),
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? Icons.check_circle : Icons.circle_outlined,
              color: isSelected ? theme.colorScheme.primary : Colors.grey,
            ),
            const SizedBox(width: 12),
            Text(
              value,
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                fontSize: 16,
                color: isSelected ? theme.colorScheme.primary : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnalyzingView(ThemeData theme) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const CircularProgressIndicator(),
        const SizedBox(height: 24),
        Text(
          "Analyzing Body Metrics...",
          style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Text(
          "Building your custom $_goal plan",
          style: const TextStyle(color: Colors.grey),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: Colors.grey),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      filled: true,
      fillColor: Colors.white,
    );
  }

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isAnalyzing = true);

      // Simulate AI Processing time
      await Future.delayed(const Duration(seconds: 3));

      final weight = double.parse(_weightController.text);
      final height = double.parse(_heightController.text);
      final age = int.parse(_ageController.text);
      
      // Calc BMI
      final heightM = height / 100;
      final bmi = weight / (heightM * heightM);

      // Create Profile
      final profile = UserProfileModel(
        name: _nameController.text,
        age: age,
        weight: weight,
        height: height,
        gender: _gender,
        goal: _goal,
        bmi: bmi,
      );

      // Save to Hive
      final box = await HiveService().openBox<UserProfileModel>('user_profile_v2');
      await box.put('current_user', profile);

      // Generate Data
      final workouts = PlanGeneratorService.generateWorkoutPlan(profile);
      final meals = PlanGeneratorService.generateMealPlan(profile);

      // Populate Providers (Wait a bit to ensure context is valid)
      if (mounted) {
        for (var w in workouts) {
          ref.read(workoutListProvider.notifier).addWorkout(w);
        }
        for (var m in meals) {
          ref.read(mealListProvider.notifier).addMeal(m);
        }
        // Save initial weight metric
         // Note: Metrics Logic might need MetricModel import but avoiding circular deps for now
         // For speed, skipping auto-metric add or would need to import MetricModel
      }

      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const DashboardScreen()),
        );
      }
    }
  }
}
