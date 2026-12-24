import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refundia/data/models/quiz_attempt.dart';
import 'package:refundia/data/repositories/refundia_repository.dart';
import 'package:refundia/data/services/local_storage_service.dart';
import 'package:refundia/screens/settings/settings_screen.dart';
import 'package:refundia/state/app_controller.dart';
import 'package:refundia/state/app_scope.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  testWidgets('SettingsScreen persists theme, text size, and clears history', (
    WidgetTester tester,
  ) async {
    final LocalStorageService storage = await LocalStorageService.create();
    final AppController controller = AppController(
      repository: const RefundiaRepository(),
      storage: storage,
    );
    await controller.initialize();
    await controller.toggleTopicCompleted('topic-upi-refunds');
    await controller.recordQuizAttempt(
      QuizAttempt(
        id: 'a1',
        quizTitle: 'UPI',
        score: 1,
        total: 1,
        completedAt: DateTime.utc(2026, 12, 24),
        selectedAnswers: const <String, int>{},
      ),
    );

    await tester.pumpWidget(
      AppScope(
        controller: controller,
        child: const MaterialApp(home: SettingsScreen()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    expect(controller.themeMode, ThemeMode.dark);

    await tester.tap(find.text('Large'));
    await tester.pumpAndSettle();
    expect(controller.textScale, closeTo(1.15, 0.001));

    await tester.tap(find.text('Clear Quiz History'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Clear'));
    await tester.pumpAndSettle();
    expect(controller.quizAttemptCount, 0);

    await tester.tap(find.text('Clear Learning History'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Clear'));
    await tester.pumpAndSettle();
    expect(controller.completedTopicCount, 0);
  });
}
