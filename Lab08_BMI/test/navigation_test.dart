import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab08_bmi/app.dart';

void main() {
  testWidgets('Calculate opens results and back preserves inputs', (
    tester,
  ) async {
    await tester.pumpWidget(const BmiApp());
    await tester.tap(find.byTooltip('Tăng CÂN NẶNG (kg)'));
    await tester.pump();
    expect(find.text('61'), findsOneWidget);
    await tester.ensureVisible(find.text('CALCULATE'));
    await tester.tap(find.text('CALCULATE'));
    await tester.pumpAndSettle();
    expect(find.text('Normal'), findsOneWidget);
    expect(find.text('21.1'), findsOneWidget);
    await tester.ensureVisible(find.text('RE-CALCULATE'));
    await tester.tap(find.text('RE-CALCULATE'));
    await tester.pumpAndSettle();
    expect(find.text('61'), findsOneWidget);
    expect(find.byType(Slider), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
