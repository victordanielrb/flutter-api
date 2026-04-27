import 'package:flutter_test/flutter_test.dart';
import 'package:api_poc/main.dart';

void main() {
  testWidgets('App renders Carros title', (WidgetTester tester) async {
    await tester.pumpWidget(const CarrosApp());
    expect(find.text('Carros'), findsOneWidget);
  });
}