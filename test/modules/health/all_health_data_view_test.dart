import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:health/health.dart';
import 'package:lunelle/core/errors/app_exception.dart';
import 'package:lunelle/modules/health/data/services/health_data_service.dart';
import 'package:lunelle/modules/health/presentation/view/all_health_data_view.dart';
import 'package:lunelle/modules/health/providers/health_providers.dart';

import '../../support/fake_health_data_service.dart';

void main() {
  Future<void> pumpHealthView(
    WidgetTester tester, {
    required FakeHealthDataService service,
  }) {
    return tester.pumpWidget(
      ProviderScope(
        overrides: [healthDataServiceProvider.overrideWith((ref) => service)],
        child: const MaterialApp(home: AllHealthDataView()),
      ),
    );
  }

  testWidgets('shows the initial empty prompt before fetching data', (
    tester,
  ) async {
    await pumpHealthView(tester, service: FakeHealthDataService());

    expect(find.text('All Health Data'), findsOneWidget);
    expect(find.text('Fetch Health Data'), findsOneWidget);
    expect(find.text('Ready to fetch'), findsOneWidget);
  });

  testWidgets(
    'shows a loading indicator and then renders fetched health data',
    (tester) async {
      final now = DateTime(2026, 4, 11, 10, 30);
      final service = FakeHealthDataService(
        delay: const Duration(milliseconds: 200),
        healthData: [
          buildNumericPoint(
            uuid: 'steps',
            type: HealthDataType.STEPS,
            unit: HealthDataUnit.COUNT,
            value: 5234,
            dateFrom: now.subtract(const Duration(minutes: 5)),
            dateTo: now,
          ),
          buildWorkoutPoint(
            uuid: 'workout',
            dateFrom: now.subtract(const Duration(hours: 1)),
            dateTo: now.subtract(const Duration(minutes: 15)),
            totalDistance: 3200,
            totalEnergyBurned: 420,
            totalSteps: 4100,
          ),
        ],
      );

      await pumpHealthView(tester, service: service);

      await tester.tap(find.text('Fetch Health Data'));
      await tester.pump();

      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      await tester.pumpAndSettle();

      expect(find.byType(CircularProgressIndicator), findsNothing);
      expect(find.text('STEPS'), findsOneWidget);
      expect(find.textContaining('5234 count'), findsOneWidget);
      expect(find.text('WORKOUT'), findsOneWidget);
      expect(find.textContaining('RUNNING'), findsOneWidget);
    },
  );

  testWidgets('shows an error state when fetching fails', (tester) async {
    final service = FakeHealthDataService(
      fetchError: AppException(
        'Health Connect is not available on this device.',
      ),
    );

    await pumpHealthView(tester, service: service);

    await tester.tap(find.text('Fetch Health Data'));
    await tester.pumpAndSettle();

    expect(find.text('Could not load health data'), findsOneWidget);
    expect(
      find.text('Health Connect is not available on this device.'),
      findsOneWidget,
    );
  });

  testWidgets('confirms before opening Play Store for missing Health Connect', (
    tester,
  ) async {
    final service = FakeHealthDataService(
      fetchError: HealthConnectUnavailableException(
        'Health Connect is not available on this device.',
      ),
    );

    await pumpHealthView(tester, service: service);

    await tester.tap(find.text('Fetch Health Data'));
    await tester.pumpAndSettle();

    expect(find.text('Install Health Connect'), findsOneWidget);

    await tester.tap(find.text('Install Health Connect'));
    await tester.pumpAndSettle();

    expect(find.text('Install Health Connect?'), findsOneWidget);
    expect(service.installHealthConnectCallCount, 0);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(service.installHealthConnectCallCount, 0);

    await tester.tap(find.text('Install Health Connect'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Open Play Store'));
    await tester.pumpAndSettle();

    expect(service.installHealthConnectCallCount, 1);
  });

  testWidgets('shows manual entry when no data is available', (tester) async {
    await pumpHealthView(tester, service: FakeHealthDataService());

    expect(find.text('Enter Manually'), findsNothing);

    await tester.tap(find.text('Fetch Health Data'));
    await tester.pumpAndSettle();

    expect(find.text('No data available'), findsOneWidget);
    expect(find.text('Enter Manually'), findsOneWidget);

    await tester.tap(find.text('Enter Manually'));
    await tester.pumpAndSettle();

    expect(find.text('Type'), findsOneWidget);
    expect(find.text('Value'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), '1200');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('STEPS'), findsOneWidget);
    expect(find.textContaining('1200 count'), findsOneWidget);
    expect(find.text('Manual health data added.'), findsOneWidget);
  });
}
