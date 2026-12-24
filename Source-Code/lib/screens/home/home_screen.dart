import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/routing/app_router.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/refund_tip.dart';
import '../../data/models/refund_topic.dart';
import '../../state/app_controller.dart';
import '../../state/app_scope.dart';
import '../../widgets/progress_summary_card.dart';
import '../../widgets/quick_action_card.dart';
import '../../widgets/refundia_card.dart';
import '../../widgets/refundia_logo.dart';
import '../../widgets/search_input_field.dart';
import '../../widgets/section_header.dart';

/// M2 Home dashboard with search, progress, featured & recent topics, and shortcuts.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppController controller = AppScope.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final RefundiaColors? semantic = Theme.of(context).extension<RefundiaColors>();
    final RefundTip? featuredTip = controller.featuredTip;
    final RefundTopic? continueTopic = controller.continueLearningTopic;
    final List<RefundTopic> featuredTopics = controller.topics.take(3).toList();
    final List<RefundTopic> recentTopics = controller.recentlyViewedTopics;

    final int completed = controller.completedTopicCount;
    final int total = controller.totalTopicCount;
    final int percent = (controller.topicCompletionRate * 100).round();

    return Scaffold(
      appBar: AppBar(
        title: const RefundiaLogo(size: 30, showWordmark: true),
        actions: [
          IconButton(
            tooltip: 'Search',
            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.search),
            icon: const Icon(Icons.search),
          ),
          IconButton(
            tooltip: 'Bookmarks',
            onPressed: () =>
                Navigator.of(context).pushNamed(AppRoutes.bookmarks),
            icon: const Icon(Icons.bookmark_outline),
          ),
          IconButton(
            tooltip: 'Settings',
            onPressed: () =>
                Navigator.of(context).pushNamed(AppRoutes.settings),
            icon: const Icon(Icons.settings_outlined),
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
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                if (controller.errorMessage != null) ...[
                  _ErrorBanner(
                    message: controller.errorMessage!,
                    onDismiss: controller.clearError,
                  ),
                  const SizedBox(height: 16),
                ],
                _WelcomeBanner(scheme: scheme),
                const SizedBox(height: 16),
                SearchInputField(
                  hintText: 'Search refund topics, rights, or steps...',
                  onChanged: (String value) {
                    controller.setTopicSearchQuery(value);
                  },
                  onSubmitted: (String value) {
                    controller.setTopicSearchQuery(value);
                    controller.selectTab(1);
                  },
                ),
                const SizedBox(height: 16),
                InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => Navigator.of(
                    context,
                  ).pushNamed(AppRoutes.progressDashboard),
                  child: ProgressSummaryCard(
                    title: 'Learning Progress',
                    subtitle: '$completed of $total topics completed',
                    progress: controller.topicCompletionRate,
                    trailingLabel: '$percent%',
                  ),
                ),
                if (continueTopic != null) ...[
                  const SizedBox(height: 20),
                  const SectionHeader(title: 'Continue Learning'),
                  const SizedBox(height: 10),
                  RefundiaCard(
                    semanticLabel: 'Continue learning ${continueTopic.title}',
                    onTap: () => _openTopic(context, controller, continueTopic),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: scheme.primaryContainer,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.play_lesson_outlined,
                            color: scheme.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                continueTopic.title,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${continueTopic.category} • ${continueTopic.readMinutes} min read',
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(color: scheme.onSurfaceVariant),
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
                ],
                const SizedBox(height: 20),
                Row(
                  children: [
                    const Expanded(
                      child: SectionHeader(title: 'Featured Learning Topics'),
                    ),
                    TextButton(
                      onPressed: () => controller.selectTab(1),
                      child: const Text('See all'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ...featuredTopics.map(
                  (RefundTopic topic) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: RefundiaCard(
                      semanticLabel: 'Open topic ${topic.title}',
                      onTap: () => _openTopic(context, controller, topic),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: scheme.secondaryContainer.withValues(
                                alpha: 0.65,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.menu_book_outlined,
                              color: scheme.onSecondaryContainer,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  topic.title,
                                  style: Theme.of(context).textTheme.titleMedium,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  topic.summary,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(color: scheme.onSurfaceVariant),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(
                            Icons.arrow_forward_ios,
                            size: 14,
                            color: scheme.onSurfaceVariant,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const SectionHeader(title: 'Quick Shortcuts'),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: QuickActionCard(
                        icon: Icons.quiz_outlined,
                        title: 'Concept Quiz',
                        subtitle: 'Test your knowledge',
                        accentColor: semantic?.warning ?? scheme.secondary,
                        onTap: () => controller.selectTab(2),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: QuickActionCard(
                        icon: Icons.fact_check_outlined,
                        title: 'Quick Reference',
                        subtitle: 'Checklist & templates',
                        onTap: () => controller.selectTab(3),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const SectionHeader(title: 'Recently Viewed Topics'),
                const SizedBox(height: 10),
                if (recentTopics.isEmpty)
                  RefundiaCard(
                    onTap: () => controller.selectTab(1),
                    child: Row(
                      children: [
                        Icon(Icons.history, color: scheme.onSurfaceVariant),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Topics you open will appear here for quick access.',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: scheme.onSurfaceVariant),
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  ...recentTopics.map(
                    (RefundTopic topic) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: RefundiaCard(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        onTap: () => _openTopic(context, controller, topic),
                        child: Row(
                          children: [
                            Icon(
                              Icons.history,
                              size: 18,
                              color: scheme.primary,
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
                if (featuredTip != null) ...[
                  const SizedBox(height: 20),
                  const SectionHeader(title: 'Daily Refund Awareness Tip'),
                  const SizedBox(height: 10),
                  RefundiaCard(
                    onTap: () => controller.selectTab(3),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.lightbulb_outline,
                              color: semantic?.warning ?? scheme.secondary,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: scheme.secondaryContainer,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                featuredTip.category,
                                style: Theme.of(context).textTheme.labelSmall
                                    ?.copyWith(
                                      color: scheme.onSecondaryContainer,
                                    ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          featuredTip.title,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          featuredTip.body,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: scheme.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),
                ],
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

class _WelcomeBanner extends StatelessWidget {
  const _WelcomeBanner({required this.scheme});

  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: scheme.primaryContainer.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: scheme.primary.withValues(alpha: 0.22)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Welcome to Refundia',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 4),
          Text(
            AppConstants.appTagline,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message, required this.onDismiss});

  final String message;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.errorContainer,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: scheme.onErrorContainer),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: scheme.onErrorContainer,
                ),
              ),
            ),
            IconButton(
              tooltip: 'Dismiss',
              onPressed: onDismiss,
              icon: Icon(Icons.close, color: scheme.onErrorContainer, size: 18),
            ),
          ],
        ),
      ),
    );
  }
}
