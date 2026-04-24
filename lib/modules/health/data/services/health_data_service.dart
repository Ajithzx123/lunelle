import 'dart:io';

import 'package:health/health.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../core/errors/app_exception.dart';

abstract class HealthDataService {
  Future<bool> requestPermissions();

  Future<void> installHealthConnect();

  Future<List<HealthDataPoint>> fetchAllHealthData({
    required DateTime startTime,
    required DateTime endTime,
  });

  List<HealthDataPoint> removeDuplicates(List<HealthDataPoint> points);
}

class HealthPluginDataService implements HealthDataService {
  HealthPluginDataService({Health? health}) : _health = health ?? Health();

  final Health _health;
  bool _isConfigured = false;

  @override
  Future<bool> requestPermissions() async {
    final supportedTypes = await _supportedTypes();
    await _requestAndroidRuntimePermissions();

    final permissions = List<HealthDataAccess>.filled(
      supportedTypes.length,
      HealthDataAccess.READ,
    );

    final hasPermissions = await _health.hasPermissions(
      supportedTypes,
      permissions: permissions,
    );

    if (hasPermissions == true) {
      return true;
    }

    return _health.requestAuthorization(
      supportedTypes,
      permissions: permissions,
    );
  }

  @override
  Future<void> installHealthConnect() {
    return _health.installHealthConnect();
  }

  @override
  Future<List<HealthDataPoint>> fetchAllHealthData({
    required DateTime startTime,
    required DateTime endTime,
  }) async {
    final supportedTypes = await _supportedTypes();

    try {
      return await _health.getHealthDataFromTypes(
        types: supportedTypes,
        startTime: startTime,
        endTime: endTime,
      );
    } on Exception {
      final recoveredPoints = <HealthDataPoint>[];

      for (final type in supportedTypes) {
        try {
          recoveredPoints.addAll(
            await _health.getHealthDataFromTypes(
              types: [type],
              startTime: startTime,
              endTime: endTime,
            ),
          );
        } on Exception {
          continue;
        }
      }

      if (recoveredPoints.isNotEmpty) {
        return recoveredPoints;
      }

      rethrow;
    }
  }

  @override
  List<HealthDataPoint> removeDuplicates(List<HealthDataPoint> points) {
    return _health.removeDuplicates(points);
  }

  Future<void> _configure() async {
    if (_isConfigured) {
      return;
    }

    await _health.configure();
    _isConfigured = true;
  }

  Future<List<HealthDataType>> _supportedTypes() async {
    await _ensurePlatformReady();

    final candidateTypes = Platform.isAndroid
        ? dataTypeKeysAndroid
        : _supportedIosTypes();

    final supportedTypes = <HealthDataType>[];

    for (final type in candidateTypes) {
      if (!_health.isDataTypeAvailable(type)) {
        continue;
      }

      if (type == HealthDataType.SKIN_TEMPERATURE && Platform.isAndroid) {
        final isSkinTemperatureAvailable = await _health
            .isSkinTemperatureAvailable();

        if (!isSkinTemperatureAvailable) {
          continue;
        }
      }

      supportedTypes.add(type);
    }

    if (supportedTypes.isEmpty) {
      throw AppException(
        'No supported health data types are available on this device.',
      );
    }

    return supportedTypes;
  }

  Future<void> _ensurePlatformReady() async {
    if (!Platform.isAndroid && !Platform.isIOS) {
      throw AppException(
        'Health data is only available on Android and iOS devices.',
      );
    }

    await _configure();

    if (Platform.isAndroid) {
      final isHealthConnectAvailable = await _health.isHealthConnectAvailable();

      if (!isHealthConnectAvailable) {
        throw HealthConnectUnavailableException(
          'Health Connect is not available on this device. Install or update Health Connect and try again.',
        );
      }
    }
  }

  Future<void> _requestAndroidRuntimePermissions() async {
    if (!Platform.isAndroid) {
      return;
    }

    await Permission.activityRecognition.request();
    await Permission.location.request();
  }

  List<HealthDataType> _supportedIosTypes() {
    final supportedTypes = List<HealthDataType>.from(dataTypeKeysIOS);
    final majorVersion = int.tryParse(
      RegExp(r'(\d+)').firstMatch(Platform.operatingSystemVersion)?.group(1) ??
          '',
    );

    if ((majorVersion ?? 0) >= 16) {
      return supportedTypes;
    }

    supportedTypes.removeWhere(
      (type) => const {
        HealthDataType.WATER_TEMPERATURE,
        HealthDataType.UNDERWATER_DEPTH,
        HealthDataType.UV_INDEX,
        HealthDataType.SLEEP_WRIST_TEMPERATURE,
      }.contains(type),
    );

    return supportedTypes;
  }
}

class HealthConnectUnavailableException extends AppException {
  HealthConnectUnavailableException(super.message);
}
