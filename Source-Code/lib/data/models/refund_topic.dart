import 'topic_example.dart';

/// Stub model for a refund awareness topic guide (completed in Milestone M1).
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
}
