import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/routing/app_router.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/quiz_attempt.dart';
import '../../data/models/quiz_question.dart';
import '../../state/app_controller.dart';
import '../../state/app_scope.dart';
import '../../state/quiz_session_controller.dart';
import '../../widgets/empty_state_view.dart';
import '../../widgets/refundia_card.dart';

/// Interactive multiple-choice quiz session with instant validation and explanations.
class QuizSessionScreen extends StatefulWidget {
  const QuizSessionScreen({
    super.key,
    this.quizTitle = 'Mixed Refund Awareness Quiz',
    this.topicId,
  });

  final String quizTitle;
  final String? topicId;

  @override
  State<QuizSessionScreen> createState() => _QuizSessionScreenState();
}

class _QuizSessionScreenState extends State<QuizSessionScreen> {
  QuizSessionController? _session;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_session != null) return;
    final AppController app = AppScope.of(context);
    final List<QuizQuestion> questions = widget.topicId != null
        ? app.repository.getQuestionsForTopic(widget.topicId!)
        : app.repository.getQuizQuestions();
    _session = QuizSessionController(
      quizTitle: widget.quizTitle,
      topicId: widget.topicId,
      questions: questions,
    );
  }

  @override
  void dispose() {
    _session?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final QuizSessionController session = _session!;
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final RefundiaColors? semantic = Theme.of(context).extension<RefundiaColors>();

    if (session.totalQuestions == 0) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.quizTitle)),
        body: const EmptyStateView(
          icon: Icons.quiz_outlined,
          title: 'No questions available',
          message: 'Select another topic or try the Mixed Concept Quiz.',
        ),
      );
    }

    return ListenableBuilder(
      listenable: session,
      builder: (BuildContext context, _) {
        final QuizQuestion question = session.currentQuestion!;
        return Scaffold(
          appBar: AppBar(title: Text(widget.quizTitle)),
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppConstants.maxContentWidth,
                ),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Question ${session.currentIndex + 1} of ${session.totalQuestions}',
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                        Text(
                          'Score: ${session.score}',
                          style: Theme.of(context).textTheme.labelLarge
                              ?.copyWith(color: scheme.primary),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: session.progress,
                        minHeight: 8,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      question.prompt,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    ...question.options.asMap().entries.map((
                      MapEntry<int, String> entry,
                    ) {
                      final int idx = entry.key;
                      final bool isSelected =
                          session.selectedOptionIndex == idx;
                      final bool isCorrectOption = idx == question.correctIndex;

                      Color? borderColor;
                      Color? fillColor;
                      if (session.isSubmitted) {
                        if (isCorrectOption) {
                          borderColor = semantic?.success ?? scheme.primary;
                          fillColor =
                              semantic?.successContainer ??
                              scheme.primaryContainer;
                        } else if (isSelected) {
                          borderColor = scheme.error;
                          fillColor = scheme.errorContainer;
                        }
                      } else if (isSelected) {
                        borderColor = scheme.primary;
                        fillColor = scheme.primaryContainer.withValues(
                          alpha: 0.45,
                        );
                      }

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Material(
                          color: fillColor ?? Theme.of(context).cardTheme.color,
                          borderRadius: BorderRadius.circular(14),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: session.isSubmitted
                                ? null
                                : () => session.selectOption(idx),
                            child: Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: borderColor ?? scheme.outlineVariant,
                                  width: isSelected ? 1.8 : 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    isSelected
                                        ? Icons.radio_button_checked
                                        : Icons.radio_button_unchecked,
                                    color: borderColor ?? scheme.onSurfaceVariant,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(child: Text(entry.value)),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                    if (session.isSubmitted) ...[
                      const SizedBox(height: 8),
                      RefundiaCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  session.isCurrentAnswerCorrect
                                      ? Icons.check_circle
                                      : Icons.cancel,
                                  color: session.isCurrentAnswerCorrect
                                      ? (semantic?.success ?? scheme.primary)
                                      : scheme.error,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  session.isCurrentAnswerCorrect
                                      ? 'Correct!'
                                      : 'Not quite right',
                                  style: Theme.of(context).textTheme.titleMedium,
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(question.explanation),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 20),
                    if (!session.isSubmitted)
                      FilledButton(
                        onPressed: session.selectedOptionIndex == null
                            ? null
                            : session.submitAnswer,
                        child: const Text('Submit Answer'),
                      )
                    else
                      FilledButton(
                        onPressed: () async {
                          final QuizAttempt? attempt = session.nextOrFinish();
                          if (attempt != null) {
                            await AppScope.of(context).recordQuizAttempt(
                              attempt,
                            );
                            if (!context.mounted) return;
                            Navigator.of(context).pushReplacementNamed(
                              AppRoutes.quizResult,
                              arguments: attempt,
                            );
                          }
                        },
                        child: Text(
                          session.isLastQuestion
                              ? 'Finish Quiz'
                              : 'Next Question',
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
