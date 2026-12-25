import 'package:flutter/material.dart';

/// Holds the active [ThemeMode] for the app without external dependencies.
class ThemeController {
  ThemeController._();

  static final ValueNotifier<ThemeMode> mode = ValueNotifier(ThemeMode.system);

  static void setMode(ThemeMode next) {
    if (mode.value != next) {
      mode.value = next;
    }
  }
}
