import 'package:fitlife_pro/core/services/api_service.dart';
import 'package:fitlife_pro/core/services/hive_service.dart';
import 'package:fitlife_pro/features/medical_analysis/data/models/medical_report_model.dart';
import 'package:fitlife_pro/features/medical_analysis/logic/health_analyzer_service.dart';
import 'package:fitlife_pro/features/medical_analysis/presentation/screens/recommendation_screen.dart';
import 'package:fitlife_pro/features/onboarding/data/models/user_profile_model.dart';
import 'package:fitlife_pro/shared/themes/app_theme.dart';
import 'package:flutter/material.dart';


class MedicalCheckInScreen extends StatefulWidget {
  final String conditionType; // 'Heart' or 'Diabetes'

  const MedicalCheckInScreen({super.key, required this.conditionType});

  @override
  State<MedicalCheckInScreen> createState() => _MedicalCheckInScreenState();
}

class _MedicalCheckInScreenState extends State<MedicalCheckInScreen> {
  final _formKey = GlobalKey<FormState>();
  int _currentStep = 0;
  
  // -- Heart Controllers --
  final _bpSystolicController = TextEditingController();
  final _bpDiastolicController = TextEditingController();
  final _heartRateController = TextEditingController();
  final _cholesterolController = TextEditingController();
  final _ldlController = TextEditingController();
  final _hdlController = TextEditingController();
  
  // -- Diabetes Controllers --
  final _fastingSugarController = TextEditingController();
  final _postMealSugarController = TextEditingController();
  final _hba1cController = TextEditingController();
  final _insulinController = TextEditingController();

  bool _isAnalyzing = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isHeart = widget.conditionType == 'Heart';
    final primaryColor = isHeart ? Colors.redAccent : Colors.blueAccent;

