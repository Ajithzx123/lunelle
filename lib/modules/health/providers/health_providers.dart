import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../data/services/health_data_service.dart';
import '../presentation/viewmodel/all_health_data_state.dart';
import '../presentation/viewmodel/all_health_data_viewmodel.dart';

final healthDataServiceProvider = Provider<HealthDataService>((ref) {
  return HealthPluginDataService();
});

final allHealthDataProvider =
    StateNotifierProvider<AllHealthDataViewModel, AllHealthDataState>((ref) {
      return AllHealthDataViewModel(ref.watch(healthDataServiceProvider));
    });
