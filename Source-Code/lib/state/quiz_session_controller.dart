import 'package:material_ui/material_ui.dart';

import '../data/models/quiz_attempt.dart';
import '../data/models/quiz_question.dart';

/// Manages state, answer validation, and scoring for a single quiz session.
class QuizSessionController extends ChangeNotifier {
  QuizSessionController({
    required this.quizTitle,
    required this.questions,
    this.topicId,
  });

  final String quizTitle;
  final String? topicId;
  final List<QuizQuestion> questions;

  int _currentIndex = 0;
  int? _selectedOptionIndex;
  bool _isSubmitted = false;
  int _score = 0;
  bool _isCompleted = false;
  final Map<String, int> _selectedAnswers = <String, int>{};

  int get currentIndex => _currentIndex;
  int get totalQuestions => questions.length;
  int? get selectedOptionIndex => _selectedOptionIndex;
  bool get isSubmitted => _isSubmitted;
  int get score => _score;
  bool get isCompleted => _isCompleted;
  Map<String, int> get selectedAnswers =>
      Map<String, int>.unmodifiable(_selectedAnswers);

  QuizQuestion? get currentQuestion =>
      questions.isEmpty ? null : questions[_currentIndex];

  bool get isLastQuestion =>
      questions.isNotEmpty && _currentIndex == questions.length - 1;

  double get progress => questions.isEmpty
      ? 0
      : ((_currentIndex + (_isSubmitted ? 1 : 0)) / questions.length)
          .clamp(0.0, 1.0);

  bool get isCurrentAnswerCorrect {
    final QuizQuestion? q = currentQuestion;
    if (q == null || !_isSubmitted || _selectedOptionIndex == null) {
      return false;
    }
    return _selectedOptionIndex == q.correctIndex;
  }

  void selectOption(int index) {
    if (_isSubmitted || _isCompleted) return;
    _selectedOptionIndex = index;
    notifyListeners();
  }

  bool submitAnswer() {
    final QuizQuestion? q = currentQuestion;
    if (q == null || _selectedOptionIndex == null || _isSubmitted) {
      return false;
    }
    _isSubmitted = true;
    _selectedAnswers[q.id] = _selectedOptionIndex!;
    if (_selectedOptionIndex == q.correctIndex) {
      _score++;
    }
    notifyListeners();
    return true;
  }

  QuizAttempt? nextOrFinish() {
    if (!_isSubmitted) return null;
    if (!isLastQuestion) {
      _currentIndex++;
      _selectedOptionIndex = null;
      _isSubmitted = false;
      notifyListeners();
      return null;
    }
    _isCompleted = true;
    notifyListeners();
    return QuizAttempt(
      id: 'attempt-${DateTime.now().millisecondsSinceEpoch}',
      quizTitle: quizTitle,
      topicId: topicId,
      score: _score,
      total: questions.length,
      completedAt: DateTime.now(),
      selectedAnswers: selectedAnswers,
    );
  }
}
