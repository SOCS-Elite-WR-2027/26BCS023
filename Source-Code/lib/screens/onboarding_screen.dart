import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../widgets/app_card.dart';
import '../widgets/primary_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    required this.onComplete,
  });

  final VoidCallback onComplete;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  static const List<_OnboardingStepData> _steps = [
    _OnboardingStepData(
      stepLabel: 'Step 1 of 3',
      title: 'Upload',
      subtitle: 'Add any document in seconds',
      description:
          'Pick a PDF, photo, or text file from your device. Everything stays private and offline-ready.',
      icon: Icons.upload_file_rounded,
    ),
    _OnboardingStepData(
      stepLabel: 'Step 2 of 3',
      title: 'Simplify',
      subtitle: 'Cut through complex language',
      description:
          'DocuSimplify breaks down dense legal, medical, or study documents into clear, structured points.',
      icon: Icons.auto_awesome_rounded,
    ),
    _OnboardingStepData(
      stepLabel: 'Step 3 of 3',
      title: 'Understand',
      subtitle: 'Review & act with confidence',
      description:
          'Read plain-language summaries, highlight key takeaways, and revisit saved documents anytime.',
      icon: Icons.lightbulb_rounded,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _steps.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOutCubic,
      );
    } else {
      widget.onComplete();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isLastPage = _currentPage == _steps.length - 1;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.paddingMd),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppConstants.appName,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: colors.primary,
                    ),
                  ),
                  TextButton(
                    onPressed: widget.onComplete,
                    child: const Text('Skip'),
                  ),
                ],
              ),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _steps.length,
                  onPageChanged: (index) {
                    setState(() => _currentPage = index);
                  },
                  itemBuilder: (context, index) {
                    final step = _steps[index];
                    return Center(
                      child: AppCard(
                        padding: const EdgeInsets.all(AppConstants.paddingLg),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: colors.primaryContainer,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                step.icon,
                                size: 44,
                                color: colors.onPrimaryContainer,
                              ),
                            ),
                            const SizedBox(height: AppConstants.paddingMd),
                            Chip(
                              label: Text(step.stepLabel),
                              visualDensity: VisualDensity.compact,
                            ),
                            const SizedBox(height: AppConstants.paddingSm),
                            Text(
                              step.title,
                              style: theme.textTheme.headlineMedium,
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              step.subtitle,
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: colors.primary,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: AppConstants.paddingMd),
                            Text(
                              step.description,
                              style: theme.textTheme.bodyMedium,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: AppConstants.paddingMd),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_steps.length, (index) {
                  final active = index == _currentPage;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 8,
                    width: active ? 24 : 8,
                    decoration: BoxDecoration(
                      color: active ? colors.primary : colors.outlineVariant,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  );
                }),
              ),
              const SizedBox(height: AppConstants.paddingMd),
              SizedBox(
                width: double.infinity,
                child: PrimaryButton(
                  label: isLastPage ? 'Get Started' : 'Next',
                  icon: isLastPage
                      ? Icons.check_circle_rounded
                      : Icons.arrow_forward_rounded,
                  onPressed: _nextPage,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingStepData {
  const _OnboardingStepData({
    required this.stepLabel,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.icon,
  });

  final String stepLabel;
  final String title;
  final String subtitle;
  final String description;
  final IconData icon;
}
