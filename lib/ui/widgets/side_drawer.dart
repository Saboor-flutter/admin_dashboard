import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../states/side_drawer_state.dart';
import '../../go_routes.dart';

class SideDrawer extends ConsumerWidget {
  const SideDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sideDrawerState = ref.watch(sideDrawerProvider);
    final sideDrawerNotifier = ref.read(sideDrawerProvider.notifier);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: sideDrawerState.isOpen 
          ? (sideDrawerState.isExpanded ? 280.w : 80.w) 
          : 0,
      child: sideDrawerState.isOpen
          ? Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                border: Border(
                  right: BorderSide(
                    color: Theme.of(context).dividerColor,
                    width: 1,
                  ),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(2, 0),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildHeader(context, sideDrawerState, sideDrawerNotifier),
                  Expanded(
                    child: _buildNavigationItems(
                      context, 
                      sideDrawerState, 
                      sideDrawerNotifier,
                    ),
                  ),
                  _buildFooter(context, sideDrawerState, sideDrawerNotifier),
                ],
              ),
            )
          : const SizedBox.shrink(),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    SideDrawerState state,
    SideDrawerNotifier notifier,
  ) {
    return Container(
      padding: EdgeInsets.all(16.w),
      child: Row(
        children: [
          if (state.isExpanded) ...[
            Icon(
              Icons.dashboard,
              color: Theme.of(context).colorScheme.primary,
              size: 32.sp,
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                'Dashboard',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ] else ...[
            Expanded(
              child: Icon(
                Icons.dashboard,
                color: Theme.of(context).colorScheme.primary,
                size: 32.sp,
              ),
            ),
          ],
          IconButton(
            onPressed: notifier.toggleExpanded,
            icon: Icon(
              state.isExpanded ? Icons.chevron_left : Icons.chevron_right,
              size: 20.sp,
            ),
            tooltip: state.isExpanded ? 'Collapse' : 'Expand',
            constraints: BoxConstraints(minWidth: 32.w, minHeight: 32.h),
            padding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationItems(
    BuildContext context,
    SideDrawerState state,
    SideDrawerNotifier notifier,
  ) {
    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      itemCount: navigationItems.length,
      itemBuilder: (context, index) {
        final item = navigationItems[index];
        final isSelected = state.selectedRoute == item.route;

        return Container(
          margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
          child: Material(
            color: isSelected
                ? Theme.of(context).colorScheme.primaryContainer
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12.r),
            child: InkWell(
              borderRadius: BorderRadius.circular(12.r),
              onTap: () {
                notifier.setSelectedRoute(item.route);
                context.go(item.route);
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                child: Row(
                  children: [
                    if (state.isExpanded) ...[
                      Icon(
                        item.icon,
                        color: isSelected
                            ? Theme.of(context).colorScheme.onPrimaryContainer
                            : Theme.of(context).colorScheme.onSurface,
                        size: 24.sp,
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: Text(
                          item.label,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: isSelected
                                ? Theme.of(context).colorScheme.onPrimaryContainer
                                : Theme.of(context).colorScheme.onSurface,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ] else ...[
                      Expanded(
                        child: Center(
                          child: Icon(
                            item.icon,
                            color: isSelected
                                ? Theme.of(context).colorScheme.onPrimaryContainer
                                : Theme.of(context).colorScheme.onSurface,
                            size: 24.sp,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildFooter(
    BuildContext context,
    SideDrawerState state,
    SideDrawerNotifier notifier,
  ) {
    return Container(
      padding: EdgeInsets.all(16.w),
      child: Column(
        children: [
          const Divider(),
          SizedBox(height: 8.h),
          Row(
            children: [
              if (state.isExpanded) ...[
                CircleAvatar(
                  radius: 20.r,
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  child: Text(
                    'U',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onPrimary,
                      fontWeight: FontWeight.bold,
                      fontSize: 16.sp,
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'User Name',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        'user@example.com',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ] else ...[
                Expanded(
                  child: Center(
                    child: CircleAvatar(
                      radius: 20.r,
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      child: Text(
                        'U',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onPrimary,
                          fontWeight: FontWeight.bold,
                          fontSize: 16.sp,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
