import 'package:fitlife_pro/features/metrics/data/models/metrics_model.dart';
import 'package:fitlife_pro/core/services/hive_service.dart';
import 'package:fitlife_pro/core/services/api_service.dart';

import 'package:hive/hive.dart';

class MetricsRepository {
  final HiveService _hiveService;
  final ApiService _apiService;
  static const String boxName = 'metrics_v2';

  MetricsRepository(this._hiveService, this._apiService);

  Future<void> init() async {
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(MetricsModelAdapter());
    }
    await _hiveService.openBox<MetricsModel>(boxName);
  }

  Future<List<MetricsModel>> getMetrics([String condition = 'General']) async {
    try {
      final data = await _apiService.get('metrics?condition=$condition');
      final metrics = data.map((e) => MetricsModel.fromMap(e)).toList();
      
      for (var m in metrics) {
        await _hiveService.put<MetricsModel>(boxName, m.id, m);
      }
      
      metrics.sort((a, b) => b.date.compareTo(a.date));
      return metrics;
    } catch (e) {
      print("API Error (Metrics): $e");
      List<MetricsModel> metrics = await _hiveService.getAll<MetricsModel>(boxName);
      metrics = metrics.where((e) => e.condition == condition).toList();
      metrics.sort((a, b) => b.date.compareTo(a.date));
      return metrics;
    }
  }

  Future<void> addMetric(MetricsModel metric) async {
    await _hiveService.put<MetricsModel>(boxName, metric.id, metric);
    try {
      await _apiService.post('metrics', metric.toMap());
    } catch (e) {
      print("Failed to sync add metric: $e");
    }
  }

  Future<void> deleteMetric(String id) async {
    await _hiveService.delete<MetricsModel>(boxName, id);
    try {
      await _apiService.delete('metrics/$id');
    } catch (e) {
       print("Failed to sync delete metric: $e");
    }
  }
}
