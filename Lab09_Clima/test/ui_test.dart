import 'package:flutter_test/flutter_test.dart';
import 'package:lab09_clima/app.dart';

void main() {
  testWidgets('Missing key shows message without requesting weather', (
    tester,
  ) async {
    await tester.pumpWidget(const ClimaApp());
    await tester.tap(find.text('TÌM THỜI TIẾT'));
    await tester.pumpAndSettle();
    expect(
      find.text('Nhập API key và tên thành phố trước khi tìm.'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });
}
