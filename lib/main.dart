import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'core/theme/app_theme.dart';
import 'providers/theme_provider.dart';
import 'features/splash/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Google Mobile Ads SDK
  await MobileAds.instance.initialize();

  // Configure test device IDs for physical device testing
  final RequestConfiguration configuration = RequestConfiguration(
    testDeviceIds: <String>['AE9AD5699443FE68CE345D28F8C9FA5A'],
  );
  await MobileAds.instance.updateRequestConfiguration(configuration);

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
  );
  runApp(const ProviderScope(child: AiEducationApp()));
}

class AiEducationApp extends ConsumerWidget {
  const AiEducationApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);

    ThemeMode flutterThemeMode;
    switch (themeMode) {
      case AppThemeMode.light:
        flutterThemeMode = ThemeMode.light;
      case AppThemeMode.dark:
        flutterThemeMode = ThemeMode.dark;
      case AppThemeMode.system:
        flutterThemeMode = ThemeMode.system;
    }

    return MaterialApp(
      title: 'AI Education',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: flutterThemeMode,
      home: const SplashScreen(),
    );
  }
}
