import 'package:fitlife_pro/core/services/hive_service.dart';
import 'package:fitlife_pro/features/profile/presentation/screens/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSettingsCard(
            context,
            icon: Icons.person,
            title: "Profile",
            subtitle: "View and edit your profile information",
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen())),
          ),
          const SizedBox(height: 16),
          _buildSettingsCard(
            context,
            icon: Icons.info_outline,
            title: "About FitLife Pro",
            subtitle: "Version 1.0.0 • Clean Architecture",
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: "FitLife Pro",
                applicationVersion: "1.0.0",
                applicationIcon: const Icon(Icons.fitness_center),
                children: const [
                  Text("Developed using Flutter and Riverpod. Local storage via Hive.")
                ],
              );
            },
          ),
          const SizedBox(height: 16),
          _buildSettingsCard(
            context,
            icon: Icons.delete_forever,
            title: "Reset App Data",
            subtitle: "Clear all local workouts, meals, and goals.",
            isDestructive: true,
            onTap: () => _confirmReset(context),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    bool isDestructive = false,
    required VoidCallback onTap,
  }) {
    final color = isDestructive ? Colors.redAccent : Theme.of(context).colorScheme.primary;

    return Card(
      elevation: 2, // Slightly less elevation for list items
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1), // No withValues(alpha) for back compatibility safety if older flutter
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }

  void _confirmReset(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Reset Data?"),
        content: const Text("This will permanently delete all your local data. This action cannot be undone."),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            onPressed: () async {
              // Not ideal to clear open boxes directly while open, but acceptable for simple reset
              // Better approach: use repository methods to clear all.
              // For now, simpler approach:
              await Hive.box('workouts').clear();
              await Hive.box('meals').clear();
              await Hive.box('metrics').clear();
              await Hive.box('goals').clear();
              
              Navigator.pop(context); // Close dialog
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("All data cleared.")));
            },
            child: const Text("Delete All"),
          ),
        ],
      ),
    );
  }
}
