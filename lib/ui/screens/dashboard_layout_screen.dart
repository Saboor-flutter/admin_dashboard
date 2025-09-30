import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../states/side_drawer_state.dart';
import '../widgets/side_drawer.dart';

class DashboardLayout extends ConsumerWidget {
  final Widget child;

  const DashboardLayout({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sideDrawerState = ref.watch(sideDrawerProvider);
    final sideDrawerNotifier = ref.read(sideDrawerProvider.notifier);

    return Scaffold(
      body: Row(
        children: [
   
          const SideDrawer(),
          
          
          Expanded(
            child: Column(
              children: [
             
                _buildTopAppBar(context, sideDrawerState, sideDrawerNotifier),
                
              
                Expanded(
                  child: Container(
                    color: Theme.of(context).colorScheme.surfaceContainerLowest,
                    child: child,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopAppBar(
    BuildContext context,
    SideDrawerState state,
    SideDrawerNotifier notifier,
  ) {
    return Container(
      height: 64.h,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).dividerColor,
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Menu Button
          IconButton(
            onPressed: notifier.toggleDrawer,
            icon: Icon(
              state.isOpen ? Icons.menu_open : Icons.menu,
            ),
            tooltip: state.isOpen ? 'Close Sidebar' : 'Open Sidebar',
            constraints: BoxConstraints(minWidth: 48.w, minHeight: 48.h),
          ),
          
          SizedBox(width: 16.w),
          
          // Page Title
          Expanded(
            child: Text(
              _getPageTitle(state.selectedRoute),
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.onSurface,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          
          // Right side actions
          Row(
            children: [
              // Search Button
              IconButton(
                onPressed: () {
                  // TODO: Implement search functionality
                },
                icon: const Icon(Icons.search),
                tooltip: 'Search',
                constraints: BoxConstraints(minWidth: 48.w, minHeight: 48.h),
              ),
              
              // Notifications Button
              IconButton(
                onPressed: () {
                  // TODO: Implement notifications
                },
                icon: const Icon(Icons.notifications_outlined),
                tooltip: 'Notifications',
                constraints: BoxConstraints(minWidth: 48.w, minHeight: 48.h),
              ),
              
              // Profile Button
              IconButton(
                onPressed: () {
                  // TODO: Navigate to profile
                },
                icon: CircleAvatar(
                  radius: 16.r,
                  backgroundColor: Colors.blue,
                  child: Text(
                    'U',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                tooltip: 'Profile',
                constraints: BoxConstraints(minWidth: 48.w, minHeight: 48.h),
              ),
              
              SizedBox(width: 16.w),
            ],
          ),
        ],
      ),
    );
  }

  String _getPageTitle(String route) {
    switch (route) {
      case '/dashboard':
        return 'Dashboard';
      case '/analytics':
        return 'Analytics';
      case '/users':
        return 'Users';
      case '/settings':
        return 'Settings';
      case '/profile':
        return 'Profile';
      default:
        return 'Dashboard';
    }
  }
}
