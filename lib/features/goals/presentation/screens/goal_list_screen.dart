import 'package:fitlife_pro/features/goals/data/models/goal_model.dart';
import 'package:fitlife_pro/features/goals/presentation/providers/goal_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GoalListScreen extends ConsumerWidget {
  const GoalListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goals = ref.watch(goalListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Fitness Goals')),
      body: goals.isEmpty
          ? const Center(child: Text("No goals set yet."))
          : ListView.builder(
              itemCount: goals.length,
              itemBuilder: (context, index) {
                final goal = goals[index];
                return Dismissible(
                   key: Key(goal.id),
                  background: Container(color: Colors.red),
                  onDismissed: (_) {
                    ref.read(goalListProvider.notifier).deleteGoal(goal.id);
                  },
                  child: Card(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(goal.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                              if (goal.isCompleted) const Icon(Icons.check_circle, color: Colors.green),
                            ],
                          ),
                          const SizedBox(height: 10),
                          LinearProgressIndicator(
                            value: (goal.currentValue / goal.targetValue).clamp(0.0, 1.0),
                            backgroundColor: Colors.grey.shade200,
                            minHeight: 10,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("${goal.currentValue.toStringAsFixed(1)} / ${goal.targetValue}"),
                              Text("${((goal.currentValue / goal.targetValue) * 100).clamp(0, 100).toStringAsFixed(0)}%"),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                             mainAxisAlignment: MainAxisAlignment.end,
                             children: [
                               TextButton(
                                 onPressed: () => _showUpdateDialog(context, ref, goal),
                                 child: const Text("Update Progress"),
                               )
                             ],
                          )
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddDialog(BuildContext context, WidgetRef ref) {
    final titleController = TextEditingController();
    final targetController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("New Goal"),
          content: Column(
             mainAxisSize: MainAxisSize.min,
             children: [
               TextField(controller: titleController, decoration: const InputDecoration(labelText: "Goal Title (e.g. Lost Weight)")),
               TextField(controller: targetController, decoration: const InputDecoration(labelText: "Target Value"), keyboardType: TextInputType.number),
             ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
            TextButton(
              onPressed: () {
                 if (titleController.text.isNotEmpty && targetController.text.isNotEmpty) {
                   ref.read(goalListProvider.notifier).addGoal(
                     GoalModel.create(
                       title: titleController.text,
                       targetValue: double.parse(targetController.text),
                     )
                   );
                   Navigator.pop(context);
                 }
              },
              child: const Text("Add"),
            )
          ],
        );
      },
    );
  }

    void _showUpdateDialog(BuildContext context, WidgetRef ref, GoalModel goal) {
    final currentController = TextEditingController(text: goal.currentValue.toString());

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Update Progress"),
          content: TextField(
            controller: currentController,
            decoration: const InputDecoration(labelText: "Current Value"),
            keyboardType: TextInputType.number,
          ),
          actions: [
             TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
             TextButton(
               onPressed: () {
                 final val = double.tryParse(currentController.text);
                 if (val != null) {
                   ref.read(goalListProvider.notifier).updateGoalProgress(goal.id, val);
                   Navigator.pop(context);
                 }
               }, 
               child: const Text("Update")
             ),
          ],
        );
      },
    );
  }
}
