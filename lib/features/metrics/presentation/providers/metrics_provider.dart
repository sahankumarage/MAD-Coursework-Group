import 'package:fitlife_pro/features/metrics/data/models/metrics_model.dart';
import 'package:fitlife_pro/features/metrics/data/repositories/metrics_repository.dart';
import 'package:fitlife_pro/core/services/hive_service.dart';
import 'package:fitlife_pro/core/services/firestore_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Repository Provider
final metricsRepositoryProvider = Provider<MetricsRepository>((ref) {
  final hiveService = HiveService();
  final firestoreService = FirestoreService();
  return MetricsRepository(hiveService, firestoreService);
});

// Metrics List Notifier
class MetricsListNotifier extends Notifier<List<MetricsModel>> {
  late final MetricsRepository _repository;

  @override
  List<MetricsModel> build() {
    _repository = ref.read(metricsRepositoryProvider);
    _loadMetrics();
    return [];
  }

  Future<void> _loadMetrics() async {
    await _repository.init();
    final metrics = await _repository.getMetrics();
    state = metrics;
  }

  Future<void> addMetric(MetricsModel metric) async {
    await _repository.addMetric(metric);
    // Reload to sort
    final metrics = await _repository.getMetrics();
    state = metrics;
  }

  Future<void> deleteMetric(String id) async {
    await _repository.deleteMetric(id);
    state = state.where((m) => m.id != id).toList();
  }
}

final metricsListProvider = NotifierProvider<MetricsListNotifier, List<MetricsModel>>(MetricsListNotifier.new);
