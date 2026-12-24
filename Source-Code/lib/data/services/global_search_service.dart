import '../models/checklist_item.dart';
import '../models/faq_item.dart';
import '../models/glossary_term.dart';
import '../models/message_template.dart';
import '../models/refund_category.dart';
import '../models/refund_topic.dart';
import '../repositories/refundia_repository.dart';

/// Kind of content matched by [GlobalSearchService].
enum SearchResultType {
  category('Category'),
  topic('Topic'),
  faq('FAQ'),
  terminology('Terminology'),
  reference('Reference');

  const SearchResultType(this.label);
  final String label;
}

/// Unified offline search result item.
class SearchResultItem {
  const SearchResultItem({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
    this.targetTopicId,
  });

  final String id;
  final SearchResultType type;
  final String title;
  final String subtitle;
  final String? targetTopicId;
}

/// Offline, case-insensitive search engine across all Refundia content.
abstract final class GlobalSearchService {
  static const List<String> suggestions = <String>[
    'UPI',
    'Chargeback',
    'Damaged',
    'COD',
    'Subscription',
    '1915',
  ];

  static List<SearchResultItem> search(
    RefundiaRepository repository,
    String rawQuery,
  ) {
    final String query = rawQuery.trim().toLowerCase();
    if (query.isEmpty) return const <SearchResultItem>[];

    final List<SearchResultItem> results = <SearchResultItem>[];

    for (final RefundCategory cat in repository.getCategoriesMeta()) {
      if (cat.title.toLowerCase().contains(query) ||
          cat.description.toLowerCase().contains(query)) {
        results.add(
          SearchResultItem(
            id: cat.id,
            type: SearchResultType.category,
            title: cat.title,
            subtitle: cat.description,
          ),
        );
      }
    }

    for (final RefundTopic topic in repository.getTopics()) {
      if (topic.title.toLowerCase().contains(query) ||
          topic.summary.toLowerCase().contains(query) ||
          topic.category.toLowerCase().contains(query)) {
        results.add(
          SearchResultItem(
            id: topic.id,
            type: SearchResultType.topic,
            title: topic.title,
            subtitle: '${topic.category} • ${topic.summary}',
            targetTopicId: topic.id,
          ),
        );
      }
    }

    for (final FaqItem faq in repository.getFaqs()) {
      if (faq.question.toLowerCase().contains(query) ||
          faq.answer.toLowerCase().contains(query) ||
          faq.category.toLowerCase().contains(query)) {
        results.add(
          SearchResultItem(
            id: faq.id,
            type: SearchResultType.faq,
            title: faq.question,
            subtitle: faq.answer,
          ),
        );
      }
    }

    for (final GlossaryTerm term in repository.getGlossaryTerms()) {
      if (term.term.toLowerCase().contains(query) ||
          term.definition.toLowerCase().contains(query)) {
        results.add(
          SearchResultItem(
            id: term.id,
            type: SearchResultType.terminology,
            title: term.term,
            subtitle: term.definition,
          ),
        );
      }
    }

    for (final ChecklistItem item in repository.getChecklistItems()) {
      if (item.title.toLowerCase().contains(query) ||
          item.detail.toLowerCase().contains(query)) {
        results.add(
          SearchResultItem(
            id: item.id,
            type: SearchResultType.reference,
            title: item.title,
            subtitle: item.detail,
          ),
        );
      }
    }

    for (final MessageTemplate tpl in repository.getMessageTemplates()) {
      if (tpl.title.toLowerCase().contains(query) ||
          tpl.scenario.toLowerCase().contains(query)) {
        results.add(
          SearchResultItem(
            id: tpl.id,
            type: SearchResultType.reference,
            title: tpl.title,
            subtitle: tpl.scenario,
          ),
        );
      }
    }

    return results;
  }
}
