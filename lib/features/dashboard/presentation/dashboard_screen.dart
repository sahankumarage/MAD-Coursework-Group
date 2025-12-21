import 'package:fitlife_pro/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:fitlife_pro/core/providers/condition_provider.dart';
import 'package:fitlife_pro/shared/themes/app_theme.dart';
import 'package:fitlife_pro/features/goals/presentation/screens/goal_list_screen.dart';
import 'package:fitlife_pro/features/metrics/presentation/screens/metrics_screen.dart';
import 'package:fitlife_pro/features/medical_analysis/presentation/providers/medical_analysis_provider.dart';
import 'package:fitlife_pro/features/medical_analysis/presentation/screens/medical_checkin_screen.dart';
import 'package:fitlife_pro/features/nutrition/presentation/screens/meal_list_screen.dart';
import 'package:fitlife_pro/features/settings/presentation/screens/settings_screen.dart';
import 'package:fitlife_pro/features/workout/presentation/screens/workout_list_screen.dart';
import 'package:fitlife_pro/shared/widgets/circular_progress_ring.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:ui'; // For standard image filter

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  String _selectedCondition = 'General'; // 'General', 'Heart', 'Diabetes'

  @override
  Widget build(BuildContext context) {
    final dashboardData = ref.watch(dashboardProvider);
    final theme = Theme.of(context);
    
    // Dynamic Greeting
    final hour = DateTime.now().hour;
    String greeting = "Good Morning";
    if (hour >= 12 && hour < 17) greeting = "Good Afternoon";
    if (hour >= 17) greeting = "Good Evening";

    return Scaffold(
      extendBodyBehindAppBar: true, 
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          Container(
             margin: const EdgeInsets.only(right: 16),
             decoration: BoxDecoration(
               color: theme.colorScheme.surface.withValues(alpha: 0.2),
               shape: BoxShape.circle,
             ),
            child: IconButton(
              icon: const Icon(Icons.settings_outlined),
              onPressed: () {
                 Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen()));
              },
            ),
          )
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
              colors: [
                Color(0xFFE8F5E9), // Very light green (Green 50)
                Color(0xFFC8E6C9), // Light green (Green 100)
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _FadeIn(
                    delay: 0,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          greeting,
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: Colors.grey,
                            letterSpacing: 1.2
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "FitLife Pro",
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.primary, // Green Brand Title
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Condition Selector
                  _buildConditionSelector(theme),
                  const SizedBox(height: 20),
                  
                  // Medical Check-in Card (Only if Heart/Diabetes selected)
                  if (_selectedCondition != 'General')
                    _buildMedicalCard(theme, ref),

                  const SizedBox(height: 20),
                  
                  // Hero Section - Stats
                  _FadeIn(
                    delay: 100,
                    child: Center(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // Clean White/Green Look - No Glow
                          CircularProgressRing(
                            progress: dashboardData.progress,
                            label: "${dashboardData.caloriesConsumed}\n/ 2000",
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 40),
                  _FadeIn(
                    delay: 200,
                    child: Text(
                      "Navigate",
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.primary, // Green Header
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Grid Menu
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 1.0,
                    children: [
                      _MinimalistCard(
                        title: "Workouts",
                        subtitle: "${dashboardData.workoutsCompleted} Sessions",
                        icon: Icons.fitness_center_rounded,
                        delay: 300,
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WorkoutListScreen())),
                      ),
                      _MinimalistCard(
                        title: "Nutrition",
                        subtitle: "${dashboardData.caloriesConsumed} KCal",
                        icon: Icons.restaurant_rounded,
                        delay: 400,
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MealListScreen())),
                      ),
                      _MinimalistCard(
                        title: "Metrics",
                        subtitle: "Weight & BMI",
                        icon: Icons.bar_chart_rounded,
                        delay: 500,
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MetricsScreen())),
                      ),
                      _MinimalistCard(
                        title: "Goals",
                        subtitle: "Targets",
                        icon: Icons.flag_rounded, 
                        delay: 600,
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const GoalListScreen())),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildConditionSelector(ThemeData theme) {
    return Container(
      height: 45,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          _selectorButton("General", theme),
          _selectorButton("Heart", theme),
          _selectorButton("Diabetes", theme),
        ],
      ),
    );
  }

  Widget _selectorButton(String label, ThemeData theme) {
    final isSelected = _selectedCondition == label;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() => _selectedCondition = label);
          ref.read(conditionProvider.notifier).setCondition(label);
        },
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? theme.colorScheme.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(25),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.grey,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMedicalCard(ThemeData theme, WidgetRef ref) {
    // Watch provider for latest data
    final medicalState = ref.watch(medicalAnalysisProvider);
    final report = medicalState.latestReport;
    
    // Determine Card Style based on Condition & Risk
    final isHeart = _selectedCondition == 'Heart';
    final isReportRelevant = report?.conditionType == _selectedCondition;
    
    // Colors
    Color startColor, endColor, iconColor;
    String statusText = "Check Status Now";
    IconData iconData;

    if (isReportRelevant && report != null) {
      if (report.riskLevel == 'High') {
        startColor = const Color(0xFFFF5252);
        endColor = const Color(0xFFEF5350);
        statusText = "High Risk • Action Needed";
        iconData = Icons.warning_amber_rounded;
      } else if (report.riskLevel == 'Moderate') {
        startColor = const Color(0xFFFFA726);
        endColor = const Color(0xFFFFB74D);
        statusText = "Moderate • Monitor Closely";
        iconData = Icons.health_and_safety_rounded;
      } else {
        startColor = const Color(0xFF66BB6A);
        endColor = const Color(0xFF81C784);
        statusText = "Healthy • Keep it up";
        iconData = Icons.verified_user_rounded;
      }
      iconColor = Colors.white;
    } else {
      // Default / Empty State
      startColor = isHeart ? const Color(0xFFFFEBEE) : const Color(0xFFE3F2FD);
      endColor = isHeart ? const Color(0xFFFFCDD2) : const Color(0xFFBBDEFB);
      iconColor = isHeart ? Colors.redAccent : Colors.blueAccent;
      statusText = "No recent analysis";
      iconData = isHeart ? Icons.favorite_rounded : Icons.water_drop_rounded;
    }

    return GestureDetector(
      onTap: () {
         Navigator.push(context, MaterialPageRoute(builder: (_) => MedicalCheckInScreen(conditionType: _selectedCondition)))
             .then((_) => ref.read(medicalAnalysisProvider.notifier).refresh()); // Refresh on return
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            colors: isReportRelevant ? [startColor, endColor] : [Colors.white, Colors.white], // Use white for default to keep it clean
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: (isReportRelevant ? startColor : Colors.grey).withOpacity(0.2),
              blurRadius: 15,
              offset: const Offset(0, 8),
            )
          ],
          border: isReportRelevant ? null : Border.all(color: Colors.grey.withOpacity(0.1)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isReportRelevant ? Colors.white.withOpacity(0.2) : startColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  iconData,
                  color: isReportRelevant ? Colors.white : iconColor,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isHeart ? "Heart Health" : "Diabetes Control",
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: isReportRelevant ? Colors.white : Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      statusText,
                      style: TextStyle(
                        color: isReportRelevant ? Colors.white.withOpacity(0.9) : Colors.grey[700],
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: isReportRelevant ? Colors.white : theme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  isReportRelevant ? "View" : "Start",
                  style: TextStyle(
                    color: isReportRelevant ? startColor : Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MinimalistCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final int delay;
  final VoidCallback onTap;

  const _MinimalistCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.delay,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    return _FadeIn(
      delay: delay,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: theme.cardTheme.color,
            borderRadius: BorderRadius.circular(24),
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
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.1), // Subtle green tint
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: theme.colorScheme.primary, size: 28), // Green Icon
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                        letterSpacing: -0.5
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.grey,
                        fontSize: 13,
                        fontWeight: FontWeight.w500
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FadeIn extends StatelessWidget {
  final Widget child;
  final int delay;

  const _FadeIn({required this.child, this.delay = 0});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, 30 * (1 - value)),
          child: Opacity(
            opacity: value,
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}
