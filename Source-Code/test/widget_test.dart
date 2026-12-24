import 'package:flutter_test/flutter_test.dart';
import 'package:refundia/app.dart';

void main() {
  testWidgets('RefundiaApp renders bottom navigation shell', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const RefundiaApp());

    expect(find.text('Refundia'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Learn'), findsOneWidget);
    expect(find.text('Quiz'), findsOneWidget);
    expect(find.text('Reference'), findsOneWidget);
  });
}
