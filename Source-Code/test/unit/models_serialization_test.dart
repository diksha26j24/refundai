import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refundia/data/models/quiz_attempt.dart';
import 'package:refundia/data/models/user_progress.dart';

void main() {
  group('QuizAttempt serialization', () {
    test('round-trips through toJson and fromJson', () {
      final DateTime timestamp = DateTime.utc(2026, 12, 24, 8, 30);
      final QuizAttempt original = QuizAttempt(
        id: 'attempt-1',
        quizTitle: 'Evidence Quiz',
        topicId: 'topic-evidence',
        score: 3,
        total: 4,
        completedAt: timestamp,
        selectedAnswers: const <String, int>{'q1': 0, 'q2': 2},
      );

      final QuizAttempt restored = QuizAttempt.fromJson(original.toJson());

      expect(restored.id, original.id);
      expect(restored.quizTitle, original.quizTitle);
      expect(restored.topicId, original.topicId);
      expect(restored.score, 3);
      expect(restored.total, 4);
      expect(restored.accuracy, closeTo(0.75, 0.001));
      expect(restored.completedAt, timestamp);
      expect(restored.selectedAnswers, <String, int>{'q1': 0, 'q2': 2});
    });

    test('handles zero total without dividing by zero', () {
      final QuizAttempt attempt = QuizAttempt(
        id: 'empty',
        quizTitle: 'Empty',
        score: 0,
        total: 0,
        completedAt: DateTime.utc(2026),
        selectedAnswers: const <String, int>{},
      );
      expect(attempt.accuracy, 0);
    });
  });

  group('UserProgress copyWith', () {
    test('updates selected fields while preserving others', () {
      const UserProgress initial = UserProgress(
        completedTopicIds: <String>{'t1'},
        themeMode: ThemeMode.light,
      );
      final UserProgress updated = initial.copyWith(
        bookmarkedTopicIds: <String>{'t2'},
      );
      expect(updated.completedTopicIds, <String>{'t1'});
      expect(updated.bookmarkedTopicIds, <String>{'t2'});
      expect(updated.themeMode, ThemeMode.light);
    });
  });
}
