import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../router/routes_name.dart';
import '../../utils/extensions.dart';

class ScaffoldWithBottomNavbar extends StatelessWidget {
  const ScaffoldWithBottomNavbar({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) => _onItemTapped(index, context),
        currentIndex: _calculateSelectedIndex(context),
        unselectedFontSize: 14,
        unselectedLabelStyle: TextStyle(
          color: context.colorScheme.onSurface,
          fontWeight: .w400,
        ),
        unselectedItemColor: context.colorScheme.onSurface,
        unselectedIconTheme: IconThemeData(
          color: context.colorScheme.onSurface,
        ),
        selectedFontSize: 14,
        selectedLabelStyle: TextStyle(
          color: context.colorScheme.primary,
          fontWeight: .w600,
        ),
        selectedItemColor: context.colorScheme.primary,
        selectedIconTheme: IconThemeData(color: context.colorScheme.primary),
        showUnselectedLabels: true,
        type: .fixed,
        backgroundColor: context.colorScheme.surfaceContainer,
        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          const BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_outline),
            label: 'Bookmark',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  int _calculateSelectedIndex(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;

    if (path.startsWith('/${Routes.home}')) return 0;
    if (path.startsWith('/${Routes.bookmark}')) return 1;
    if (path.startsWith('/${Routes.profile}')) return 2;

    return 0;
  }

  void _onItemTapped(int index, BuildContext context) => switch (index) {
    0 => context.goNamed(Routes.home),
    1 => context.goNamed(Routes.bookmark),
    2 => context.goNamed(Routes.profile),
    _ => null,
  };
}
