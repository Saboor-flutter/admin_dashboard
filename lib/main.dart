import 'package:dashboard/app_init.dart';
import 'package:dashboard/utils/screen_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'services/locator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeServices();
  setUrlStrategy(PathUrlStrategy());
  runApp(
    ProviderScope(
      child: ScreenUtilInit(
        designSize: getDesignSize(),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return const AppInit();
        },
      ),
    ),
  );
}
