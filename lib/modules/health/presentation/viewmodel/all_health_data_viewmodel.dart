import 'package:flutter/services.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:health/health.dart';

import '../../../../core/errors/app_exception.dart';
import '../../data/services/health_data_service.dart';
import 'all_health_data_state.dart';

class AllHealthDataViewModel extends StateNotifier<AllHealthDataState> {
  AllHealthDataViewModel(this._healthDataService)
    : super(const AllHealthDataState());

  final HealthDataService _healthDataService;

  Future<bool> requestPermissions() async {
    try {
      final isAuthorized = await _healthDataService.requestPermissions();

      if (!isAuthorized) {
        state = state.copyWith(
          isLoading: false,
          healthDataList: const [],
          error: 'Health permissions were denied. Grant access and try again.',
          canInstallHealthConnect: false,
        );
      }

      return isAuthorized;
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        healthDataList: const [],
        error: _mapError(error),
        canInstallHealthConnect: _canInstallHealthConnect(error),
      );
      return false;
    }
  }

  Future<void> installHealthConnect() {
    return _healthDataService.installHealthConnect();
  }

  void addManualHealthData({
    required HealthDataType type,
    required HealthDataUnit unit,
    required num value,
    DateTime? recordedAt,
  }) {
    final timestamp = recordedAt ?? DateTime.now();
    final point = HealthDataPoint(
      uuid: 'manual-${timestamp.microsecondsSinceEpoch}',
      value: NumericHealthValue(numericValue: value),
      type: type,
      unit: unit,
      dateFrom: timestamp,
      dateTo: timestamp,
      sourcePlatform: HealthPlatformType.googleHealthConnect,
      sourceDeviceId: 'manual-entry',
      sourceId: 'manual-entry',
      sourceName: 'Manual Entry',
    );
    final updatedHealthData = [...state.healthDataList, point]
      ..sort(_compareHealthDataPoints);

    state = state.copyWith(
      isLoading: false,
      healthDataList: updatedHealthData,
      error: null,
      canInstallHealthConnect: false,
    );
  }

  void addMultipleManualHealthData(
    List<ManualHealthEntryData> entries, {
    DateTime? recordedAt,
  }) {
    final timestamp = recordedAt ?? DateTime.now();
    final newPoints = entries.map((entry) {
      return HealthDataPoint(
        uuid: 'manual-${timestamp.microsecondsSinceEpoch}-${entry.type.name}',
        value: NumericHealthValue(numericValue: entry.value),
        type: entry.type,
        unit: entry.unit,
        dateFrom: timestamp,
        dateTo: timestamp,
        sourcePlatform: HealthPlatformType.googleHealthConnect,
        sourceDeviceId: 'manual-entry',
        sourceId: 'manual-entry',
        sourceName: 'Manual Entry',
      );
    }).toList();

    final updatedHealthData = [...state.healthDataList, ...newPoints]
      ..sort(_compareHealthDataPoints);

    state = state.copyWith(
      isLoading: false,
      healthDataList: updatedHealthData,
      error: null,
      canInstallHealthConnect: false,
    );
  }

  Future<void> fetchAllHealthData() async {
    state = state.copyWith(
      isLoading: true,
      healthDataList: const [],
      error: null,
      canInstallHealthConnect: false,
    );

    final isAuthorized = await requestPermissions();
    if (!isAuthorized) {
      return;
    }

    final endTime = DateTime.now();
    final startTime = endTime.subtract(const Duration(hours: 24));

    try {
      final healthData = await _healthDataService.fetchAllHealthData(
        startTime: startTime,
        endTime: endTime,
      );

      final deduplicated = _healthDataService.removeDuplicates(healthData)
        ..sort(_compareHealthDataPoints);

      state = state.copyWith(
        isLoading: false,
        healthDataList: deduplicated,
        error: null,
        canInstallHealthConnect: false,
      );
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        healthDataList: const [],
        error: _mapError(error),
        canInstallHealthConnect: _canInstallHealthConnect(error),
      );
    }
  }

  int _compareHealthDataPoints(HealthDataPoint first, HealthDataPoint second) {
    return _latestDate(second).compareTo(_latestDate(first));
  }

  DateTime _latestDate(HealthDataPoint point) {
    return point.dateTo.isAfter(point.dateFrom) ? point.dateTo : point.dateFrom;
  }

  String _mapError(Object error) {
    if (error is AppException) {
      return error.message;
    }

    if (error is HealthException) {
      return error.cause;
    }

    if (error is PlatformException) {
      final message = error.message ?? error.toString();

      if (message.contains('Protected health data is inaccessible')) {
        return 'Protected health data is currently inaccessible. Unlock the device and try again.';
      }

      return message;
    }

    return 'Unable to fetch health data right now. Please try again.';
  }

  bool _canInstallHealthConnect(Object error) {
    return error is HealthConnectUnavailableException;
  }
}

class ManualHealthEntryData {
  const ManualHealthEntryData({
    required this.type,
    required this.unit,
    required this.value,
  });

  final HealthDataType type;
  final HealthDataUnit unit;
  final num value;
}
