import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/routing/app_router.dart';
import '../../data/models/faq_item.dart';
import '../../state/app_controller.dart';
import '../../state/app_scope.dart';
import '../../widgets/empty_state_view.dart';
import '../../widgets/refundia_card.dart';
import '../../widgets/search_input_field.dart';

/// Searchable, categorized offline FAQ module with expandable answers.
class FaqScreen extends StatefulWidget {
  const FaqScreen({super.key});

  @override
  State<FaqScreen> createState() => _FaqScreenState();
}

class _FaqScreenState extends State<FaqScreen> {
  String _query = '';
  String? _selectedCategory;

  @override
  Widget build(BuildContext context) {
    final AppController controller = AppScope.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final List<FaqItem> allFaqs = controller.repository.getFaqs();
    final List<String> categories = allFaqs
        .map((FaqItem f) => f.category)
        .toSet()
        .toList();

    final List<FaqItem> filtered = allFaqs.where((FaqItem faq) {
      if (_selectedCategory != null && faq.category != _selectedCategory) {
        return false;
      }
      final String q = _query.trim().toLowerCase();
      if (q.isEmpty) return true;
      return faq.question.toLowerCase().contains(q) ||
          faq.answer.toLowerCase().contains(q) ||
          faq.category.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Frequently Asked Questions')),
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
                  hintText: 'Search FAQs (e.g. UPI, duplicate, 1915)...',
                  onChanged: (String v) => setState(() => _query = v),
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
                        (String cat) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            label: Text(cat),
                            selected: _selectedCategory == cat,
                            onSelected: (_) => setState(() {
                              _selectedCategory =
                                  _selectedCategory == cat ? null : cat;
                            }),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                if (filtered.isEmpty)
                  const EmptyStateView(
                    icon: Icons.help_outline,
                    title: 'No matching FAQs',
                    message: 'Try another keyword or clear the category filter.',
                  )
                else
                  ...filtered.map(
                    (FaqItem faq) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: RefundiaCard(
                        padding: EdgeInsets.zero,
                        child: ExpansionTile(
                          title: Text(
                            faq.question,
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                          subtitle: Text(
                            faq.category,
                            style: Theme.of(context).textTheme.labelSmall
                                ?.copyWith(color: scheme.primary),
                          ),
                          childrenPadding: const EdgeInsets.fromLTRB(
                            16,
                            0,
                            16,
                            14,
                          ),
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(faq.answer),
                            ),
                            const SizedBox(height: 10),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Source: ${faq.sourceReference}',
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(color: scheme.onSurfaceVariant),
                              ),
                            ),
                            if (faq.relatedTopicId != null) ...[
                              const SizedBox(height: 8),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: TextButton.icon(
                                  onPressed: () {
                                    controller.markTopicViewed(
                                      faq.relatedTopicId!,
                                    );
                                    Navigator.of(context).pushNamed(
                                      AppRoutes.topicDetail,
                                      arguments: faq.relatedTopicId,
                                    );
                                  },
                                  icon: const Icon(Icons.menu_book_outlined,
                                      size: 18),
                                  label: const Text('Read Related Topic'),
                                ),
                              ),
                            ],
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
}
