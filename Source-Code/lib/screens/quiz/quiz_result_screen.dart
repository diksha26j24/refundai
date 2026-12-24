import 'package:material_ui/material_ui.dart';

/// Quiz result stub (implemented in Milestone M3).
class QuizResultScreen extends StatelessWidget {
  const QuizResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Result')),
      body: const Center(
        child: Text('Quiz result placeholder (Milestone M3).'),
      ),
    );
  }
}
