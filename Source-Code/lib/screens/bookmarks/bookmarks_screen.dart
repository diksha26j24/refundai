import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/routing/app_router.dart';
import '../../data/models/refund_topic.dart';
import '../../state/app_controller.dart';
import '../../state/app_scope.dart';
import '../../widgets/empty_state_view.dart';
import '../../widgets/refundia_card.dart';
import '../../widgets/section_header.dart';

/// Displays locally persisted bookmarked topics and recently viewed topics.
class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppController controller = AppScope.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;

    final List<RefundTopic> savedTopics = controller.topics
        .where(
          (RefundTopic t) =>
              controller.progress.bookmarkedTopicIds.contains(t.id),
        )
        .toList();
    final List<RefundTopic> recentTopics = controller.recentlyViewedTopics;

    return Scaffold(
      appBar: AppBar(title: const Text('Bookmarks & Recent')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppConstants.maxContentWidth,
            ),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                SectionHeader(title: 'Saved Topics (${savedTopics.length})'),
                const SizedBox(height: 10),
                if (savedTopics.isEmpty)
                  const RefundiaCard(
                    child: EmptyStateView(
                      icon: Icons.bookmark_border,
                      title: 'No saved topics yet',
                      message:
                          'Tap the bookmark icon on any topic to save it for '
                          'quick offline reading.',
                    ),
                  )
                else
                  ...savedTopics.map(
                    (RefundTopic topic) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: RefundiaCard(
                        onTap: () => _openTopic(context, controller, topic),
                        child: Row(
                          children: [
                            Icon(Icons.bookmark, color: scheme.primary),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    topic.title,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleMedium,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${topic.category} • ${topic.readMinutes} min read',
                                    style: Theme.of(context).textTheme.bodySmall
                                        ?.copyWith(
                                          color: scheme.onSurfaceVariant,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              tooltip: 'Remove bookmark',
                              onPressed: () =>
                                  controller.toggleBookmark(topic.id),
                              icon: const Icon(Icons.delete_outline),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: 20),
                SectionHeader(
                  title: 'Recently Viewed (${recentTopics.length})',
                ),
                const SizedBox(height: 10),
                if (recentTopics.isEmpty)
                  const RefundiaCard(
                    child: EmptyStateView(
                      icon: Icons.history,
                      title: 'No recently viewed topics',
                      message:
                          'Topics you open will appear here automatically.',
                    ),
                  )
                else
                  ...recentTopics.map(
                    (RefundTopic topic) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: RefundiaCard(
                        onTap: () => _openTopic(context, controller, topic),
                        child: Row(
                          children: [
                            Icon(Icons.history, color: scheme.primary),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    topic.title,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleMedium,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    topic.category,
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
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _openTopic(
    BuildContext context,
    AppController controller,
    RefundTopic topic,
  ) {
    controller.markTopicViewed(topic.id);
    Navigator.of(context).pushNamed(AppRoutes.topicDetail, arguments: topic.id);
  }
}
