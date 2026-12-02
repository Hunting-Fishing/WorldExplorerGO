import 'package:flutter/material.dart';
import 'screens/map_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/collection_screen.dart';
import 'screens/quests_screen.dart';
import 'screens/achievements_screen.dart';
import 'screens/guilds_screen.dart';
import 'screens/settings_screen.dart';

void main() {
  runApp(const WorldExplorerApp());
}

class WorldExplorerApp extends StatelessWidget {
  const WorldExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WorldExplorerGO',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5A9AA3)),
        useMaterial3: true,
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  static const List<Widget> _screens = [
    MapScreen(),
    DashboardScreen(),
    CollectionScreen(),
    QuestsScreen(),
    AchievementsScreen(),
    GuildsScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.map), label: 'Map'),
          NavigationDestination(icon: Icon(Icons.dashboard), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.collections), label: 'Collection'),
          NavigationDestination(icon: Icon(Icons.flag), label: 'Quests'),
          NavigationDestination(icon: Icon(Icons.emoji_events), label: 'Badges'),
          NavigationDestination(icon: Icon(Icons.group), label: 'Guilds'),
          NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}
