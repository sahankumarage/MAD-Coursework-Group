import 'package:fitlife_pro/features/nutrition/data/models/meal_model.dart';
import 'package:fitlife_pro/features/nutrition/presentation/providers/nutrition_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EditMealScreen extends ConsumerStatefulWidget {
  final MealModel meal;
  const EditMealScreen({super.key, required this.meal});

  @override
  ConsumerState<EditMealScreen> createState() => _EditMealScreenState();
}

class _EditMealScreenState extends ConsumerState<EditMealScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _caloriesController;
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.meal.name);
    _caloriesController = TextEditingController(text: widget.meal.calories.toString());
    _selectedDate = widget.meal.date;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _caloriesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Meal")),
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
              const SizedBox(height: 16),
              TextFormField(
                controller: _caloriesController,
                decoration: const InputDecoration(labelText: "Calories"),
                keyboardType: TextInputType.number,
                validator: (val) => val!.isEmpty ? "Enter calories" : null,
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                   Icon(Icons.calendar_today, color: Theme.of(context).colorScheme.primary),
                   const SizedBox(width: 10),
                   Text(
                     "Date: ${_selectedDate.toLocal().toString().split(' ')[0]}",
                     style: const TextStyle(fontSize: 16),
                   ),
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
                     child: const Text("Change Date"),
                   )
                ],
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submit,
                  child: const Text("Update Meal"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final updatedMeal = widget.meal.copyWith(
        name: _nameController.text,
        calories: int.parse(_caloriesController.text),
        date: _selectedDate,
      );

      ref.read(mealListProvider.notifier).updateMeal(updatedMeal);
      Navigator.pop(context);
    }
  }
}
