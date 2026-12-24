import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/routing/app_router.dart';
import '../../data/models/refund_category.dart';
import '../../data/models/refund_topic.dart';
import '../../state/app_controller.dart';
import '../../state/app_scope.dart';
import '../../widgets/empty_state_view.dart';
import '../../widgets/refundia_card.dart';
import '../../widgets/search_input_field.dart';
import '../../widgets/section_header.dart';

/// M2 Learning Categories & Topics browser with search and category filtering.
class TopicsListScreen extends StatefulWidget {
  const TopicsListScreen({super.key});

  @override
  State<TopicsListScreen> createState() => _TopicsListScreenState();
}

class _TopicsListScreenState extends State<TopicsListScreen> {
  String? _selectedCategory;

  @override
  Widget build(BuildContext context) {
    final AppController controller = AppScope.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final List<RefundCategory> categories = controller.repository
        .getCategoriesMeta();
    final String query = controller.topicSearchQuery.trim().toLowerCase();

    final List<RefundCategory> visibleCategories = categories.where((
      RefundCategory category,
    ) {
      if (_selectedCategory != null && category.title != _selectedCategory) {
        return false;
      }
      if (query.isEmpty) return true;
      final bool matchesCategory =
          category.title.toLowerCase().contains(query) ||
          category.description.toLowerCase().contains(query);
      final bool matchesTopic = controller.repository
          .getTopicsForCategory(category.title)
          .any(
            (RefundTopic t) =>
                t.title.toLowerCase().contains(query) ||
                t.summary.toLowerCase().contains(query),
          );
      return matchesCategory || matchesTopic;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Learn')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppConstants.maxContentWidth,
            ),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                SearchInputField(
                  hintText: 'Search categories or refund topics...',
                  onChanged: controller.setTopicSearchQuery,
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 40,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: const Text('All'),
                          selected: _selectedCategory == null,
                          onSelected: (_) =>
                              setState(() => _selectedCategory = null),
                        ),
                      ),
                      ...categories.map(
                        (RefundCategory category) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            label: Text(category.title),
                            selected: _selectedCategory == category.title,
                            onSelected: (_) => setState(() {
                              _selectedCategory =
                                  _selectedCategory == category.title
                                  ? null
                                  : category.title;
                            }),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                SectionHeader(
                  title: _selectedCategory == null
                      ? 'Learning Categories (${visibleCategories.length})'
                      : _selectedCategory!,
                ),
                const SizedBox(height: 10),
                if (visibleCategories.isEmpty)
                  const EmptyStateView(
                    icon: Icons.search_off,
                    title: 'No matching categories',
                    message:
                        'Try a different keyword or clear the category filter.',
                  )
                else
                  ...visibleCategories.map((RefundCategory category) {
                    final List<RefundTopic> topics = controller.repository
                        .getTopicsForCategory(category.title)
                        .where((RefundTopic t) {
                          if (query.isEmpty) return true;
                          return t.title.toLowerCase().contains(query) ||
                              t.summary.toLowerCase().contains(query) ||
                              category.title.toLowerCase().contains(query);
                        })
                        .toList();

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: RefundiaCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: scheme.primaryContainer,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    _iconForName(category.iconName),
                                    color: scheme.onPrimaryContainer,
                                    size: 22,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        category.title,
                                        style: Theme.of(
                                          context,
                                        ).textTheme.titleMedium,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        category.description,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              color: scheme.onSurfaceVariant,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: scheme.secondaryContainer,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    '${topics.length} ${topics.length == 1 ? 'topic' : 'topics'}',
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(
                                          color: scheme.onSecondaryContainer,
                                          fontWeight: FontWeight.w600,
                                        ),
                                  ),
                                ),
                              ],
                            ),
                            if (topics.isNotEmpty) ...[
                              const SizedBox(height: 12),
                              const Divider(height: 1),
                              const SizedBox(height: 8),
                              ...topics.map((RefundTopic topic) {
                                final bool completed = controller
                                    .progress
                                    .completedTopicIds
                                    .contains(topic.id);
                                final bool bookmarked = controller
                                    .progress
                                    .bookmarkedTopicIds
                                    .contains(topic.id);
                                return ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  dense: true,
                                  leading: Icon(
                                    completed
                                        ? Icons.check_circle
                                        : Icons.article_outlined,
                                    color: completed
                                        ? scheme.primary
                                        : scheme.onSurfaceVariant,
                                    size: 20,
                                  ),
                                  title: Text(
                                    topic.title,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(fontWeight: FontWeight.w600),
                                  ),
                                  subtitle: Text(
                                    '${topic.readMinutes} min read',
                                    style: Theme.of(context).textTheme.bodySmall
                                        ?.copyWith(
                                          color: scheme.onSurfaceVariant,
                                        ),
                                  ),
                                  trailing: IconButton(
                                    tooltip: bookmarked
                                        ? 'Remove bookmark'
                                        : 'Bookmark topic',
                                    onPressed: () =>
                                        controller.toggleBookmark(topic.id),
                                    icon: Icon(
                                      bookmarked
                                          ? Icons.bookmark
                                          : Icons.bookmark_outline,
                                      size: 20,
                                    ),
                                  ),
                                  onTap: () {
                                    controller.markTopicViewed(topic.id);
                                    Navigator.of(context).pushNamed(
                                      AppRoutes.topicDetail,
                                      arguments: topic.id,
                                    );
                                  },
                                );
                              }),
                            ],
                          ],
                        ),
                      ),
                    );
                  }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  IconData _iconForName(String name) {
    return switch (name) {
      'school' => Icons.school_outlined,
      'shopping_cart' => Icons.shopping_cart_outlined,
      'assignment_return' => Icons.assignment_return_outlined,
      'qr_code_2' => Icons.qr_code_2,
      'account_balance_wallet' => Icons.account_balance_wallet_outlined,
      'account_balance' => Icons.account_balance_outlined,
      'autorenew' => Icons.autorenew,
      'flight_takeoff' => Icons.flight_takeoff_outlined,
      'verified_user' => Icons.verified_user_outlined,
      'gavel' => Icons.gavel_outlined,
      _ => Icons.menu_book_outlined,
    };
  }
}
