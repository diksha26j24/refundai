/// Domain model for a frequently asked refund awareness question.
class FaqItem {
  const FaqItem({
    required this.id,
    required this.question,
    required this.answer,
    required this.category,
    this.relatedTopicId,
    this.sourceReference = 'National Consumer Helpline (consumerhelpline.gov.in)',
  });

  final String id;
  final String question;
  final String answer;
  final String category;
  final String? relatedTopicId;
  final String sourceReference;
}
