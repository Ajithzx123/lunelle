import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:health/health.dart';
import 'package:lunelle/core/errors/app_exception.dart';
import 'package:lunelle/modules/health/data/services/health_data_service.dart';
import 'package:lunelle/modules/health/providers/health_providers.dart';

import '../../support/fake_health_data_service.dart';

void main() {
  group('AllHealthDataViewModel', () {
    test(
      'stores a permission denied message when access is rejected',
      () async {
        final service = FakeHealthDataService(permissionGranted: false);
        final container = ProviderContainer(
          overrides: [healthDataServiceProvider.overrideWith((ref) => service)],
        );
        addTearDown(container.dispose);

        await container
            .read(allHealthDataProvider.notifier)
            .fetchAllHealthData();

        final state = container.read(allHealthDataProvider);
        expect(state.isLoading, isFalse);
        expect(state.healthDataList, isEmpty);
        expect(
          state.error,
          'Health permissions were denied. Grant access and try again.',
        );
      },
    );

    test('keeps an empty state when the service returns no data', () async {
      final service = FakeHealthDataService();
      final container = ProviderContainer(
        overrides: [healthDataServiceProvider.overrideWith((ref) => service)],
      );
      addTearDown(container.dispose);

      await container.read(allHealthDataProvider.notifier).fetchAllHealthData();

      final state = container.read(allHealthDataProvider);
      expect(state.isLoading, isFalse);
      expect(state.healthDataList, isEmpty);
      expect(state.error, isNull);
    });

    test(
      'removes duplicates and sorts health data by latest timestamp',
      () async {
        final now = DateTime(2026, 4, 11, 12);
        final newest = buildNumericPoint(
          uuid: 'newest',
          type: HealthDataType.STEPS,
          unit: HealthDataUnit.COUNT,
          value: 5234,
          dateFrom: now.subtract(const Duration(minutes: 15)),
          dateTo: now.subtract(const Duration(minutes: 10)),
        );
        final duplicateNewest = buildNumericPoint(
          uuid: 'newest',
          type: HealthDataType.STEPS,
          unit: HealthDataUnit.COUNT,
          value: 5234,
          dateFrom: now.subtract(const Duration(minutes: 15)),
          dateTo: now.subtract(const Duration(minutes: 10)),
        );
        final older = buildNumericPoint(
          uuid: 'older',
          type: HealthDataType.HEART_RATE,
          unit: HealthDataUnit.BEATS_PER_MINUTE,
          value: 78,
          dateFrom: now.subtract(const Duration(hours: 2)),
          dateTo: now.subtract(const Duration(hours: 2, minutes: 1)),
        );

        final service = FakeHealthDataService(
          healthData: [older, duplicateNewest, newest],
        );
        final container = ProviderContainer(
          overrides: [healthDataServiceProvider.overrideWith((ref) => service)],
        );
        addTearDown(container.dispose);

        await container
            .read(allHealthDataProvider.notifier)
            .fetchAllHealthData();

        final state = container.read(allHealthDataProvider);
        expect(service.removeDuplicatesCallCount, 1);
        expect(state.healthDataList, hasLength(2));
        expect(state.healthDataList.first.uuid, 'newest');
        expect(state.healthDataList.last.uuid, 'older');
      },
    );

    test('surfaces service exceptions as user-facing errors', () async {
      final service = FakeHealthDataService(
        fetchError: AppException(
          'Health Connect is not available on this device.',
        ),
      );
      final container = ProviderContainer(
        overrides: [healthDataServiceProvider.overrideWith((ref) => service)],
      );
      addTearDown(container.dispose);

      await container.read(allHealthDataProvider.notifier).fetchAllHealthData();

      expect(
        container.read(allHealthDataProvider).error,
        'Health Connect is not available on this device.',
      );
    });

    test(
      'marks Health Connect install as available for missing app errors',
      () async {
        final service = FakeHealthDataService(
          fetchError: HealthConnectUnavailableException(
            'Health Connect is not available on this device.',
          ),
        );
        final container = ProviderContainer(
          overrides: [healthDataServiceProvider.overrideWith((ref) => service)],
        );
        addTearDown(container.dispose);

        await container
            .read(allHealthDataProvider.notifier)
            .fetchAllHealthData();

        final state = container.read(allHealthDataProvider);
        expect(state.error, 'Health Connect is not available on this device.');
        expect(state.canInstallHealthConnect, isTrue);
      },
    );

    test('delegates Health Connect install to the service', () async {
      final service = FakeHealthDataService();
      final container = ProviderContainer(
        overrides: [healthDataServiceProvider.overrideWith((ref) => service)],
      );
      addTearDown(container.dispose);

      await container
          .read(allHealthDataProvider.notifier)
          .installHealthConnect();

      expect(service.installHealthConnectCallCount, 1);
    });

    test('adds manual health data to the current list', () {
      final service = FakeHealthDataService();
      final container = ProviderContainer(
        overrides: [healthDataServiceProvider.overrideWith((ref) => service)],
      );
      addTearDown(container.dispose);

      container
          .read(allHealthDataProvider.notifier)
          .addManualHealthData(
            type: HealthDataType.STEPS,
            unit: HealthDataUnit.COUNT,
            value: 1200,
            recordedAt: DateTime(2026, 4, 11, 10),
          );

      final state = container.read(allHealthDataProvider);
      expect(state.error, isNull);
      expect(state.healthDataList, hasLength(1));
      expect(state.healthDataList.single.type, HealthDataType.STEPS);
      expect(state.healthDataList.single.unit, HealthDataUnit.COUNT);
      expect(
        (state.healthDataList.single.value as NumericHealthValue).numericValue,
        1200,
      );
    });

    test('maps locked-device platform errors to a clearer message', () async {
      final service = FakeHealthDataService(
        fetchError: PlatformException(
          code: 'FlutterHealth',
          message:
              'Results are null, Optional(Error Domain=com.apple.healthkit Code=6 "Protected health data is inaccessible")',
        ),
      );
      final container = ProviderContainer(
        overrides: [healthDataServiceProvider.overrideWith((ref) => service)],
      );
      addTearDown(container.dispose);

      await container.read(allHealthDataProvider.notifier).fetchAllHealthData();

      expect(
        container.read(allHealthDataProvider).error,
        'Protected health data is currently inaccessible. Unlock the device and try again.',
      );
    });
  });
}
