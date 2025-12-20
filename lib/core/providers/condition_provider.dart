import 'package:flutter_riverpod/flutter_riverpod.dart';

class ConditionNotifier extends Notifier<String> {
  @override
  String build() => 'General';

  void setCondition(String condition) {
    state = condition;
  }
}

final conditionProvider = NotifierProvider<ConditionNotifier, String>(ConditionNotifier.new);
