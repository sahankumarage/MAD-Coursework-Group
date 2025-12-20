import 'package:fitlife_pro/core/providers/condition_provider.dart';
import 'package:fitlife_pro/features/nutrition/data/models/meal_model.dart';
import 'package:fitlife_pro/features/nutrition/presentation/providers/nutrition_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddMealScreen extends ConsumerStatefulWidget {
  const AddMealScreen({super.key});

  @override
  ConsumerState<AddMealScreen> createState() => _AddMealScreenState();
}

class _AddMealScreenState extends ConsumerState<AddMealScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _caloriesController = TextEditingController();
  DateTime _selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Meal")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: "Meal Name"),
                validator: (val) => val!.isEmpty ? "Enter meal name" : null,
              ),
              TextFormField(
                controller: _caloriesController,
                decoration: const InputDecoration(labelText: "Calories"),
                keyboardType: TextInputType.number,
                validator: (val) => val!.isEmpty ? "Enter calories" : null,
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
                child: const Text("Save Meal"),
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
      final newMeal = MealModel.create(
        name: _nameController.text,
        calories: int.parse(_caloriesController.text),
        date: _selectedDate,
        condition: condition,
      );

      ref.read(mealListProvider.notifier).addMeal(newMeal);
      Navigator.pop(context);
    }
  }
}
