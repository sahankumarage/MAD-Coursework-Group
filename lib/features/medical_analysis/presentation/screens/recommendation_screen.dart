import 'package:flutter/material.dart';

class RecommendationScreen extends StatelessWidget {
  final String condition;
  final String riskLevel;
  final List<String> recommendations;
  final String workoutAdvice;
  final String mealAdvice;
  final double healthScore;

  const RecommendationScreen({
    super.key,
    required this.condition,
    required this.riskLevel,
    required this.recommendations,
    required this.workoutAdvice,
    required this.mealAdvice,
    required this.healthScore,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isHighRisk = riskLevel == 'High';
    final isModerate = riskLevel == 'Moderate';
    
    final color = isHighRisk ? Colors.red : (isModerate ? Colors.orange : Colors.green);
    
    return Scaffold(
      appBar: AppBar(title: Text("$condition Analysis"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Gauge / Score Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                 gradient: LinearGradient(colors: [color.withOpacity(0.1), color.withOpacity(0.05)]),
                 borderRadius: BorderRadius.circular(30),
                 border: Border.all(color: color.withOpacity(0.2)),
              ),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 120, height: 120,
                        child: CircularProgressIndicator(
                          value: healthScore / 100,
                          strokeWidth: 12,
                          backgroundColor: Colors.grey[200],
                          valueColor: AlwaysStoppedAnimation(color),
                        ),
                      ),
                      Column(
                        children: [
                           Text("${healthScore.toInt()}", style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                           const Text("Score", style: TextStyle(fontSize: 12, color: Colors.grey)),
                        ],
                      )
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "$riskLevel Risk",
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            sectionHeader(theme, "Personalized Recommendations", Icons.lightbulb),
            ...recommendations.map((e) => ListTile(
              leading: const Icon(Icons.arrow_right, color: Colors.grey),
              title: Text(e),
              contentPadding: EdgeInsets.zero,
            )),
            
            const SizedBox(height: 20),
            _AdviceCard(
              title: "Recommended Workout",
              content: workoutAdvice,
              icon: Icons.fitness_center,
              color: Colors.blueAccent,
            ),
            const SizedBox(height: 16),
            _AdviceCard(
              title: "Dietary Plan",
              content: mealAdvice,
              icon: Icons.restaurant,
              color: Colors.teal,
            ),
            
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: theme.colorScheme.primary,
                foregroundColor: Colors.white,
              ),
              child: const Text("Back to Dashboard"),
            )
          ],
        ),
      ),
    );
  }

  Widget sectionHeader(ThemeData theme, String title, IconData icon) {
    return Row(
      children: [
         Icon(icon, color: Colors.black87),
         const SizedBox(width: 10),
         Expanded(child: Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold))),
      ],
    );
  }
}

class _AdviceCard extends StatelessWidget {
  final String title;
  final String content;
  final IconData icon;
  final Color color;

  const _AdviceCard({required this.title, required this.content, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
     return Container(
       padding: const EdgeInsets.all(16),
       decoration: BoxDecoration(
         color: Colors.white,
         borderRadius: BorderRadius.circular(16),
         boxShadow: [
           BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))
         ]
       ),
       child: Row(
         children: [
           Container(
             padding: const EdgeInsets.all(12),
             decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
             child: Icon(icon, color: color),
           ),
           const SizedBox(width: 16),
           Expanded(
             child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
                 Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                 const SizedBox(height: 4),
                 Text(content, style: TextStyle(color: Colors.grey[700], fontSize: 13)),
               ],
             ),
           )
         ],
       ),
     );
  }
}
