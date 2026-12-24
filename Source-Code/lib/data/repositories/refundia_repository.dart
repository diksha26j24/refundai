import '../models/checklist_item.dart';
import '../models/faq_item.dart';
import '../models/glossary_term.dart';
import '../models/message_template.dart';
import '../models/quiz_question.dart';
import '../models/refund_category.dart';
import '../models/refund_tip.dart';
import '../models/refund_topic.dart';
import '../seed/categories_seed.dart';
import '../seed/checklist_seed.dart';
import '../seed/faqs_seed.dart';
import '../seed/glossary_seed.dart';
import '../seed/quiz_seed.dart';
import '../seed/templates_seed.dart';
import '../seed/tips_seed.dart';
import '../seed/topics_seed.dart';

/// Read-only bundled content repository for Refundia.
class RefundiaRepository {
  const RefundiaRepository({
    this._topics = kTopicsSeed,
    this._categories = kCategoriesSeed,
    this._tips = kTipsSeed,
    this._quizQuestions = kQuizSeed,
    this._checklistItems = kChecklistSeed,
    this._glossaryTerms = kGlossarySeed,
    this._messageTemplates = kTemplatesSeed,
    this._faqs = kFaqsSeed,
  });

  final List<RefundTopic> _topics;
  final List<RefundCategory> _categories;
  final List<RefundTip> _tips;
  final List<QuizQuestion> _quizQuestions;
  final List<ChecklistItem> _checklistItems;
  final List<GlossaryTerm> _glossaryTerms;
  final List<MessageTemplate> _messageTemplates;
  final List<FaqItem> _faqs;

  List<RefundTopic> getTopics() => List<RefundTopic>.unmodifiable(_topics);

  RefundTopic? getTopicById(String id) {
    for (final RefundTopic topic in _topics) {
      if (topic.id == id) return topic;
    }
    return null;
  }

  List<RefundCategory> getCategoriesMeta() =>
      List<RefundCategory>.unmodifiable(_categories);

  List<RefundTopic> getTopicsForCategory(String categoryTitle) {
    return _topics
        .where((RefundTopic topic) => topic.category == categoryTitle)
        .toList(growable: false);
  }

  List<String> getCategories() {
    final Set<String> categories = <String>{
      for (final RefundTopic topic in _topics) topic.category,
    };
    return categories.toList()..sort();
  }

  List<RefundTip> getTips() => List<RefundTip>.unmodifiable(_tips);

  RefundTip? getFeaturedTip() => _tips.isEmpty ? null : _tips.first;

  List<QuizQuestion> getQuizQuestions() =>
      List<QuizQuestion>.unmodifiable(_quizQuestions);

  List<QuizQuestion> getQuestionsForTopic(String topicId) {
    return _quizQuestions
        .where((QuizQuestion question) => question.topicId == topicId)
        .toList(growable: false);
  }

  List<ChecklistItem> getChecklistItems() =>
      List<ChecklistItem>.unmodifiable(_checklistItems);

  List<GlossaryTerm> getGlossaryTerms() =>
      List<GlossaryTerm>.unmodifiable(_glossaryTerms);

  List<MessageTemplate> getMessageTemplates() =>
      List<MessageTemplate>.unmodifiable(_messageTemplates);

  List<FaqItem> getFaqs() => List<FaqItem>.unmodifiable(_faqs);
}
