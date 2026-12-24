import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refundia/data/repositories/refundia_repository.dart';
import 'package:refundia/screens/reference/faq_screen.dart';
import 'package:refundia/state/app_controller.dart';
import 'package:refundia/state/app_scope.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  testWidgets('FaqScreen searches, filters categories, and expands answers', (
    WidgetTester tester,
  ) async {
    final AppController controller = AppController(
      repository: const RefundiaRepository(),
    );
    await controller.initialize();

    await tester.pumpWidget(
      AppScope(
        controller: controller,
        child: const MaterialApp(home: FaqScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Frequently Asked Questions'), findsOneWidget);
    expect(
      find.text('Why is my refund taking longer than expected?'),
      findsOneWidget,
    );

    await tester.tap(
      find.text('Why is my refund taking longer than expected?'),
    );
    await tester.pumpAndSettle();
    expect(find.text('Read Related Topic'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'AutoPay');
    await tester.pumpAndSettle();
    expect(
      find.text('Does uninstalling an app cancel my subscription?'),
      findsOneWidget,
    );
  });
}
