/// Stub model for a refund checklist step (completed in Milestone M1).
class ChecklistItem {
  const ChecklistItem({
    required this.id,
    required this.phase,
    required this.title,
    required this.detail,
    required this.order,
  });

  final String id;
  final String phase;
  final String title;
  final String detail;
  final int order;
}
