import 'package:material_ui/material_ui.dart';

/// Searchable glossary stub (implemented in Milestone M4).
class GlossaryScreen extends StatelessWidget {
  const GlossaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Glossary')),
      body: const Center(
        child: Text('Glossary placeholder (Milestone M4).'),
      ),
    );
  }
}
