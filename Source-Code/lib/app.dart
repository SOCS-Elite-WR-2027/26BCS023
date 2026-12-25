import 'package:flutter/material.dart';

import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';
import 'screens/home_screen.dart';
import 'screens/onboarding_screen.dart';

class DocuSimplifyApp extends StatefulWidget {
  const DocuSimplifyApp({super.key});

  @override
  State<DocuSimplifyApp> createState() => _DocuSimplifyAppState();
}

class _DocuSimplifyAppState extends State<DocuSimplifyApp> {
  bool _showOnboarding = true;

  void _completeOnboarding() {
    setState(() => _showOnboarding = false);
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.mode,
      builder: (context, themeMode, _) {
        return MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeMode,
          home: _showOnboarding
              ? OnboardingScreen(onComplete: _completeOnboarding)
              : const HomeScreen(),
        );
      },
    );
  }
}
