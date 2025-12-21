import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fitlife_pro/core/utils/nutrition_engine.dart';
import 'package:fitlife_pro/features/profile/presentation/providers/user_profile_provider.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _heightController;
  late TextEditingController _weightController;
  late TextEditingController _ageController;

  Gender _selectedGender = Gender.male;
  ActivityLevel _selectedActivityLevel = ActivityLevel.moderate;
  GoalType _selectedGoal = GoalType.maintain;

  @override
  void initState() {
    super.initState();
    final profile = ref.read(userProfileProvider);

    _heightController = TextEditingController(
      text: profile?.heightCm.toString() ?? '',
    );
    _weightController = TextEditingController(
      text: profile?.weightKg.toString() ?? '',
    );
    _ageController = TextEditingController(text: profile?.age.toString() ?? '');

    if (profile != null) {
      _selectedGender = profile.genderEnum;
      _selectedActivityLevel = profile.activityLevelEnum;
      _selectedGoal = profile.goalEnum;
    }
  }

  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  Future<void> _saveProfile() async {
    if (_formKey.currentState!.validate()) {
      await ref
          .read(userProfileProvider.notifier)
          .updateProfile(
            heightCm: double.parse(_heightController.text),
            weightKg: double.parse(_weightController.text),
            age: int.parse(_ageController.text),
            gender: _selectedGender,
            activityLevel: _selectedActivityLevel,
            goal: _selectedGoal,
          );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile Updated Successfully!')),
        );
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                "Personal Details",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _ageController,
                decoration: const InputDecoration(
                  labelText: 'Age',
                  suffixText: 'years',
                ),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter age' : null,
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _heightController,
                      decoration: const InputDecoration(
                        labelText: 'Height',
                        suffixText: 'cm',
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) => value == null || value.isEmpty
                          ? 'Enter height'
                          : null,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextFormField(
                      controller: _weightController,
                      decoration: const InputDecoration(
                        labelText: 'Weight',
                        suffixText: 'kg',
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) => value == null || value.isEmpty
                          ? 'Enter weight'
                          : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Text(
                "Gender",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Wrap(
                spacing: 10,
                children: Gender.values.map((gender) {
                  return ChoiceChip(
                    label: Text(gender.name.toUpperCase()),
                    selected: _selectedGender == gender,
                    onSelected: (selected) {
                      if (selected) setState(() => _selectedGender = gender);
                    },
                  );
                }).toList(),
              ),

              const SizedBox(height: 24),
              const Text(
                "Activity Level",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              DropdownButton<ActivityLevel>(
                isExpanded: true,
                value: _selectedActivityLevel,
                items: ActivityLevel.values.map((level) {
                  return DropdownMenuItem(
                    value: level,
                    child: Text(
                      level.name.toUpperCase().replaceAll('ACTIVITYLEVEL.', ''),
                    ),
                  );
                }).toList(),
                onChanged: (newValue) {
                  if (newValue != null) {
                    setState(() => _selectedActivityLevel = newValue);
                  }
                },
              ),

              const SizedBox(height: 24),
              const Text(
                "Goal",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Wrap(
                spacing: 10,
                children: GoalType.values.map((goal) {
                  return ChoiceChip(
                    label: Text(
                      goal.name
                          .replaceAll('Weight', '')
                          .replaceAll('Muscle', ''),
                    ),
                    selected: _selectedGoal == goal,
                    onSelected: (selected) {
                      if (selected) setState(() => _selectedGoal = goal);
                    },
                  );
                }).toList(),
              ),

              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: _saveProfile,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(fontSize: 18),
                ),
                child: const Text('Calculate Targets & Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
