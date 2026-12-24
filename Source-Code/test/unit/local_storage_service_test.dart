import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refundia/core/constants/storage_keys.dart';
import 'package:refundia/core/errors/app_exception.dart';
import 'package:refundia/data/models/quiz_attempt.dart';
import 'package:refundia/data/services/local_storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  test('loads default UserProgress when storage is empty', () async {
    final LocalStorageService service = await LocalStorageService.create();
    final progress = service.loadProgress();

    expect(progress.completedTopicIds, isEmpty);
    expect(progress.bookmarkedTopicIds, isEmpty);
    expect(progress.checkedStepIds, isEmpty);
    expect(progress.quizAttempts, isEmpty);
    expect(progress.themeMode, ThemeMode.system);
    expect(progress.onboardingCompleted, isFalse);
  });

  test('persists onboarding completion locally', () async {
    final LocalStorageService service = await LocalStorageService.create();
    await service.saveOnboardingCompleted(true);
    expect(service.loadProgress().onboardingCompleted, isTrue);
  });

  test('persists topics, bookmarks, checklist, attempts, and theme', () async {
    final LocalStorageService service = await LocalStorageService.create();
    await service.saveCompletedTopics(<String>{'t2', 't1'});
    await service.saveBookmarkedTopics(<String>{'t1'});
    await service.saveCheckedChecklistIds(<String>{'s1'});
    await service.saveThemeMode(ThemeMode.dark);
    await service.saveQuizAttempts(<QuizAttempt>[
      QuizAttempt(
        id: 'a1',
        quizTitle: 'Starter Quiz',
        score: 2,
        total: 2,
        completedAt: DateTime.utc(2026, 12, 24),
        selectedAnswers: const <String, int>{'q1': 1},
      ),
    ]);

    final loaded = service.loadProgress();
    expect(loaded.completedTopicIds, <String>{'t1', 't2'});
    expect(loaded.bookmarkedTopicIds, <String>{'t1'});
    expect(loaded.checkedStepIds, <String>{'s1'});
    expect(loaded.themeMode, ThemeMode.dark);
    expect(loaded.quizAttempts, hasLength(1));
    expect(loaded.quizAttempts.first.id, 'a1');
  });

  test('clearProgress removes progress keys but keeps themeMode', () async {
    final LocalStorageService service = await LocalStorageService.create();
    await service.saveCompletedTopics(<String>{'t1'});
    await service.saveBookmarkedTopics(<String>{'t1'});
    await service.saveThemeMode(ThemeMode.dark);

    await service.clearProgress();
    final loaded = service.loadProgress();

    expect(loaded.completedTopicIds, isEmpty);
    expect(loaded.bookmarkedTopicIds, isEmpty);
    expect(loaded.themeMode, ThemeMode.dark);
  });

  test('throws StorageException on corrupt quiz attempt JSON', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      StorageKeys.quizAttempts: <String>['{not-valid-json'],
    });
    final LocalStorageService service = await LocalStorageService.create();

    expect(service.loadProgress, throwsA(isA<StorageException>()));
  });
}
