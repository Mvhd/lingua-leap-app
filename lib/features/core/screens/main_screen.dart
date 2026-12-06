import 'package:flutter/material.dart';
import 'package:lingua_leap/features/core/screens/home_screen.dart';
import 'package:lingua_leap/features/core/screens/profile_screen.dart';
import 'package:lingua_leap/l10n/app_localizations.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import '../../groups/services/groups/screens/groups_screen.dart';
import 'package:lingua_leap/services/notification_service.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // List of the pages to be displayed
  final List<Widget> _pages = const <Widget>[
    HomeScreen(),
    GroupsScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  bool _notificationsInitialized = false;

  @override
  void initState() {
    super.initState();
    if (!_notificationsInitialized) {
      NotificationService().initialize();
      _notificationsInitialized = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: const Icon(Icons.home),
            label: l10n.home,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.group),
            label: l10n.groups,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person),
            label: l10n.profile,
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        backgroundColor: Theme.of(context).colorScheme.surface,
        selectedItemColor: ShadTheme.of(context).colorScheme.primary,
        unselectedItemColor: Colors.grey,
      ),
    );
  }
}