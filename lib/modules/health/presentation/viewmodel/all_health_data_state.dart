import 'package:health/health.dart';

const Object _errorSentinel = Object();

class AllHealthDataState {
  const AllHealthDataState({
    this.isLoading = false,
    this.healthDataList = const [],
    this.error,
    this.canInstallHealthConnect = false,
  });

  final bool isLoading;
  final List<HealthDataPoint> healthDataList;
  final String? error;
  final bool canInstallHealthConnect;

  AllHealthDataState copyWith({
    bool? isLoading,
    List<HealthDataPoint>? healthDataList,
    Object? error = _errorSentinel,
    bool? canInstallHealthConnect,
  }) {
    return AllHealthDataState(
      isLoading: isLoading ?? this.isLoading,
      healthDataList: healthDataList ?? this.healthDataList,
      error: identical(error, _errorSentinel) ? this.error : error as String?,
      canInstallHealthConnect:
          canInstallHealthConnect ?? this.canInstallHealthConnect,
    );
  }
}
