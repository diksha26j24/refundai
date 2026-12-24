import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refundia/core/routing/app_router.dart';
import 'package:refundia/data/repositories/refundia_repository.dart';
import 'package:refundia/screens/quiz/quiz_session_screen.dart';
import 'package:refundia/state/app_controller.dart';
import 'package:refundia/state/app_scope.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  testWidgets('QuizSessionScreen submits answer, shows explanation, and finishes', (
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
          home: const QuizSessionScreen(
            quizTitle: 'Refund Basics',
            topicId: 'topic-refund-vs-return',
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Question 1 of 2'), findsOneWidget);
    await tester.tap(
      find.text('Returning money to your original payment method'),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Submit Answer'));
    await tester.pumpAndSettle();

    expect(find.text('Correct!'), findsOneWidget);
    expect(find.text('Next Question'), findsOneWidget);

    await tester.tap(find.text('Next Question'));
    await tester.pumpAndSettle();
    expect(find.text('Question 2 of 2'), findsOneWidget);

    await tester.tap(
      find.text('A defective or misdescribed item on delivery'),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Submit Answer'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Finish Quiz'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Finish Quiz'));
    await tester.pumpAndSettle();

    expect(find.text('100%'), findsOneWidget);
    expect(find.text('Completed • Passed'), findsOneWidget);
    expect(controller.progress.quizAttempts, hasLength(1));
  });
}
