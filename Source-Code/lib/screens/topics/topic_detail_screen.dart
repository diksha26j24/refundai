import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/routing/app_router.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/refund_topic.dart';
import '../../data/models/topic_example.dart';
import '../../state/app_controller.dart';
import '../../state/app_scope.dart';
import '../../widgets/app_error_view.dart';
import '../../widgets/refundia_card.dart';
import '../../widgets/section_header.dart';

/// Detailed offline learning page for a single refund awareness topic.
class TopicDetailScreen extends StatelessWidget {
  const TopicDetailScreen({super.key, required this.topicId});

  final String topicId;

  @override
  Widget build(BuildContext context) {
    final AppController controller = AppScope.of(context);
    final RefundTopic? topic = controller.repository.getTopicById(topicId);
    if (topic == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Topic Not Found')),
        body: AppErrorView(
          title: 'Topic unavailable',
          message: 'The requested topic could not be found.',
          actionLabel: 'Go Back',
          onAction: () => Navigator.of(context).pop(),
        ),
      );
    }

    final ColorScheme scheme = Theme.of(context).colorScheme;
    final RefundiaColors? semantic = Theme.of(context).extension<RefundiaColors>();
    final bool isCompleted = controller.progress.completedTopicIds.contains(
      topic.id,
    );
    final bool isBookmarked = controller.progress.bookmarkedTopicIds.contains(
      topic.id,
    );

    final String explanation = topic.simpleExplanation.isNotEmpty
        ? topic.simpleExplanation
        : topic.summary;
    final String whyItMatters = topic.whyItMatters.isNotEmpty
        ? topic.whyItMatters
        : 'Knowing these steps early helps you keep clear records, avoid common '
              'delays, and communicate effectively with support teams.';
    final List<String> mistakes = topic.commonMistakes.isNotEmpty
        ? topic.commonMistakes
        : <String>[
            'Waiting too long before raising a written request.',
            'Discarding order confirmations, packaging, or payment receipts.',
          ];
    final List<String> sources = topic.sourceReferences.isNotEmpty
        ? topic.sourceReferences
        : <String>[
            'National Consumer Helpline (consumerhelpline.gov.in)',
            'RBI Consumer Education & Protection Guidelines (rbi.org.in)',
          ];
    final List<RefundTopic> relatedTopics = topic.relatedTopicIds.isNotEmpty
        ? topic.relatedTopicIds
              .map(controller.repository.getTopicById)
              .whereType<RefundTopic>()
              .toList()
        : controller.topics
              .where((RefundTopic t) => t.id != topic.id)
              .take(2)
              .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(topic.category),
        actions: [
          IconButton(
            tooltip: isBookmarked ? 'Remove bookmark' : 'Bookmark topic',
            onPressed: () => controller.toggleBookmark(topic.id),
            icon: Icon(
              isBookmarked ? Icons.bookmark : Icons.bookmark_outline,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppConstants.maxContentWidth,
            ),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              children: [
                Text(
                  topic.title,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    Chip(label: Text('${topic.readMinutes} min read')),
                    Chip(label: Text('Updated ${topic.lastUpdated}')),
                  ],
                ),
                const SizedBox(height: 16),
                const SectionHeader(title: 'Introduction'),
                const SizedBox(height: 6),
                Text(topic.summary, style: Theme.of(context).textTheme.bodyLarge),
                const SizedBox(height: 16),
                RefundiaCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SectionHeader(title: 'Simple Explanation'),
                      const SizedBox(height: 6),
                      Text(
                        explanation,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 14),
                      const SectionHeader(title: 'Why It Matters'),
                      const SizedBox(height: 6),
                      Text(
                        whyItMatters,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const SectionHeader(title: 'Step-by-Step Guidance'),
                const SizedBox(height: 8),
                ...topic.keyPoints.asMap().entries.map(
                  (MapEntry<int, String> entry) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: RefundiaCard(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 12,
                            backgroundColor: scheme.primaryContainer,
                            child: Text(
                              '${entry.key + 1}',
                              style: Theme.of(context).textTheme.labelSmall
                                  ?.copyWith(
                                    color: scheme.onPrimaryContainer,
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(child: Text(entry.value)),
                        ],
                      ),
                    ),
                  ),
                ),
                if (topic.examples.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  const SectionHeader(title: 'Practical Example'),
                  const SizedBox(height: 8),
                  ...topic.examples.map(
                    (TopicExample example) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: RefundiaCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              example.title,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 6),
                            Text(example.scenario),
                            const SizedBox(height: 10),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.check_circle_outline,
                                  size: 18,
                                  color: semantic?.success ?? scheme.primary,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Do: ${example.recommendedAction}',
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.cancel_outlined,
                                  size: 18,
                                  color: scheme.error,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text('Avoid: ${example.avoidAction}'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                const SectionHeader(title: 'Common Mistakes'),
                const SizedBox(height: 8),
                RefundiaCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: mistakes
                        .map(
                          (String m) => Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.info_outline,
                                  size: 18,
                                  color: semantic?.warning ?? scheme.secondary,
                                ),
                                const SizedBox(width: 8),
                                Expanded(child: Text(m)),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
                if (topic.redFlags.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  const SectionHeader(title: 'Important Reminders'),
                  const SizedBox(height: 8),
                  RefundiaCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: topic.redFlags
                          .map(
                            (String r) => Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    Icons.warning_amber_rounded,
                                    size: 18,
                                    color: scheme.error,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(child: Text(r)),
                                ],
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ],
                if (relatedTopics.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  const SectionHeader(title: 'Related Topics'),
                  const SizedBox(height: 8),
                  ...relatedTopics.map(
                    (RefundTopic rel) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: RefundiaCard(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        onTap: () {
                          controller.markTopicViewed(rel.id);
                          Navigator.of(context).pushReplacementNamed(
                            AppRoutes.topicDetail,
                            arguments: rel.id,
                          );
                        },
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                rel.title,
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
                const SizedBox(height: 16),
                const SectionHeader(title: 'Source References'),
                const SizedBox(height: 6),
                ...sources.map(
                  (String s) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      '• $s',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: () => controller.toggleTopicCompleted(topic.id),
                  icon: Icon(
                    isCompleted
                        ? Icons.check_circle
                        : Icons.check_circle_outline,
                  ),
                  label: Text(
                    isCompleted ? 'Completed' : 'Mark as Completed',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
