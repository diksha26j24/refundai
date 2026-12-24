import 'package:material_ui/material_ui.dart';

import 'quiz_attempt.dart';

/// Stub model representing persisted offline user progress (completed in Milestone M1).
class UserProgress {
  const UserProgress({
    this.completedTopicIds = const <String>{},
    this.bookmarkedTopicIds = const <String>{},
    this.checkedStepIds = const <String>{},
    this.quizAttempts = const <QuizAttempt>[],
    this.themeMode = ThemeMode.system,
  });

  final Set<String> completedTopicIds;
  final Set<String> bookmarkedTopicIds;
  final Set<String> checkedStepIds;
  final List<QuizAttempt> quizAttempts;
  final ThemeMode themeMode;
}
