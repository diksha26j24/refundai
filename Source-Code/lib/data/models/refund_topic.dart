import 'topic_example.dart';

/// Domain model for an offline refund awareness topic guide.
class RefundTopic {
  const RefundTopic({
    required this.id,
    required this.title,
    required this.category,
    required this.summary,
    required this.readMinutes,
    required this.keyPoints,
    required this.examples,
    required this.redFlags,
    required this.iconName,
    this.simpleExplanation = '',
    this.whyItMatters = '',
    this.commonMistakes = const <String>[],
    this.relatedTopicIds = const <String>[],
    this.sourceReferences = const <String>[],
    this.lastUpdated = '2026-12-24',
  });

  final String id;
  final String title;
  final String category;
  final String summary;
  final int readMinutes;
  final List<String> keyPoints;
  final List<TopicExample> examples;
  final List<String> redFlags;
  final String iconName;
  final String simpleExplanation;
  final String whyItMatters;
  final List<String> commonMistakes;
  final List<String> relatedTopicIds;
  final List<String> sourceReferences;
  final String lastUpdated;
}
