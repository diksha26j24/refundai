import 'package:material_ui/material_ui.dart';

import '../../state/app_scope.dart';
import '../home/home_screen.dart';
import '../quiz/quiz_hub_screen.dart';
import '../reference/reference_hub_screen.dart';
import '../topics/topics_list_screen.dart';

/// Root 4-tab Material 3 NavigationBar shell synced with [AppController].
class AppShell extends StatelessWidget {
  const AppShell({super.key});

  static const List<Widget> _screens = <Widget>[
    HomeScreen(),
    TopicsListScreen(),
    QuizHubScreen(),
    ReferenceHubScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    return Scaffold(
      body: IndexedStack(
        index: controller.selectedTabIndex,
        children: _screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: controller.selectedTabIndex,
        onDestinationSelected: controller.selectTab,
        destinations: const <NavigationDestination>[
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Learn',
          ),
          NavigationDestination(
            icon: Icon(Icons.quiz_outlined),
            selectedIcon: Icon(Icons.quiz),
            label: 'Quiz',
          ),
          NavigationDestination(
            icon: Icon(Icons.fact_check_outlined),
            selectedIcon: Icon(Icons.fact_check),
            label: 'Reference',
          ),
        ],
      ),
    );
  }
}
