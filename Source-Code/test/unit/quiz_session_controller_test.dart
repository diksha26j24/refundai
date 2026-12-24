import 'package:flutter_test/flutter_test.dart';
import 'package:refundia/data/models/quiz_attempt.dart';
import 'package:refundia/data/models/quiz_question.dart';
import 'package:refundia/state/quiz_session_controller.dart';

void main() {
  const List<QuizQuestion> sampleQuestions = <QuizQuestion>[
    QuizQuestion(
      id: 'q1',
      topicId: 't1',
      prompt: 'Question 1?',
      options: <String>['Correct', 'Wrong A', 'Wrong B', 'Wrong C'],
      correctIndex: 0,
      explanation: 'Explanation 1.',
    ),
    QuizQuestion(
      id: 'q2',
      topicId: 't1',
      prompt: 'Question 2?',
      options: <String>['Wrong A', 'Correct', 'Wrong B', 'Wrong C'],
      correctIndex: 1,
      explanation: 'Explanation 2.',
    ),
  ];

  test('validates answers, computes score, and finishes quiz', () {
    final QuizSessionController session = QuizSessionController(
      quizTitle: 'Sample Quiz',
      topicId: 't1',
      questions: sampleQuestions,
    );

    expect(session.submitAnswer(), isFalse);
    session.selectOption(0);
    expect(session.submitAnswer(), isTrue);
    expect(session.isCurrentAnswerCorrect, isTrue);
    expect(session.score, 1);

    expect(session.nextOrFinish(), isNull);
    expect(session.currentIndex, 1);

    session.selectOption(2); // wrong
    expect(session.submitAnswer(), isTrue);
    expect(session.isCurrentAnswerCorrect, isFalse);
    expect(session.score, 1);

    final QuizAttempt? attempt = session.nextOrFinish();
    expect(attempt, isNotNull);
    expect(attempt!.score, 1);
    expect(attempt.total, 2);
    expect(attempt.accuracy, closeTo(0.5, 0.001));
    expect(session.isCompleted, isTrue);
  });
}
