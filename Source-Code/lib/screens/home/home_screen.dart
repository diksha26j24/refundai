import 'package:material_ui/material_ui.dart';

/// Home dashboard stub (implemented in Milestone M1).
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Refundia')),
      body: const Center(
        child: Text('Home dashboard placeholder (Milestone M1).'),
      ),
    );
  }
}
