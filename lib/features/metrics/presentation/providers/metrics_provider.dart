import 'package:fitlife_pro/features/metrics/data/models/metrics_model.dart';
import 'package:fitlife_pro/features/metrics/data/repositories/metrics_repository.dart';
import 'package:fitlife_pro/core/services/hive_service.dart';
import 'package:fitlife_pro/core/services/api_service.dart';
import 'package:fitlife_pro/core/providers/condition_provider.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

// Repository Provider
final metricsRepositoryProvider = Provider<MetricsRepository>((ref) {
  final hiveService = HiveService();
  final apiService = ApiService();
  return MetricsRepository(hiveService, apiService);
});

// Metrics List Notifier
class MetricsListNotifier extends Notifier<List<MetricsModel>> {
  late MetricsRepository _repository;

  @override
  List<MetricsModel> build() {
    _repository = ref.read(metricsRepositoryProvider);
    final condition = ref.watch(conditionProvider);
    _loadMetrics(condition);
    return [];
  }

  Future<void> _loadMetrics(String condition) async {
    await _repository.init();
    final metrics = await _repository.getMetrics(condition);
    state = metrics;
  }

  Future<void> addMetric(MetricsModel metric) async {
    await _repository.addMetric(metric);
    // Reload to sort
    final currentCondition = ref.read(conditionProvider);
    final metrics = await _repository.getMetrics(currentCondition);
    state = metrics;
  }

  Future<void> deleteMetric(String id) async {
    await _repository.deleteMetric(id);
    state = state.where((m) => m.id != id).toList();
  }
}

final metricsListProvider = NotifierProvider<MetricsListNotifier, List<MetricsModel>>(MetricsListNotifier.new);
