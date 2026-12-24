import '../models/checklist_item.dart';
import '../models/glossary_term.dart';
import '../models/message_template.dart';
import '../models/quiz_question.dart';
import '../models/refund_tip.dart';
import '../models/refund_topic.dart';
import '../seed/checklist_seed.dart';
import '../seed/glossary_seed.dart';
import '../seed/quiz_seed.dart';
import '../seed/templates_seed.dart';
import '../seed/tips_seed.dart';
import '../seed/topics_seed.dart';

/// Read-only bundled content repository (expanded in Milestone M1).
class RefundiaRepository {
  const RefundiaRepository();

  List<RefundTopic> getTopics() => kTopicsSeed;
  List<RefundTip> getTips() => kTipsSeed;
  List<QuizQuestion> getQuizQuestions() => kQuizSeed;
  List<ChecklistItem> getChecklistItems() => kChecklistSeed;
  List<GlossaryTerm> getGlossaryTerms() => kGlossarySeed;
  List<MessageTemplate> getMessageTemplates() => kTemplatesSeed;
}
