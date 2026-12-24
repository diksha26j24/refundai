import 'package:material_ui/material_ui.dart';

import 'quiz_attempt.dart';

/// Immutable snapshot of all offline user progress stored locally.
class UserProgress {
  const UserProgress({
    this.completedTopicIds = const <String>{},
    this.bookmarkedTopicIds = const <String>{},
    this.checkedStepIds = const <String>{},
    this.quizAttempts = const <QuizAttempt>[],
    this.themeMode = ThemeMode.system,
    this.onboardingCompleted = false,
    this.recentlyViewedTopicIds = const <String>[],
    this.recentSearches = const <String>[],
    this.textScale = 1.0,
  });

  final Set<String> completedTopicIds;
  final Set<String> bookmarkedTopicIds;
  final Set<String> checkedStepIds;
  final List<QuizAttempt> quizAttempts;
  final ThemeMode themeMode;
  final bool onboardingCompleted;
  final List<String> recentlyViewedTopicIds;
  final List<String> recentSearches;
  final double textScale;

  UserProgress copyWith({
    Set<String>? completedTopicIds,
    Set<String>? bookmarkedTopicIds,
    Set<String>? checkedStepIds,
    List<QuizAttempt>? quizAttempts,
    ThemeMode? themeMode,
    bool? onboardingCompleted,
    List<String>? recentlyViewedTopicIds,
    List<String>? recentSearches,
    double? textScale,
  }) {
    return UserProgress(
      completedTopicIds: completedTopicIds ?? this.completedTopicIds,
      bookmarkedTopicIds: bookmarkedTopicIds ?? this.bookmarkedTopicIds,
      checkedStepIds: checkedStepIds ?? this.checkedStepIds,
      quizAttempts: quizAttempts ?? this.quizAttempts,
      themeMode: themeMode ?? this.themeMode,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      recentlyViewedTopicIds:
          recentlyViewedTopicIds ?? this.recentlyViewedTopicIds,
      recentSearches: recentSearches ?? this.recentSearches,
      textScale: textScale ?? this.textScale,
    );
  }
}
