import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/routing/app_router.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/date_formatter.dart';
import '../../data/models/quiz_attempt.dart';
import '../../data/models/quiz_question.dart';
import '../../data/models/refund_topic.dart';
import '../../state/app_controller.dart';
import '../../state/app_scope.dart';
import '../../widgets/refundia_card.dart';
import '../../widgets/section_header.dart';

/// Displays detailed quiz results, visual progress bars, topic-wise scores,
/// previous attempts, and suggested topics for improvement.
class QuizResultScreen extends StatelessWidget {
  const QuizResultScreen({super.key, this.attempt});

  final QuizAttempt? attempt;

  @override
  Widget build(BuildContext context) {
    final AppController controller = AppScope.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final RefundiaColors? semantic = Theme.of(context).extension<RefundiaColors>();
    final QuizAttempt? result = attempt;

    if (result == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Quiz Result')),
        body: Center(
          child: FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Back to Quiz Hub'),
          ),
        ),
      );
    }

    final int correct = result.score;
    final int total = result.total;
    final int incorrect = (total - correct).clamp(0, total);
    final int pct = (result.accuracy * 100).round();
    final bool passed = pct >= 70;

    final Map<String, _TopicScore> topicScores = _computeTopicScores(
      result,
      controller.repository.getQuizQuestions(),
    );
    final List<RefundTopic> suggestedTopics = topicScores.entries
        .where((MapEntry<String, _TopicScore> e) => e.value.accuracy < 1.0)
        .map((MapEntry<String, _TopicScore> e) =>
            controller.repository.getTopicById(e.key))
        .whereType<RefundTopic>()
        .toList();
    final List<QuizAttempt> previousAttempts = controller.progress.quizAttempts
        .where((QuizAttempt a) => a.id != result.id)
        .take(4)
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Results & Analytics')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppConstants.maxContentWidth,
            ),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
              children: [
                RefundiaCard(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            passed
                                ? Icons.emoji_events_outlined
                                : Icons.school_outlined,
                            size: 32,
                            color: passed
                                ? (semantic?.success ?? scheme.primary)
                                : (semantic?.warning ?? scheme.secondary),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  result.quizTitle,
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                                const SizedBox(height: 4),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: passed
                                        ? (semantic?.successContainer ??
                                              scheme.primaryContainer)
                                        : scheme.secondaryContainer,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    passed ? 'Completed • Passed' : 'Needs Review',
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(fontWeight: FontWeight.w700),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            '$pct%',
                            style: Theme.of(context).textTheme.headlineMedium
                                ?.copyWith(
                                  color: scheme.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: result.accuracy.clamp(0.0, 1.0),
                          minHeight: 10,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          _StatTile(label: 'Total', value: '$total'),
                          _StatTile(label: 'Correct', value: '$correct'),
                          _StatTile(label: 'Incorrect', value: '$incorrect'),
                        ],
                      ),
                    ],
                  ),
                ),
                if (topicScores.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  const SectionHeader(title: 'Topic-Wise Scores'),
                  const SizedBox(height: 10),
                  ...topicScores.entries.map((MapEntry<String, _TopicScore> e) {
                    final RefundTopic? topic = controller.repository
                        .getTopicById(e.key);
                    final String label = topic?.title ?? e.key;
                    final int tPct = (e.value.accuracy * 100).round();
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: RefundiaCard(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    label,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(fontWeight: FontWeight.w600),
                                  ),
                                ),
                                Text(
                                  '${e.value.correct}/${e.value.total} ($tPct%)',
                                  style: Theme.of(context).textTheme.labelLarge
                                      ?.copyWith(color: scheme.primary),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(999),
                              child: LinearProgressIndicator(
                                value: e.value.accuracy,
                                minHeight: 6,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
                if (suggestedTopics.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  const SectionHeader(title: 'Suggested Topics for Improvement'),
                  const SizedBox(height: 10),
                  ...suggestedTopics.map(
                    (RefundTopic topic) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: RefundiaCard(
                        onTap: () {
                          controller.markTopicViewed(topic.id);
                          Navigator.of(context).pushNamed(
                            AppRoutes.topicDetail,
                            arguments: topic.id,
                          );
                        },
                        child: Row(
                          children: [
                            Icon(
                              Icons.lightbulb_outline,
                              color: semantic?.warning ?? scheme.secondary,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                topic.title,
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(fontWeight: FontWeight.w600),
                              ),
                            ),
                            Icon(
                              Icons.chevron_right,
                              color: scheme.onSurfaceVariant,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
                if (previousAttempts.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  const SectionHeader(title: 'Previous Quiz Results'),
                  const SizedBox(height: 10),
                  ...previousAttempts.map((QuizAttempt a) {
                    final int prevPct = (a.accuracy * 100).round();
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: RefundiaCard(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    a.quizTitle,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(fontWeight: FontWeight.w600),
                                  ),
                                  Text(
                                    formatShortDate(a.completedAt),
                                    style: Theme.of(context).textTheme.bodySmall
                                        ?.copyWith(
                                          color: scheme.onSurfaceVariant,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            Text('${a.score}/${a.total} ($prevPct%)'),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Back to Quiz Hub'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Map<String, _TopicScore> _computeTopicScores(
    QuizAttempt attempt,
    List<QuizQuestion> allQuestions,
  ) {
    final Map<String, QuizQuestion> byId = <String, QuizQuestion>{
      for (final QuizQuestion q in allQuestions) q.id: q,
    };
    final Map<String, _TopicScore> scores = <String, _TopicScore>{};
    for (final MapEntry<String, int> entry in attempt.selectedAnswers.entries) {
      final QuizQuestion? q = byId[entry.key];
      if (q == null) continue;
      final _TopicScore current = scores[q.topicId] ?? const _TopicScore(0, 0);
      final bool isRight = entry.value == q.correctIndex;
      scores[q.topicId] = _TopicScore(
        current.correct + (isRight ? 1 : 0),
        current.total + 1,
      );
    }
    return scores;
  }
}

class _TopicScore {
  const _TopicScore(this.correct, this.total);

  final int correct;
  final int total;

  double get accuracy => total == 0 ? 0 : correct / total;
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
