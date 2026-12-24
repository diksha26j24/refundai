import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/routing/app_router.dart';
import '../../data/services/global_search_service.dart';
import '../../state/app_controller.dart';
import '../../state/app_scope.dart';
import '../../widgets/empty_state_view.dart';
import '../../widgets/refundia_card.dart';
import '../../widgets/section_header.dart';

/// Offline global search screen across categories, topics, FAQs, terms, and references.
class GlobalSearchScreen extends StatefulWidget {
  const GlobalSearchScreen({super.key});

  @override
  State<GlobalSearchScreen> createState() => _GlobalSearchScreenState();
}

class _GlobalSearchScreenState extends State<GlobalSearchScreen> {
  final TextEditingController _textController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _applyQuery(String value, {bool saveRecent = false}) {
    setState(() {
      _query = value;
      if (_textController.text != value) {
        _textController.text = value;
        _textController.selection = TextSelection.collapsed(
          offset: value.length,
        );
      }
    });
    if (saveRecent && value.trim().isNotEmpty) {
      AppScope.of(context).addRecentSearch(value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppController controller = AppScope.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final List<SearchResultItem> results = GlobalSearchService.search(
      controller.repository,
      _query,
    );
    final List<String> recentSearches = controller.progress.recentSearches;

    return Scaffold(
      appBar: AppBar(title: const Text('Global Search')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppConstants.maxContentWidth,
            ),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                TextField(
                  controller: _textController,
                  autofocus: true,
                  textInputAction: TextInputAction.search,
                  onChanged: (String value) => _applyQuery(value),
                  onSubmitted: (String value) =>
                      _applyQuery(value, saveRecent: true),
                  decoration: InputDecoration(
                    hintText: 'Search categories, topics, FAQs, terms...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Clear search',
                            onPressed: () => _applyQuery(''),
                            icon: const Icon(Icons.clear),
                          ),
                  ),
                ),
                const SizedBox(height: 16),
                if (_query.trim().isEmpty) ...[
                  const SectionHeader(title: 'Search Suggestions'),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: GlobalSearchService.suggestions
                        .map(
                          (String term) => ActionChip(
                            label: Text(term),
                            onPressed: () =>
                                _applyQuery(term, saveRecent: true),
                          ),
                        )
                        .toList(),
                  ),
                  if (recentSearches.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        const Expanded(
                          child: SectionHeader(title: 'Recent Searches'),
                        ),
                        TextButton(
                          onPressed: controller.clearRecentSearches,
                          child: const Text('Clear'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ...recentSearches.map(
                      (String q) => ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.history),
                        title: Text(q),
                        onTap: () => _applyQuery(q, saveRecent: true),
                      ),
                    ),
                  ],
                ] else if (results.isEmpty) ...[
                  const EmptyStateView(
                    icon: Icons.search_off,
                    title: 'No matching results',
                    message:
                        'Try a different keyword such as UPI, COD, damaged, or 1915.',
                  ),
                ] else ...[
                  SectionHeader(title: 'Results (${results.length})'),
                  const SizedBox(height: 10),
                  ...results.map(
                    (SearchResultItem item) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: RefundiaCard(
                        onTap: () {
                          controller.addRecentSearch(_query);
                          _openResult(context, controller, item);
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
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
                                item.type.label,
                                style: Theme.of(context).textTheme.labelSmall
                                    ?.copyWith(
                                      color: scheme.onSecondaryContainer,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              item.title,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item.subtitle,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: scheme.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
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

  void _openResult(
    BuildContext context,
    AppController controller,
    SearchResultItem item,
  ) {
    switch (item.type) {
      case SearchResultType.topic:
        if (item.targetTopicId != null) {
          controller.markTopicViewed(item.targetTopicId!);
          Navigator.of(context).pushNamed(
            AppRoutes.topicDetail,
            arguments: item.targetTopicId,
          );
        }
      case SearchResultType.category:
        controller.setTopicSearchQuery(item.title);
        controller.selectTab(1);
        Navigator.of(context).pop();
      case SearchResultType.faq:
      case SearchResultType.reference:
        controller.selectTab(3);
        Navigator.of(context).pop();
      case SearchResultType.terminology:
        Navigator.of(context).pushNamed(AppRoutes.glossary);
    }
  }
}
