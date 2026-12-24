/// Stub model for a copy-ready refund request template (completed in Milestone M1).
class MessageTemplate {
  const MessageTemplate({
    required this.id,
    required this.title,
    required this.scenario,
    required this.subject,
    required this.body,
  });

  final String id;
  final String title;
  final String scenario;
  final String subject;
  final String body;
}
