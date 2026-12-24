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

  testWidgets('Small Android screen (320x568) with 1.3x text scale has no overflow', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    final AppController controller = AppController(
      repository: const RefundiaRepository(),
    );
    await controller.initialize();
    await controller.completeOnboarding();
    await controller.setTextScale(1.3);

    await tester.pumpWidget(RefundiaApp(controller: controller));
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(NavigationBar), findsOneWidget);
  });

  testWidgets('Standard Android (412x915) Dark Mode renders cleanly', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    final AppController controller = AppController(
      repository: const RefundiaRepository(),
    );
    await controller.initialize();
    await controller.completeOnboarding();
    await controller.setThemeMode(ThemeMode.dark);

    await tester.pumpWidget(RefundiaApp(controller: controller));
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byTooltip('Search'), findsOneWidget);
    expect(find.text('Welcome to Refundia'), findsOneWidget);
  });

  testWidgets('Tablet / Web (1024x768) uses NavigationRail with no overflow', (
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

    expect(tester.takeException(), isNull);
    expect(find.byType(NavigationRail), findsOneWidget);
  });
}
