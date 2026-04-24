import 'package:flutter_test/flutter_test.dart';

import 'package:lunelle/app.dart';

void main() {
  testWidgets('app shows the wellness dashboard and opens the journal screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const LunelleApp());

    expect(find.text('Good morning,'), findsOneWidget);
    expect(find.text('Aisha'), findsOneWidget);
    expect(find.text('Your pregnancy'), findsOneWidget);
    expect(find.text('Your Health Score'), findsOneWidget);
    expect(find.text('Sleep'), findsOneWidget);
    expect(find.text('Activity'), findsOneWidget);
    expect(find.text('Heart Rate'), findsOneWidget);
    expect(find.text('Smart insight'), findsOneWidget);
    expect(find.text("Today's focus"), findsOneWidget);
    expect(find.byTooltip('Journal'), findsOneWidget);

    await tester.tap(find.byTooltip('Journal'));
    await tester.pumpAndSettle();

    expect(find.text('All Health Data'), findsOneWidget);
  });
}
