import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refundia/data/models/quiz_attempt.dart';
import 'package:refundia/data/repositories/refundia_repository.dart';
import 'package:refundia/data/services/local_storage_service.dart';
import 'package:refundia/screens/home/progress_dashboard_screen.dart';
import 'package:refundia/state/app_controller.dart';
import 'package:refundia/state/app_scope.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  test('calculates real progress metrics and persists reset', () async {
    final LocalStorageService storage = await LocalStorageService.create();
    final AppController controller = AppController(
      repository: const RefundiaRepository(),
      storage: storage,
    );
    await controller.initialize();

    await controller.markTopicViewed('topic-upi-refunds');
    await controller.markTopicViewed('topic-refund-vs-return');
    await controller.toggleTopicCompleted('topic-refund-vs-return');
    await controller.toggleBookmark('topic-upi-refunds');
    await controller.recordQuizAttempt(
      QuizAttempt(
        id: 'a1',
        quizTitle: 'Basics',
        score: 2,
        total: 2,
        completedAt: DateTime.utc(2026, 12, 24),
        selectedAnswers: const <String, int>{},
      ),
    );

    expect(controller.completedTopicCount, 1);
    expect(controller.topicsInProgressCount, 1);
    expect(controller.quizAttemptCount, 1);
    expect(controller.quizAccuracy, closeTo(1.0, 0.001));
    expect(controller.bookmarkedTopicCount, 1);

    await controller.resetProgress();
    expect(controller.completedTopicCount, 0);
    expect(controller.quizAttemptCount, 0);
    expect(controller.bookmarkedTopicCount, 0);
  });

  testWidgets('ProgressDashboardScreen renders metrics and resets via dialog', (
    WidgetTester tester,
  ) async {
    final LocalStorageService storage = await LocalStorageService.create();
    final AppController controller = AppController(
      repository: const RefundiaRepository(),
      storage: storage,
    );
    await controller.initialize();
    await controller.toggleTopicCompleted('topic-upi-refunds');

    await tester.pumpWidget(
      AppScope(
        controller: controller,
        child: const MaterialApp(home: ProgressDashboardScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Topics Completed'), findsOneWidget);
    expect(find.text('Average Quiz Score'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Reset Progress'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Reset Progress'));
    await tester.pumpAndSettle();

    expect(find.text('Reset Learning Progress?'), findsOneWidget);
    await tester.tap(find.text('Reset Progress').last);
    await tester.pumpAndSettle();

    expect(controller.completedTopicCount, 0);
  });
}
