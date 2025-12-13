import 'package:fitlife_pro/features/metrics/data/models/metrics_model.dart';
import 'package:fitlife_pro/core/services/hive_service.dart';
import 'package:fitlife_pro/core/services/firestore_service.dart';
import 'package:hive/hive.dart';

class MetricsRepository {
  final HiveService _hiveService;
  final FirestoreService _firestoreService;
  static const String boxName = 'metrics';

  MetricsRepository(this._hiveService, this._firestoreService);

  Future<void> init() async {
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(MetricsModelAdapter());
    }
    await _hiveService.openBox<MetricsModel>(boxName);
  }

  Future<List<MetricsModel>> getMetrics() async {
    List<MetricsModel> metrics = await _hiveService.getAll<MetricsModel>(boxName);
    metrics.sort((a, b) => b.date.compareTo(a.date)); // Newest first
    return metrics;
  }

  Future<void> addMetric(MetricsModel metric) async {
    await _hiveService.put<MetricsModel>(boxName, metric.id, metric);
  }

  Future<void> deleteMetric(String id) async {
    await _hiveService.delete<MetricsModel>(boxName, id);
  }
}
