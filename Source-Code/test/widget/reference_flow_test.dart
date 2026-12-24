import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refundia/data/repositories/refundia_repository.dart';
import 'package:refundia/screens/reference/reference_hub_screen.dart';
import 'package:refundia/state/app_controller.dart';
import 'package:refundia/state/app_scope.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  testWidgets('ReferenceHubScreen renders expandable sections & filters offline', (
    WidgetTester tester,
  ) async {
    final AppController controller = AppController(
      repository: const RefundiaRepository(),
    );
    await controller.initialize();

    await tester.pumpWidget(
      AppScope(
        controller: controller,
        child: const MaterialApp(home: ReferenceHubScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Reference Centre'), findsOneWidget);
    expect(find.text('Important Refund Terminology'), findsOneWidget);
    expect(find.text('Evidence Preservation Checklist'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'UTR');
    await tester.pumpAndSettle();

    expect(find.text('Important Refund Terminology'), findsOneWidget);
  });
}
