import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/storage_keys.dart';
import '../../core/errors/app_exception.dart';
import '../models/quiz_attempt.dart';
import '../models/user_progress.dart';

/// Offline-first persistence wrapper over SharedPreferences.
class LocalStorageService {
  const LocalStorageService(this._prefs);

  final SharedPreferences _prefs;

  static const int currentSchemaVersion = 1;

  /// Creates a service backed by the device's SharedPreferences instance.
  static Future<LocalStorageService> create() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      if (!prefs.containsKey(StorageKeys.schemaVersion)) {
        await prefs.setInt(StorageKeys.schemaVersion, currentSchemaVersion);
      }
      return LocalStorageService(prefs);
    } catch (error) {
      throw StorageException(
        'Could not initialize offline storage.',
        cause: error,
      );
    }
  }

  UserProgress loadProgress() {
    try {
      final Set<String> completed =
          (_prefs.getStringList(StorageKeys.completedTopics) ??
                  const <String>[])
              .toSet();
      final Set<String> bookmarked =
          (_prefs.getStringList(StorageKeys.bookmarkedTopics) ??
                  const <String>[])
              .toSet();
      final Set<String> checked =
          (_prefs.getStringList(StorageKeys.checkedChecklistIds) ??
                  const <String>[])
              .toSet();
      final List<String> rawAttempts =
          _prefs.getStringList(StorageKeys.quizAttempts) ?? const <String>[];
      final List<QuizAttempt> attempts = <QuizAttempt>[];
      for (final String encoded in rawAttempts) {
        final Object? decoded = jsonDecode(encoded);
        if (decoded is Map<String, dynamic>) {
          final QuizAttempt attempt = QuizAttempt.fromJson(decoded);
          if (attempt.id.isNotEmpty &&
              attempt.total >= 0 &&
              attempt.score >= 0 &&
              attempt.score <= attempt.total) {
            attempts.add(attempt);
          }
        }
      }
      final ThemeMode themeMode = _decodeThemeMode(
        _prefs.getString(StorageKeys.themeMode),
      );
      final bool onboardingCompleted =
          _prefs.getBool(StorageKeys.onboardingCompleted) ?? false;
      final List<String> recentlyViewed =
          _prefs.getStringList(StorageKeys.recentlyViewedTopics) ??
          const <String>[];
      final List<String> recentSearches =
          _prefs.getStringList(StorageKeys.recentSearches) ?? const <String>[];
      final double textScale =
          (_prefs.getDouble(StorageKeys.textScale) ?? 1.0).clamp(0.85, 1.3);
      return UserProgress(
        completedTopicIds: completed,
        bookmarkedTopicIds: bookmarked,
        checkedStepIds: checked,
        quizAttempts: attempts,
        themeMode: themeMode,
        onboardingCompleted: onboardingCompleted,
        recentlyViewedTopicIds: recentlyViewed,
        recentSearches: recentSearches,
        textScale: textScale,
      );
    } catch (error) {
      throw StorageException(
        'Saved progress could not be read. Using defaults.',
        cause: error,
      );
    }
  }

  Future<void> saveCompletedTopics(Set<String> topicIds) async {
    await _runWrite(
      () => _prefs.setStringList(
        StorageKeys.completedTopics,
        topicIds.toList()..sort(),
      ),
      'Could not save completed topics.',
    );
  }

  Future<void> saveBookmarkedTopics(Set<String> topicIds) async {
    await _runWrite(
      () => _prefs.setStringList(
        StorageKeys.bookmarkedTopics,
        topicIds.toList()..sort(),
      ),
      'Could not save bookmarks.',
    );
  }

  Future<void> saveCheckedChecklistIds(Set<String> stepIds) async {
    await _runWrite(
      () => _prefs.setStringList(
        StorageKeys.checkedChecklistIds,
        stepIds.toList()..sort(),
      ),
      'Could not save checklist progress.',
    );
  }

  Future<void> saveQuizAttempts(List<QuizAttempt> attempts) async {
    final List<QuizAttempt> capped = attempts
        .take(AppConstants.maxSavedQuizAttempts)
        .toList();
    final List<String> encoded = capped
        .map((QuizAttempt attempt) => jsonEncode(attempt.toJson()))
        .toList();
    await _runWrite(
      () => _prefs.setStringList(StorageKeys.quizAttempts, encoded),
      'Could not save quiz history.',
    );
  }

  Future<void> saveThemeMode(ThemeMode mode) async {
    await _runWrite(
      () => _prefs.setString(StorageKeys.themeMode, mode.name),
      'Could not save theme preference.',
    );
  }

  Future<void> saveOnboardingCompleted(bool completed) async {
    await _runWrite(
      () => _prefs.setBool(StorageKeys.onboardingCompleted, completed),
      'Could not save onboarding state.',
    );
  }

  Future<void> saveRecentlyViewedTopics(List<String> topicIds) async {
    await _runWrite(
      () => _prefs.setStringList(StorageKeys.recentlyViewedTopics, topicIds),
      'Could not save recently viewed topics.',
    );
  }

  Future<void> saveRecentSearches(List<String> queries) async {
    await _runWrite(
      () => _prefs.setStringList(StorageKeys.recentSearches, queries),
      'Could not save recent searches.',
    );
  }

  Future<void> saveTextScale(double scale) async {
    await _runWrite(
      () => _prefs.setDouble(StorageKeys.textScale, scale.clamp(0.85, 1.3)),
      'Could not save text size preference.',
    );
  }

  Future<void> clearProgress() async {
    await _runWrite(() async {
      await _prefs.remove(StorageKeys.completedTopics);
      await _prefs.remove(StorageKeys.bookmarkedTopics);
      await _prefs.remove(StorageKeys.checkedChecklistIds);
      await _prefs.remove(StorageKeys.quizAttempts);
      return true;
    }, 'Could not reset saved progress.');
  }

  ThemeMode _decodeThemeMode(String? raw) {
    return switch (raw) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Future<void> _runWrite(
    Future<bool> Function() action,
    String errorMessage,
  ) async {
    try {
      final bool ok = await action();
      if (!ok) {
        throw StorageException(errorMessage);
      }
    } on StorageException {
      rethrow;
    } catch (error) {
      throw StorageException(errorMessage, cause: error);
    }
  }
}
