import 'dart:collection';

import 'package:health/health.dart';
import 'package:lunelle/modules/health/data/services/health_data_service.dart';

class FakeHealthDataService implements HealthDataService {
  FakeHealthDataService({
    this.permissionGranted = true,
    this.permissionError,
    this.fetchError,
    List<HealthDataPoint>? healthData,
    this.delay = Duration.zero,
  }) : healthData = healthData ?? const [];

  bool permissionGranted;
  Object? permissionError;
  Object? fetchError;
  List<HealthDataPoint> healthData;
  Duration delay;
  int removeDuplicatesCallCount = 0;
  int installHealthConnectCallCount = 0;

  @override
  Future<bool> requestPermissions() async {
    await _maybeDelay();

    if (permissionError != null) {
      throw permissionError!;
    }

    return permissionGranted;
  }

  @override
  Future<List<HealthDataPoint>> fetchAllHealthData({
    required DateTime startTime,
    required DateTime endTime,
  }) async {
    await _maybeDelay();

    if (fetchError != null) {
      throw fetchError!;
    }

    return List<HealthDataPoint>.from(healthData);
  }

  @override
  Future<void> installHealthConnect() async {
    installHealthConnectCallCount += 1;
  }

  @override
  List<HealthDataPoint> removeDuplicates(List<HealthDataPoint> points) {
    removeDuplicatesCallCount += 1;
    return LinkedHashSet<HealthDataPoint>.of(points).toList();
  }

  Future<void> _maybeDelay() async {
    if (delay == Duration.zero) {
      return;
    }

    await Future<void>.delayed(delay);
  }
}

HealthDataPoint buildNumericPoint({
  required String uuid,
  required HealthDataType type,
  required HealthDataUnit unit,
  required num value,
  required DateTime dateFrom,
  required DateTime dateTo,
  HealthPlatformType sourcePlatform = HealthPlatformType.googleHealthConnect,
}) {
  return HealthDataPoint(
    uuid: uuid,
    value: NumericHealthValue(numericValue: value),
    type: type,
    unit: unit,
    dateFrom: dateFrom,
    dateTo: dateTo,
    sourcePlatform: sourcePlatform,
    sourceDeviceId: 'device-1',
    sourceId: 'source-1',
    sourceName: 'Test Source',
  );
}

HealthDataPoint buildWorkoutPoint({
  required String uuid,
  required DateTime dateFrom,
  required DateTime dateTo,
  HealthWorkoutActivityType workoutActivityType =
      HealthWorkoutActivityType.RUNNING,
  int? totalEnergyBurned,
  int? totalDistance,
  int? totalSteps,
  HealthPlatformType sourcePlatform = HealthPlatformType.appleHealth,
}) {
  return HealthDataPoint(
    uuid: uuid,
    value: WorkoutHealthValue(
      workoutActivityType: workoutActivityType,
      totalEnergyBurned: totalEnergyBurned,
      totalEnergyBurnedUnit: HealthDataUnit.KILOCALORIE,
      totalDistance: totalDistance,
      totalDistanceUnit: HealthDataUnit.METER,
      totalSteps: totalSteps,
      totalStepsUnit: HealthDataUnit.COUNT,
    ),
    type: HealthDataType.WORKOUT,
    unit: HealthDataUnit.NO_UNIT,
    dateFrom: dateFrom,
    dateTo: dateTo,
    sourcePlatform: sourcePlatform,
    sourceDeviceId: 'device-2',
    sourceId: 'source-2',
    sourceName: 'Workout Source',
  );
}
