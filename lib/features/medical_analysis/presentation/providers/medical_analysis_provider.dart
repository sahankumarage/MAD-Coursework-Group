import 'package:fitlife_pro/core/services/hive_service.dart';
import 'package:fitlife_pro/features/medical_analysis/data/models/medical_report_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Migrated to Notifier (Riverpod 2.0+)
final medicalAnalysisProvider = NotifierProvider<MedicalAnalysisNotifier, MedicalAnalysisState>(MedicalAnalysisNotifier.new);

class MedicalAnalysisState {
  final MedicalReportModel? latestReport;
  final List<MedicalReportModel> history;

  MedicalAnalysisState({this.latestReport, this.history = const []});
}

class MedicalAnalysisNotifier extends Notifier<MedicalAnalysisState> {
  @override
  MedicalAnalysisState build() {
    // Initial load
    _loadData();
    return MedicalAnalysisState();
  }

  Future<void> _loadData() async {
    try {
      final box = await HiveService().openBox<MedicalReportModel>('medical_reports');
      final allReports = box.values.toList();
      
      // Sort by date descending
      allReports.sort((a, b) => b.date.compareTo(a.date));

      if (allReports.isNotEmpty) {
        state = MedicalAnalysisState(
          latestReport: allReports.first,
          history: allReports,
        );
      }
    } catch (e) {
      // Handle error or empty state
    }
  }

  Future<void> refresh() async {
    await _loadData();
  }
}
