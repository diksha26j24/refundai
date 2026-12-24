import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refundia/data/repositories/refundia_repository.dart';
import 'package:refundia/screens/topics/topics_list_screen.dart';
import 'package:refundia/state/app_controller.dart';
import 'package:refundia/state/app_scope.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  testWidgets('TopicsListScreen shows all 10 India-focused categories & search', (
    WidgetTester tester,
  ) async {
    final AppController controller = AppController(
      repository: const RefundiaRepository(),
    );
    await controller.initialize();

    await tester.pumpWidget(
      AppScope(
        controller: controller,
        child: const MaterialApp(home: TopicsListScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Learning Categories (10)'), findsOneWidget);
    expect(find.text('Refund Basics'), findsWidgets);

    await tester.enterText(find.byType(TextField), 'UPI');
    await tester.pumpAndSettle();

    expect(find.text('UPI Refund Awareness'), findsWidgets);
  });
}
