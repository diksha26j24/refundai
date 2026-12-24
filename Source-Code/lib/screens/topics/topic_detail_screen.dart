import 'package:material_ui/material_ui.dart';

/// Topic detail stub (implemented in Milestone M2).
class TopicDetailScreen extends StatelessWidget {
  const TopicDetailScreen({super.key, required this.topicId});

  final String topicId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Topic Detail')),
      body: Center(
        child: Text('Topic detail placeholder: $topicId (Milestone M2).'),
      ),
    );
  }
}
