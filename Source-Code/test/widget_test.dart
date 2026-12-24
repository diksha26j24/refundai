import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refundia/app.dart';
import 'package:refundia/core/routing/app_router.dart';
import 'package:refundia/data/repositories/refundia_repository.dart';
import 'package:refundia/state/app_controller.dart';
import 'package:refundia/state/app_scope.dart';
import 'package:refundia/widgets/app_dialogs.dart';
import 'package:refundia/widgets/refundia_card.dart';
import 'package:refundia/widgets/refundia_logo.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  testWidgets('RefundiaApp renders M1 Home dashboard and switches tabs', (
    WidgetTester tester,
  ) async {
    final AppController controller = AppController(
      repository: const RefundiaRepository(),
    );
    await controller.initialize();
    await controller.completeOnboarding();

    await tester.pumpWidget(RefundiaApp(controller: controller));
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pumpAndSettle();

    expect(find.text('Refundia'), findsOneWidget);
    expect(find.text('Welcome to Refundia'), findsOneWidget);
    expect(find.text('Learning Progress'), findsOneWidget);
    expect(find.text('Continue Learning'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Daily Refund Awareness Tip'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Daily Refund Awareness Tip'), findsOneWidget);

    await tester.tap(find.text('Learn').last);
    await tester.pumpAndSettle();
    expect(controller.selectedTabIndex, 1);

    await tester.tap(find.text('Reference').last);
    await tester.pumpAndSettle();
    expect(controller.selectedTabIndex, 3);
  });

  testWidgets('AppRouter shows friendly error view for unknown route', (
    WidgetTester tester,
  ) async {
    final AppController controller = AppController(
      repository: const RefundiaRepository(),
    );
    await controller.initialize();

    await tester.pumpWidget(
      AppScope(
        controller: controller,
        child: MaterialApp(
          onGenerateRoute: AppRouter.onGenerateRoute,
          initialRoute: '/does-not-exist',
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Could not open screen'), findsOneWidget);
    expect(find.text('Back to Home'), findsOneWidget);
  });

  testWidgets('RefundiaLogo, RefundiaCard, and AppDialogs render cleanly', (
    WidgetTester tester,
  ) async {
    bool tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(useMaterial3: true),
        home: Scaffold(
          body: Builder(
            builder: (BuildContext context) {
              return Column(
                children: [
                  const RefundiaLogo(size: 40, showWordmark: true),
                  RefundiaCard(
                    onTap: () => tapped = true,
                    child: const Text('Card Content'),
                  ),
                  TextButton(
                    onPressed: () {
                      AppDialogs.showConfirmDialog(
                        context,
                        title: 'Reset Progress',
                        message: 'Are you sure?',
                      );
                    },
                    child: const Text('Open Dialog'),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );

    expect(find.text('Refundia'), findsOneWidget);
    await tester.tap(find.text('Card Content'));
    expect(tapped, isTrue);

    await tester.tap(find.text('Open Dialog'));
    await tester.pumpAndSettle();
    expect(find.text('Reset Progress'), findsOneWidget);
    expect(find.text('Cancel'), findsOneWidget);
  });

  testWidgets('Splash transitions to Onboarding and persists Skip completion', (
    WidgetTester tester,
  ) async {
    final AppController controller = AppController(
      repository: const RefundiaRepository(),
    );
    await controller.initialize();
    expect(controller.hasCompletedOnboarding, isFalse);

    await tester.pumpWidget(RefundiaApp(controller: controller));
    expect(find.text('Refundia'), findsOneWidget);
    expect(find.text('Understand Your Refund Rights.'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pumpAndSettle();

    expect(find.text('Understand refund awareness'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(controller.hasCompletedOnboarding, isTrue);
    expect(find.text('Welcome to Refundia'), findsOneWidget);
  });
}
