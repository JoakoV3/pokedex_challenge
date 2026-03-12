import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pokedex_app/l10n/app_localizations.dart';
import 'package:pokedex_app/router/routes.dart';
import 'package:pokedex_app/ui/onboarding/widgets/widgets.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

/// Rutas de las imágenes de onboarding (agregar en pubspec.yaml: assets/onboarding/)
const String _slide1ImagePath = 'assets/onboarding/slide_1.png';
const String _slide2ImagePath = 'assets/onboarding/slide_2.png';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onContinue() {
    if (_currentPage < 1) {
      unawaited(
        _pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        ),
      );
    } else {
      context.go(AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    final slides = [
      _OnboardingSlideData(
        imagePath: _slide1ImagePath,
        title: l10n.onboardingSlide1Title,
        description: l10n.onboardingSlide1Description,
      ),
      _OnboardingSlideData(
        imagePath: _slide2ImagePath,
        title: l10n.onboardingSlide2Title,
        description: l10n.onboardingSlide2Description,
      ),
    ];

    return Scaffold(
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(24),
        child: SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: _onContinue,
            child: Text(
              _currentPage < 1
                  ? l10n.onboardingContinue
                  : l10n.onboardingAccept,
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemCount: slides.length,
                itemBuilder: (context, index) {
                  final slide = slides[index];
                  return OnboardingSlide(
                    imagePath: slide.imagePath,
                    title: slide.title,
                    description: slide.description,
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: SmoothPageIndicator(
                controller: _pageController,
                count: slides.length,
                effect: ExpandingDotsEffect(
                  dotHeight: 8,
                  dotWidth: 8,
                  activeDotColor: theme.colorScheme.primary,
                  dotColor: theme.colorScheme.surfaceContainerHighest,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingSlideData {
  const _OnboardingSlideData({
    required this.imagePath,
    required this.title,
    required this.description,
  });

  final String imagePath;
  final String title;
  final String description;
}
