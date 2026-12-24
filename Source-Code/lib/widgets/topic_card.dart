import 'package:material_ui/material_ui.dart';

/// Reusable topic card stub (implemented in Milestone M2).
class TopicCard extends StatelessWidget {
  const TopicCard({
    super.key,
    required this.title,
    required this.summary,
    this.onTap,
  });

  final String title;
  final String summary;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: Text(summary),
        onTap: onTap,
      ),
    );
  }
}
