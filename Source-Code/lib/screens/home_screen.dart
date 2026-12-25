import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import 'dashboard_view.dart';
import 'my_documents_view.dart';
import 'results_view.dart';
import 'settings_view.dart';
import 'upload_view.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<int> _tabHistory = [0];

  int get _currentIndex => _tabHistory.last;

  static const List<String> _titles = [
    AppConstants.appName,
    'Upload',
    'My Documents',
    'Results',
    'Settings',
  ];

  void _navigateTo(int index) {
    if (index == _currentIndex) return;
    setState(() {
      _tabHistory.add(index);
    });
  }

  void _handleBack() {
    if (_tabHistory.length > 1) {
      setState(() {
        _tabHistory.removeLast();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final canGoBack = _tabHistory.length > 1;
    final pages = [
      DashboardView(onNavigateToTab: _navigateTo),
      UploadView(onViewResults: () => _navigateTo(3)),
      MyDocumentsView(onUploadTap: () => _navigateTo(1)),
      ResultsView(onUploadTap: () => _navigateTo(1)),
      const SettingsView(),
    ];

    return PopScope(
      canPop: !canGoBack,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && canGoBack) {
          _handleBack();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leading: canGoBack
              ? BackButton(
                  onPressed: _handleBack,
                )
              : null,
          title: Text(_titles[_currentIndex]),
        ),
        body: IndexedStack(
          index: _currentIndex,
          children: pages,
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: _navigateTo,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.upload_file_outlined),
              selectedIcon: Icon(Icons.upload_file_rounded),
              label: 'Upload',
            ),
            NavigationDestination(
              icon: Icon(Icons.folder_outlined),
              selectedIcon: Icon(Icons.folder_rounded),
              label: 'My Documents',
            ),
            NavigationDestination(
              icon: Icon(Icons.summarize_outlined),
              selectedIcon: Icon(Icons.summarize_rounded),
              label: 'Results',
            ),
            NavigationDestination(
              icon: Icon(Icons.settings_outlined),
              selectedIcon: Icon(Icons.settings_rounded),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}
