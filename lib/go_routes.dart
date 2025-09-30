import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'ui/screens/dashboard_screen.dart';
import 'ui/screens/analytics_screen.dart';
import 'ui/screens/users_screen.dart';
import 'ui/screens/settings_screen.dart';
import 'ui/screens/profile_screen.dart';
import 'ui/screens/dashboard_layout_screen.dart';

class NavigationItem {
  final String route;
  final String label;
  final IconData icon;
  final String? subRoute;

  const NavigationItem({
    required this.route,
    required this.label,
    required this.icon,
    this.subRoute,
  });
}


final List<NavigationItem> navigationItems = [
  const NavigationItem(
    route: '/dashboard',
    label: 'Dashboard',
    icon: Icons.dashboard,
  ),
  const NavigationItem(
    route: '/analytics',
    label: 'Analytics',
    icon: Icons.analytics,
  ),
  const NavigationItem(
    route: '/users',
    label: 'Users',
    icon: Icons.people,
  ),
  const NavigationItem(
    route: '/settings',
    label: 'Settings',
    icon: Icons.settings,
  ),
  const NavigationItem(
    route: '/profile',
    label: 'Profile',
    icon: Icons.person,
  ),
];


final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/dashboard',
    routerNeglect: true, 
    routes: [
      ShellRoute(
        builder: (BuildContext context, GoRouterState state, Widget child) {
          return DashboardLayout(child: child);
          
        },
        
        routes: [
          GoRoute(
            path: '/dashboard',
            name: 'dashboard',
            builder: (BuildContext context, GoRouterState state) {
              return const DashboardScreen();
            },
          ),
          GoRoute(
            path: '/analytics',
            name: 'analytics',
            builder: (BuildContext context, GoRouterState state) {
              return const AnalyticsScreen();
            },
          ),
          GoRoute(
            path: '/users',
            name: 'users',
            builder: (BuildContext context, GoRouterState state) {
              return const UsersScreen();
            },
          ),
          GoRoute(
            path: '/settings',
            name: 'settings',
            builder: (BuildContext context, GoRouterState state) {
              return const SettingsScreen();
            },
          ),
          GoRoute(
            path: '/profile',
            name: 'profile',
            builder: (BuildContext context, GoRouterState state) {
              return const ProfileScreen();
            },
          ),
        ],
      ),
    ],
  );
});
