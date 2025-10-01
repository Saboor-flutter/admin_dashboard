import 'package:dashboard/go_routes.dart';

import 'package:dashboard/ui/themes/app_theme.dart';
import 'package:dashboard/ui/themes/notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final themeProvider = ChangeNotifierProvider((_) => ThemeNotifier());

class AppInit extends ConsumerWidget {
  const AppInit({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);

    final ThemeMode themeMode = ref.watch(themeProvider).themeMode;
    return MaterialApp.router(
      title: 'Dashboard',
      themeMode: themeMode,
      theme: AppTheme.lightTheme,
      // darkTheme: AppTheme.darkTheme,
      // themeMode: ThemeMode.system,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
