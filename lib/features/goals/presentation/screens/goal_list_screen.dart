import 'package:fitlife_pro/features/goals/data/models/goal_model.dart';
import 'package:fitlife_pro/core/providers/condition_provider.dart';
import 'package:fitlife_pro/features/goals/presentation/providers/goal_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GoalListScreen extends ConsumerWidget {
  const GoalListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goals = ref.watch(goalListProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Fitness Goals'),
      ),
      body: goals.isEmpty
          ? Center(child: Text("No goals set yet.", style: theme.textTheme.bodyLarge))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: goals.length,
              itemBuilder: (context, index) {
                final goal = goals[index];
                return _GoalCard(goal: goal, ref: ref);
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddDialog(context, ref),
        icon: const Icon(Icons.flag),
        label: const Text("New Goal"),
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
               TextField(controller: titleController, decoration: const InputDecoration(labelText: "Goal Title")),
               TextField(controller: targetController, decoration: const InputDecoration(labelText: "Target Value"), keyboardType: TextInputType.number),
             ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
            TextButton(
              onPressed: () {
                 if (titleController.text.isNotEmpty && targetController.text.isNotEmpty) {
                   final condition = ref.read(conditionProvider);
                   ref.read(goalListProvider.notifier).addGoal(
                     GoalModel.create(
                       title: titleController.text,
                       targetValue: double.parse(targetController.text),
                       condition: condition,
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
}

class _GoalCard extends StatelessWidget {
  final GoalModel goal;
  final WidgetRef ref;

  const _GoalCard({required this.goal, required this.ref});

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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress = (goal.currentValue / goal.targetValue).clamp(0.0, 1.0);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? Colors.white.withValues(alpha: 0.1) : Colors.grey.withValues(alpha: 0.1),
          width: 1,
        ),
         boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ]
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  goal.title, 
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)
                ),
              ),
              if (goal.isCompleted) 
                Icon(Icons.check_circle, color: theme.colorScheme.primary)
              else 
                Text("${(progress * 100).toInt()}%", style: theme.textTheme.titleSmall?.copyWith(color: theme.colorScheme.primary)),
            ],
          ),
          const SizedBox(height: 16),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.1),
            color: theme.colorScheme.primary, // Strict primary color
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
               Text("${goal.currentValue} / ${goal.targetValue}", style: TextStyle(color: Colors.grey)),
               Row(
                 children: [
                   IconButton(
                     icon: const Icon(Icons.edit_outlined),
                     onPressed: () => _showUpdateDialog(context, ref, goal),
                     tooltip: "Update Progress",
                   ),
                   IconButton(
                     icon: const Icon(Icons.delete_outline, color: Colors.grey),
                     onPressed: () => ref.read(goalListProvider.notifier).deleteGoal(goal.id),
                     tooltip: "Delete Goal",
                   ),
                 ],
               )
            ],
          )
        ],
      ),
    );
  }
}