    return Scaffold(
      appBar: AppBar(
        title: Text(isHeart ? "Heart Health Check-in" : "Diabetes Check-in"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Theme(
        data: theme.copyWith(
          colorScheme: theme.colorScheme.copyWith(primary: primaryColor),
        ),
        child: Stepper(
          type: StepperType.vertical,
          currentStep: _currentStep,
          onStepContinue: () {
             if (_currentStep < 2) {
               setState(() => _currentStep += 1);
             } else {
               _analyze(isHeart);
             }
          },
          onStepCancel: () {
            if (_currentStep > 0) {
              setState(() => _currentStep -= 1);
            } else {
              Navigator.pop(context);
            }
          },
          controlsBuilder: (context, details) {
             return Padding(
               padding: const EdgeInsets.only(top: 20.0),
               child: Row(
                 children: [
                   Expanded(
                     child: ElevatedButton(
                       onPressed: _isAnalyzing ? null : details.onStepContinue,
                       style: ElevatedButton.styleFrom(
                         backgroundColor: primaryColor,
                         foregroundColor: Colors.white,
                         padding: const EdgeInsets.symmetric(vertical: 16),
                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                       ),
                       child: _isAnalyzing 
                         ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                         : Text(_currentStep == 2 ? "Analyze Now" : "Next Step"),
                     ),
                   ),
                   const SizedBox(width: 12),
                   if (_currentStep > 0)
                     TextButton(
                       onPressed: details.onStepCancel,
                       child: const Text("Back", style: TextStyle(color: Colors.grey)),
                     ),
                 ],
               ),
             );
          },
          steps: [
            // STEP 1: VITALS
            Step(
              title: const Text("Step 1: Vital Signs"),
              content: Column(
                children: [
                   if (isHeart) ...[
                     Row(
                       children: [
                         Expanded(child: _buildInput(_bpSystolicController, "Systolic BP", Icons.favorite_border)),
                         const SizedBox(width: 10),
                         Expanded(child: _buildInput(_bpDiastolicController, "Diastolic", Icons.favorite_border)),
                       ],
                     ),
                     const SizedBox(height: 16),
                     _buildInput(_heartRateController, "Resting Heart Rate", Icons.monitor_heart),
                   ] else ...[
                     const Text("No specific vitals required for this step. Proceed."),
                   ]
                ],
              ),
              isActive: _currentStep >= 0,
              state: _currentStep > 0 ? StepState.complete : StepState.editing,
            ),

            // STEP 2: LAB DATA
            Step(
              title: const Text("Step 2: Lab Results"),
              content: Column(
                children: [
                   if (isHeart) ...[
                     _buildInput(_cholesterolController, "Total Cholesterol", Icons.water_drop),
                     const SizedBox(height: 16),
                     _buildInput(_ldlController, "LDL (Bad Cholesterol)", Icons.arrow_downward),
                     const SizedBox(height: 16),
                     _buildInput(_hdlController, "HDL (Good Cholesterol)", Icons.arrow_upward),
                   ] else ...[
                      _buildInput(_fastingSugarController, "Fasting Blood Sugar", Icons.wb_twilight),
                      const SizedBox(height: 16),
                      _buildInput(_postMealSugarController, "Post-Meal Sugar", Icons.dinner_dining),
                      const SizedBox(height: 16),
                      _buildInput(_hba1cController, "HbA1c (%)", Icons.percent),
                   ]
                ],
              ),
              isActive: _currentStep >= 1,
              state: _currentStep > 1 ? StepState.complete : StepState.editing,
            ),
            
            // STEP 3: LIFESTYLE / FINAL
            Step(
              title: const Text("Step 3: Other Activity"),
              content: Column(
                children: [
                   if (isHeart) ...[
                     const Text("Does your doctor recommend restricted activity?"),
                     // Add checkbox logic or simple notes if needed. For now simple placeholder.
                   ] else ...[
                      _buildInput(_insulinController, "Daily Insulin Units (Optional)", Icons.medication),
                   ],
                   const SizedBox(height: 20),
                   Container(
                     padding: const EdgeInsets.all(12),
                     decoration: BoxDecoration(color: Colors.orange.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                     child: Row(
                       children: [
                         const Icon(Icons.privacy_tip_outlined, color: Colors.orange, size: 20),
                         const SizedBox(width: 10),
                         const Expanded(child: Text("Data is processed locally on your device.", style: TextStyle(fontSize: 12, color: Colors.deepOrange))),
                       ],
                     ),
                   )
                ],
              ),
              isActive: _currentStep >= 2,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInput(TextEditingController controller, String label, IconData icon) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, size: 20, color: Colors.grey),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }

  void _analyze(bool isHeart) async {
      setState(() => _isAnalyzing = true);

      // Simulate AI Processing
      await Future.delayed(const Duration(seconds: 2));

      Map<String, dynamic> metrics = {};
      Map<String, dynamic> result;

      if (isHeart) {
        metrics['systolic_bp'] = double.tryParse(_bpSystolicController.text) ?? 120;
        metrics['diastolic_bp'] = double.tryParse(_bpDiastolicController.text) ?? 80;
        metrics['total_cholesterol'] = double.tryParse(_cholesterolController.text) ?? 0;
        metrics['ldl'] = double.tryParse(_ldlController.text) ?? 0;
        metrics['hdl'] = double.tryParse(_hdlController.text) ?? 0;
        result = HealthAnalyzerService.analyzeHeartHealth(metrics);
      } else {
        metrics['fasting_sugar'] = double.tryParse(_fastingSugarController.text) ?? 0;
        metrics['post_meal_sugar'] = double.tryParse(_postMealSugarController.text) ?? 0;
        metrics['hba1c'] = double.tryParse(_hba1cController.text) ?? 0;
        result = HealthAnalyzerService.analyzeDiabetes(metrics);
      }
      
      // 1. Prepare Backend Payload
      final backendData = {
        'userId': 'user_123', // Placeholder, ideally from auth
        'date': DateTime.now().toIso8601String(),
        'metrics': metrics,
        'riskLevel': result['risk'],
        'healthScore': result['score'],
        'notes': 'App Check-in'
      };

      // 2. Send to Backend (Fire and Forget or Await based on preference, here we await for safety)
      if (isHeart) {
        await ApiService.saveHeartData(backendData);
      } else {
        await ApiService.saveDiabetesData(backendData);
      }

      // 3. Save to Hive (Local Backup)
      final report = MedicalReportModel(
        id: DateTime.now().toIso8601String(),
        date: DateTime.now(),
        conditionType: isHeart ? 'Heart' : 'Diabetes',
        metrics: metrics,
        riskLevel: result['risk'],
        notes: "Advanced Analysis",
        healthScore: result['score'],
        detailedAnalysis: Map<String, String>.fromIterable(
          result['analysis'],
          key: (e) => DateTime.now().millisecondsSinceEpoch.toString() + e.hashCode.toString(), 
          value: (e) => e as String
        ),
      );

      try {
        final box = await HiveService().openBox<MedicalReportModel>('medical_reports');
        await box.add(report);
      } catch (e) {
        debugPrint("Error saving report: $e");
      }
      
      if (mounted) {
         setState(() => _isAnalyzing = false);
         Navigator.push(
           context,
           MaterialPageRoute(builder: (_) => RecommendationScreen(
             condition: widget.conditionType,
             riskLevel: result['risk'],
             recommendations: result['recommendations'],
             workoutAdvice: HealthAnalyzerService.getWorkoutAdvice(widget.conditionType, result['risk']),
             mealAdvice: HealthAnalyzerService.getMealAdvice(widget.conditionType, result['risk']),
             healthScore: result['score'], // PASS NEW SCORE
           )),
         );
      }
  }
}
