/// Stub model for a multiple-choice quiz question (completed in Milestone M1).
class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.topicId,
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String id;
  final String topicId;
  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}
