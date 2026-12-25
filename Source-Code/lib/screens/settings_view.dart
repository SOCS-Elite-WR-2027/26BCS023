import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/theme_controller.dart';
import '../widgets/app_card.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(AppConstants.paddingMd),
      children: [
        Text(
          'Appearance',
          style: theme.textTheme.titleSmall,
        ),
        const SizedBox(height: AppConstants.paddingSm),
        AppCard(
          child: ValueListenableBuilder<ThemeMode>(
            valueListenable: ThemeController.mode,
            builder: (context, currentMode, _) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.palette_rounded,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'Theme Mode',
                        style: theme.textTheme.titleMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<ThemeMode>(
                      showSelectedIcon: false,
                      segments: const [
                        ButtonSegment(
                          value: ThemeMode.system,
                          label: Text('System'),
                          icon: Icon(Icons.brightness_auto_rounded, size: 18),
                        ),
                        ButtonSegment(
                          value: ThemeMode.light,
                          label: Text('Light'),
                          icon: Icon(Icons.light_mode_rounded, size: 18),
                        ),
                        ButtonSegment(
                          value: ThemeMode.dark,
                          label: Text('Dark'),
                          icon: Icon(Icons.dark_mode_rounded, size: 18),
                        ),
                      ],
                      selected: {currentMode},
                      onSelectionChanged: (selection) {
                        ThemeController.setMode(selection.first);
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: AppConstants.paddingMd),
        Text(
          'About',
          style: theme.textTheme.titleSmall,
        ),
        const SizedBox(height: AppConstants.paddingSm),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              const ListTile(
                leading: Icon(Icons.info_rounded),
                title: Text(AppConstants.appName),
                subtitle: Text('Version ${AppConstants.appVersion}'),
              ),
              Divider(height: 1, color: theme.colorScheme.outlineVariant),
              const ListTile(
                leading: Icon(Icons.offline_bolt_rounded),
                title: Text('Offline-first mode'),
                subtitle: Text('Your documents stay on your device.'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
