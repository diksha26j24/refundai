import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refundia/data/models/quiz_attempt.dart';
import 'package:refundia/data/models/refund_topic.dart';
import 'package:refundia/data/repositories/refundia_repository.dart';
import 'package:refundia/data/services/local_storage_service.dart';
import 'package:refundia/state/app_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late AppController controller;

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final LocalStorageService storage = await LocalStorageService.create();
    controller = AppController(
      repository: const RefundiaRepository(
        topics: <RefundTopic>[
          RefundTopic(
            id: 't1',
            title: 'Topic 1',
            category: 'General',
            summary: 'Summary',
            readMinutes: 2,
            keyPoints: <String>['Key point'],
            examples: [],
            redFlags: <String>[],
            iconName: 'info',
          ),
          RefundTopic(
            id: 't2',
            title: 'Topic 2',
            category: 'General',
            summary: 'Summary',
            readMinutes: 2,
            keyPoints: <String>['Key point'],
            examples: [],
            redFlags: <String>[],
            iconName: 'info',
          ),
        ],
      ),
      storage: storage,
    );
    await controller.initialize();
  });

  test('toggles completion, bookmark, checklist, and theme mode', () async {
    await controller.toggleTopicCompleted('t1');
    expect(controller.completedTopicCount, 1);
    expect(controller.topicCompletionRate, closeTo(0.5, 0.001));

    await controller.toggleBookmark('t1');
    expect(controller.bookmarkedTopicCount, 1);

    await controller.toggleChecklistItem('step-1');
    expect(controller.checkedChecklistCount, 1);

    await controller.setThemeMode(ThemeMode.dark);
    expect(controller.themeMode, ThemeMode.dark);

    await controller.toggleTopicCompleted('t1');
    expect(controller.completedTopicCount, 0);
  });

  test('computes quiz accuracy and resets progress cleanly', () async {
    await controller.recordQuizAttempt(
      QuizAttempt(
        id: 'a1',
        quizTitle: 'Q1',
        score: 3,
        total: 4,
        completedAt: DateTime.utc(2026, 12, 24),
        selectedAnswers: const <String, int>{},
      ),
    );
    expect(controller.quizAccuracy, closeTo(0.75, 0.001));

    await controller.toggleBookmark('t2');
    await controller.setThemeMode(ThemeMode.light);
    await controller.resetProgress();

    expect(controller.progress.quizAttempts, isEmpty);
    expect(controller.bookmarkedTopicCount, 0);
    expect(controller.themeMode, ThemeMode.light);
  });

  test('tab selection ignores out-of-range indexes', () {
    controller.selectTab(2);
    expect(controller.selectedTabIndex, 2);
    controller.selectTab(9);
    expect(controller.selectedTabIndex, 2);
  });
}
