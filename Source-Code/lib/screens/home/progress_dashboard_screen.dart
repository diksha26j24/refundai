import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/routing/app_router.dart';
import '../../state/app_controller.dart';
import '../../state/app_scope.dart';
import '../../widgets/app_dialogs.dart';
import '../../widgets/progress_summary_card.dart';
import '../../widgets/refundia_card.dart';
import '../../widgets/section_header.dart';

/// Learning Progress Dashboard computed strictly from real local user data.
class ProgressDashboardScreen extends StatelessWidget {
  const ProgressDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppController controller = AppScope.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final int completed = controller.completedTopicCount;
    final int total = controller.totalTopicCount;
    final int inProgress = controller.topicsInProgressCount;
    final int attempts = controller.quizAttemptCount;
    final int avgPct = (controller.quizAccuracy * 100).round();
    final int topicPct = (controller.topicCompletionRate * 100).round();

    return Scaffold(
      appBar: AppBar(title: const Text('Learning Progress')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppConstants.maxContentWidth,
            ),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
              children: [
                ProgressSummaryCard(
                  title: 'Topics Completed',
                  subtitle: '$completed of $total topics completed • $inProgress in progress',
                  progress: controller.topicCompletionRate,
                  trailingLabel: '$topicPct%',
                ),
                const SizedBox(height: 12),
                ProgressSummaryCard(
                  title: 'Average Quiz Score',
                  subtitle: attempts == 0
                      ? 'No quiz attempts recorded yet'
                      : '$attempts quiz ${attempts == 1 ? 'attempt' : 'attempts'} recorded',
                  progress: controller.quizAccuracy,
                  trailingLabel: '$avgPct%',
                ),
                const SizedBox(height: 20),
                const SectionHeader(title: 'Activity Summary'),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _MetricCard(
                        icon: Icons.pending_actions_outlined,
                        label: 'In Progress',
                        value: '$inProgress',
                        onTap: () => controller.selectTab(1),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _MetricCard(
                        icon: Icons.quiz_outlined,
                        label: 'Quiz Attempts',
                        value: '$attempts',
                        onTap: () => controller.selectTab(2),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _MetricCard(
                        icon: Icons.bookmark_outline,
                        label: 'Bookmarked',
                        value: '${controller.bookmarkedTopicCount}',
                        onTap: () => Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.bookmarks),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _MetricCard(
                        icon: Icons.history,
                        label: 'Recently Visited',
                        value: '${controller.recentlyViewedTopics.length}',
                        onTap: () => Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.bookmarks),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                OutlinedButton.icon(
                  onPressed: () async {
                    final bool confirmed = await AppDialogs.showConfirmDialog(
                      context,
                      title: 'Reset Learning Progress?',
                      message:
                          'This clears completed topics, bookmarks, checklist '
                          'items, and quiz history from this device.',
                      confirmLabel: 'Reset Progress',
                      isDestructive: true,
                    );
                    if (confirmed) {
                      await controller.resetProgress();
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Learning progress has been reset.'),
                        ),
                      );
                    }
                  },
                  icon: Icon(Icons.restart_alt, color: scheme.error),
                  label: Text(
                    'Reset Progress',
                    style: TextStyle(color: scheme.error),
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

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return RefundiaCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: scheme.primary, size: 22),
          const SizedBox(height: 10),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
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
