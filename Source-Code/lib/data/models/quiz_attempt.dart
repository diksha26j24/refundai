/// Stub model for a recorded quiz attempt (JSON serialization added in Milestone M1).
class QuizAttempt {
  const QuizAttempt({
    required this.id,
    required this.quizTitle,
    this.topicId,
    required this.score,
    required this.total,
    required this.completedAt,
    required this.selectedAnswers,
  });

  final String id;
  final String quizTitle;
  final String? topicId;
  final int score;
  final int total;
  final DateTime completedAt;
  final Map<String, int> selectedAnswers;
}
