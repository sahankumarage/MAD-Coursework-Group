import 'package:fitlife_pro/core/providers/condition_provider.dart';
import 'package:fitlife_pro/features/workout/data/models/workout_model.dart';
import 'package:fitlife_pro/features/workout/presentation/providers/workout_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddWorkoutScreen extends ConsumerStatefulWidget {
  const AddWorkoutScreen({super.key});

  @override
  ConsumerState<AddWorkoutScreen> createState() => _AddWorkoutScreenState();
}

class _AddWorkoutScreenState extends ConsumerState<AddWorkoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _durationController = TextEditingController();
  final _exercisesController = TextEditingController(); // Simple string for now
  DateTime _selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Workout")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: "Workout Name"),
                validator: (val) => val!.isEmpty ? "Enter a name" : null,
              ),
              TextFormField(
                controller: _durationController,
                decoration: const InputDecoration(labelText: "Duration (minutes)"),
                keyboardType: TextInputType.number,
                validator: (val) => val!.isEmpty ? "Enter duration" : null,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                   Text("Date: ${_selectedDate.toLocal().toString().split(' ')[0]}"),
                   const Spacer(),
                   TextButton(
                     onPressed: () async {
                       final date = await showDatePicker(
                         context: context,
                         initialDate: _selectedDate,
                         firstDate: DateTime(2000),
                         lastDate: DateTime(2100),
                       );
                       if (date != null) {
                         setState(() {
                           _selectedDate = date;
                         });
                       }
                     },
                     child: const Text("Pick Date"),
                   )
                ],
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _submit,
                child: const Text("Save Workout"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final condition = ref.read(conditionProvider);
      final newWorkout = WorkoutModel.create(
        name: _nameController.text,
        durationMinutes: int.parse(_durationController.text),
        date: _selectedDate,
        exercises: [], // Keeping it simple for milestone
        condition: condition,
      );

      ref.read(workoutListProvider.notifier).addWorkout(newWorkout);
      Navigator.pop(context);
    }
  }
}
