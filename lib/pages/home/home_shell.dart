import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_gor/route/router.dart';
import 'package:go_router/go_router.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.child});
  final Widget child;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int lastIndex = 0;
  @override
  Widget build(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;
    final pathIndex = path == '/'
        ? 0
        : path.startsWith('/projects')
        ? 1
        : path.startsWith('/team')
        ? 2
        : path.startsWith('/settings')
        ? 3
        : 0;

    final startPos = pathIndex == lastIndex
        ? 0.0
        : pathIndex > lastIndex
        ? 1.0
        : -1.0;

    lastIndex = pathIndex;

    return Scaffold(
      key: ValueKey(pathIndex),
      body: widget.child.animate().slideX(
        begin: startPos,
        duration: 300.milliseconds,
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.blue,
        currentIndex: pathIndex,
        onTap: (index) {
          switch (index) {
            case 0:
              DashboardRoute().go(context);
              break;
            case 1:
              ProjectsRoute().go(context);
              break;
            case 2:
              TeamsRoute().go(context);
              break;
            case 3:
              SettingsRoute().go(context);
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, size: 20),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.folder),
            label: 'Projects',
            activeIcon: Icon(Icons.folder_open),
          ),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Teams'),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
