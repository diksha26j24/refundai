import 'package:material_ui/material_ui.dart';

import '../../state/app_scope.dart';
import '../home/home_screen.dart';
import '../quiz/quiz_hub_screen.dart';
import '../reference/reference_hub_screen.dart';
import '../settings/settings_screen.dart';
import '../topics/topics_list_screen.dart';

/// Root 5-destination responsive shell (NavigationBar on mobile, NavigationRail on tablet/web).
class AppShell extends StatelessWidget {
  const AppShell({super.key});

  static const List<Widget> _screens = <Widget>[
    HomeScreen(),
    TopicsListScreen(),
    QuizHubScreen(),
    ReferenceHubScreen(),
    SettingsScreen(),
  ];

  static const List<NavigationDestination> _destinations =
      <NavigationDestination>[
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
        NavigationDestination(
          icon: Icon(Icons.settings_outlined),
          selectedIcon: Icon(Icons.settings),
          label: 'Settings',
        ),
      ];

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final int selectedIndex = controller.selectedTabIndex.clamp(
      0,
      _screens.length - 1,
    );

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool isWide = constraints.maxWidth >= 720;
        final Widget content = IndexedStack(
          index: selectedIndex,
          children: _screens,
        );

        if (isWide) {
          return Scaffold(
            body: Row(
              children: [
                NavigationRail(
                  selectedIndex: selectedIndex,
                  onDestinationSelected: controller.selectTab,
                  labelType: NavigationRailLabelType.all,
                  destinations: _destinations
                      .map(
                        (NavigationDestination d) => NavigationRailDestination(
                          icon: d.icon,
                          selectedIcon: d.selectedIcon,
                          label: Text(d.label),
                        ),
                      )
                      .toList(growable: false),
                ),
                const VerticalDivider(width: 1),
                Expanded(child: content),
              ],
            ),
          );
        }

        return Scaffold(
          body: content,
          bottomNavigationBar: NavigationBar(
            selectedIndex: selectedIndex,
            onDestinationSelected: controller.selectTab,
            destinations: _destinations,
          ),
        );
      },
    );
  }
}
