import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../widgets/app_card.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(AppConstants.paddingMd),
      children: [
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text(AppConstants.appName),
                subtitle: Text('Version ${AppConstants.appVersion}'),
              ),
              Divider(height: 1, color: theme.colorScheme.outlineVariant),
              const ListTile(
                leading: Icon(Icons.offline_bolt_outlined),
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
