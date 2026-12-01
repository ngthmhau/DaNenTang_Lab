import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab06_quizzler/main.dart';

void main() {
  testWidgets('Records answers, finishes the quiz, and clears the next round', (
    tester,
  ) async {
    await tester.pumpWidget(const QuizzlerApp());
    // First answer is deliberately wrong; the remaining six are correct.
    const answers = ['SAI', 'SAI', 'ĐÚNG', 'ĐÚNG', 'SAI', 'ĐÚNG', 'ĐÚNG'];
    for (final answer in answers) {
      await tester.tap(find.widgetWithText(FilledButton, answer));
      await tester.pumpAndSettle();
    }
    expect(find.text('Hoàn thành!'), findsOneWidget);
    expect(find.text('Bạn trả lời đúng 6/7 câu.'), findsOneWidget);
    expect(find.byIcon(Icons.cancel), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsNWidgets(6));
    await tester.tap(find.text('BẮT ĐẦU LẠI'));
    await tester.pumpAndSettle();
    expect(find.text('CÂU 1 / 7'), findsOneWidget);
    expect(find.text('Đúng: 0'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsNothing);
    expect(find.byIcon(Icons.cancel), findsNothing);
  });
}
