import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refundia/app.dart';
import 'package:refundia/data/repositories/refundia_repository.dart';
import 'package:refundia/state/app_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  testWidgets('Mobile layout shows 5-tab NavigationBar and switches tabs', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    final AppController controller = AppController(
      repository: const RefundiaRepository(),
    );
    await controller.initialize();
    await controller.completeOnboarding();

    await tester.pumpWidget(RefundiaApp(controller: controller));
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Learn'), findsOneWidget);
    expect(find.text('Quiz'), findsOneWidget);
    expect(find.text('Reference'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);

    await tester.tap(find.text('Settings').last);
    await tester.pumpAndSettle();
    expect(controller.selectedTabIndex, 4);

    await tester.tap(find.text('Quiz').last);
    await tester.pumpAndSettle();
    expect(controller.selectedTabIndex, 2);
  });

  testWidgets('Tablet/Web layout shows NavigationRail for 5 destinations', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1024, 768);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    final AppController controller = AppController(
      repository: const RefundiaRepository(),
    );
    await controller.initialize();
    await controller.completeOnboarding();

    await tester.pumpWidget(RefundiaApp(controller: controller));
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pumpAndSettle();

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);

    await tester.tap(find.text('Settings').last);
    await tester.pumpAndSettle();
    expect(controller.selectedTabIndex, 4);
  });
}
