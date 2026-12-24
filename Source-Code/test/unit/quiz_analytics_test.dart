import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refundia/data/models/quiz_attempt.dart';
import 'package:refundia/data/repositories/refundia_repository.dart';
import 'package:refundia/data/services/local_storage_service.dart';
import 'package:refundia/screens/quiz/quiz_result_screen.dart';
import 'package:refundia/state/app_controller.dart';
import 'package:refundia/state/app_scope.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  test('quiz attempts persist locally across restart and compute accuracy', () async {
    final LocalStorageService storage1 = await LocalStorageService.create();
    final AppController c1 = AppController(
      repository: const RefundiaRepository(),
      storage: storage1,
    );
    await c1.initialize();

    await c1.recordQuizAttempt(
      QuizAttempt(
        id: 'a-1',
        quizTitle: 'Mixed Quiz',
        score: 1,
        total: 2,
        completedAt: DateTime.utc(2026, 12, 24),
        selectedAnswers: const <String, int>{
          'q-basics-1': 0, // correct
          'q-upi-1': 1, // incorrect
        },
      ),
    );

    final LocalStorageService storage2 = await LocalStorageService.create();
    final AppController c2 = AppController(
      repository: const RefundiaRepository(),
      storage: storage2,
    );
    await c2.initialize();

    expect(c2.progress.quizAttempts, hasLength(1));
    expect(c2.quizAccuracy, closeTo(0.5, 0.001));
  });

  testWidgets('QuizResultScreen renders stats, topic-wise scores, and suggestions', (
    WidgetTester tester,
  ) async {
    final AppController controller = AppController(
      repository: const RefundiaRepository(),
    );
    await controller.initialize();

    final QuizAttempt attempt = QuizAttempt(
      id: 'a-2',
      quizTitle: 'Mixed Quiz',
      score: 1,
      total: 2,
      completedAt: DateTime.utc(2026, 12, 24),
      selectedAnswers: const <String, int>{
        'q-basics-1': 0, // correct
        'q-upi-1': 1, // incorrect
      },
    );

    await tester.pumpWidget(
      AppScope(
        controller: controller,
        child: MaterialApp(home: QuizResultScreen(attempt: attempt)),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('50%'), findsOneWidget);
    expect(find.text('Needs Review'), findsOneWidget);
    expect(find.text('Topic-Wise Scores'), findsOneWidget);
    expect(find.text('Suggested Topics for Improvement'), findsOneWidget);
  });
}
