import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/routing/app_router.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/date_formatter.dart';
import '../../data/models/quiz_attempt.dart';
import '../../data/models/refund_topic.dart';
import '../../state/app_controller.dart';
import '../../state/app_scope.dart';
import '../../widgets/progress_summary_card.dart';
import '../../widgets/refundia_card.dart';
import '../../widgets/section_header.dart';

/// Quiz Hub displaying overall accuracy, topic quizzes, mixed quiz, and history.
class QuizHubScreen extends StatelessWidget {
  const QuizHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppController controller = AppScope.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final RefundiaColors? semantic = Theme.of(context).extension<RefundiaColors>();
    final List<QuizAttempt> attempts = controller.progress.quizAttempts;
    final int accuracyPct = (controller.quizAccuracy * 100).round();

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppConstants.maxContentWidth,
            ),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                ProgressSummaryCard(
                  title: 'Overall Quiz Accuracy',
                  subtitle: attempts.isEmpty
                      ? 'Complete a quiz to track your accuracy offline.'
                      : '${attempts.length} quiz ${attempts.length == 1 ? 'attempt' : 'attempts'} recorded',
                  progress: controller.quizAccuracy,
                  trailingLabel: '$accuracyPct%',
                ),
                const SizedBox(height: 16),
                RefundiaCard(
                  onTap: () => Navigator.of(context).pushNamed(
                    AppRoutes.quizSession,
                    arguments: const <String, String?>{
                      'quizTitle': 'Mixed Refund Awareness Quiz',
                      'topicId': null,
                    },
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: (semantic?.warning ?? scheme.secondary)
                              .withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.shuffle,
                          color: semantic?.warning ?? scheme.secondary,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Mixed Concept Quiz',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Practice ${controller.repository.getQuizQuestions().length} questions across all categories',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: scheme.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.play_arrow_rounded),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const SectionHeader(title: 'Topic Quizzes'),
                const SizedBox(height: 10),
                ...controller.topics.map((RefundTopic topic) {
                  final int qCount = controller.repository
                      .getQuestionsForTopic(topic.id)
                      .length;
                  if (qCount == 0) return const SizedBox.shrink();
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: RefundiaCard(
                      onTap: () => Navigator.of(context).pushNamed(
                        AppRoutes.quizSession,
                        arguments: <String, String?>{
                          'quizTitle': topic.title,
                          'topicId': topic.id,
                        },
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.quiz_outlined, color: scheme.primary),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  topic.title,
                                  style: Theme.of(context).textTheme.titleMedium,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '${topic.category} • $qCount ${qCount == 1 ? 'question' : 'questions'}',
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(
                                        color: scheme.onSurfaceVariant,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.chevron_right,
                            color: scheme.onSurfaceVariant,
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                if (attempts.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  const SectionHeader(title: 'Recent Attempts'),
                  const SizedBox(height: 10),
                  ...attempts.take(5).map((QuizAttempt a) {
                    final int pct = (a.accuracy * 100).round();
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
                            Text(
                              '${a.score}/${a.total} ($pct%)',
                              style: Theme.of(context).textTheme.labelLarge
                                  ?.copyWith(
                                    color: scheme.primary,
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
