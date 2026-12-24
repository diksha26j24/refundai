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

  test('persists all offline state across restart and validates attempts', () async {
    final LocalStorageService s1 = await LocalStorageService.create();
    await s1.saveOnboardingCompleted(true);
    await s1.saveCompletedTopics(<String>{'topic-upi-refunds'});
    await s1.saveBookmarkedTopics(<String>{'topic-refund-vs-return'});
    await s1.saveRecentlyViewedTopics(<String>['topic-upi-refunds']);
    await s1.saveRecentSearches(<String>['UPI', 'Chargeback']);
    await s1.saveThemeMode(ThemeMode.light);
    await s1.saveQuizAttempts(<QuizAttempt>[
      QuizAttempt(
        id: 'valid-1',
        quizTitle: 'UPI Quiz',
        score: 2,
        total: 2,
        completedAt: DateTime.utc(2026, 12, 24),
        selectedAnswers: const <String, int>{'q-upi-1': 0},
      ),
      QuizAttempt(
        id: '', // invalid empty id
        quizTitle: 'Invalid',
        score: 5,
        total: 2,
        completedAt: DateTime.utc(2026, 12, 24),
        selectedAnswers: const <String, int>{},
      ),
    ]);

    final LocalStorageService s2 = await LocalStorageService.create();
    final loaded = s2.loadProgress();
    expect(loaded.onboardingCompleted, isTrue);
    expect(loaded.completedTopicIds, <String>{'topic-upi-refunds'});
    expect(loaded.bookmarkedTopicIds, <String>{'topic-refund-vs-return'});
    expect(loaded.recentlyViewedTopicIds, <String>['topic-upi-refunds']);
    expect(loaded.recentSearches, <String>['UPI', 'Chargeback']);
    expect(loaded.themeMode, ThemeMode.light);
    expect(loaded.quizAttempts, hasLength(1));
    expect(loaded.quizAttempts.first.id, 'valid-1');
  });
}
