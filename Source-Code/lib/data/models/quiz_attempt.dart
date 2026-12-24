/// Recorded history entry for a completed concept quiz session.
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

  double get accuracy => total == 0 ? 0 : score / total;

  QuizAttempt copyWith({
    String? id,
    String? quizTitle,
    String? topicId,
    int? score,
    int? total,
    DateTime? completedAt,
    Map<String, int>? selectedAnswers,
  }) {
    return QuizAttempt(
      id: id ?? this.id,
      quizTitle: quizTitle ?? this.quizTitle,
      topicId: topicId ?? this.topicId,
      score: score ?? this.score,
      total: total ?? this.total,
      completedAt: completedAt ?? this.completedAt,
      selectedAnswers: selectedAnswers ?? this.selectedAnswers,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'quizTitle': quizTitle,
      'topicId': topicId,
      'score': score,
      'total': total,
      'completedAt': completedAt.toIso8601String(),
      'selectedAnswers': selectedAnswers,
    };
  }

  factory QuizAttempt.fromJson(Map<String, dynamic> json) {
    final Object? rawAnswers = json['selectedAnswers'];
    final Map<String, int> parsedAnswers = <String, int>{};
    if (rawAnswers is Map<String, dynamic>) {
      for (final MapEntry<String, dynamic> entry in rawAnswers.entries) {
        if (entry.value is int) {
          parsedAnswers[entry.key] = entry.value as int;
        }
      }
    }
    return QuizAttempt(
      id: json['id'] as String? ?? '',
      quizTitle: json['quizTitle'] as String? ?? 'Quiz',
      topicId: json['topicId'] as String?,
      score: json['score'] as int? ?? 0,
      total: json['total'] as int? ?? 0,
      completedAt:
          DateTime.tryParse(json['completedAt'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      selectedAnswers: Map<String, int>.unmodifiable(parsedAnswers),
    );
  }
}
