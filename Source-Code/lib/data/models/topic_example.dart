/// Stub model for a real-world "Do / Don't" topic scenario.
class TopicExample {
  const TopicExample({
    required this.title,
    required this.scenario,
    required this.recommendedAction,
    required this.avoidAction,
  });

  final String title;
  final String scenario;
  final String recommendedAction;
  final String avoidAction;
}
