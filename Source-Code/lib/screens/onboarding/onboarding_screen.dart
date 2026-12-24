import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/routing/app_router.dart';
import '../../state/app_scope.dart';

/// Five-step onboarding flow introducing Refundia's offline-first features.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  static const List<_OnboardingSlide> _slides = <_OnboardingSlide>[
    _OnboardingSlide(
      icon: Icons.verified_user_outlined,
      title: 'Understand refund awareness',
      description:
          'Learn the difference between statutory refund grounds, store returns, '
          'and exchanges in clear, everyday language.',
    ),
    _OnboardingSlide(
      icon: Icons.shopping_bag_outlined,
      title: 'Learn common refund situations',
      description:
          'Explore real-world scenarios including damaged items, late deliveries, '
          'duplicate charges, and unwanted subscriptions.',
    ),
    _OnboardingSlide(
      icon: Icons.checklist_outlined,
      title: 'Explore practical guidance',
      description:
          'Follow step-by-step actions, spot policy red flags early, and know '
          'what evidence to save before contacting support.',
    ),
    _OnboardingSlide(
      icon: Icons.quiz_outlined,
      title: 'Test knowledge with quizzes',
      description:
          'Check your understanding with bite-sized concept quizzes and instant '
          'plain-language explanations.',
    ),
    _OnboardingSlide(
      icon: Icons.menu_book_outlined,
      title: 'Access quick references',
      description:
          'Keep an interactive checklist, glossary of terms, and copy-ready '
          'request templates offline whenever you need them.',
    ),
  ];

  bool get _isLastPage => _currentPage == _slides.length - 1;

  Future<void> _finishOnboarding() async {
    await AppScope.of(context).completeOnboarding();
    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed(AppRoutes.home);
  }

  void _nextPage() {
    if (_isLastPage) {
      _finishOnboarding();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppConstants.maxContentWidth,
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: _finishOnboarding,
                      child: const Text('Skip'),
                    ),
                  ),
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: _slides.length,
                      onPageChanged: (int index) {
                        setState(() => _currentPage = index);
                      },
                      itemBuilder: (BuildContext context, int index) {
                        final _OnboardingSlide slide = _slides[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(24),
                                decoration: BoxDecoration(
                                  color: scheme.primaryContainer.withValues(
                                    alpha: 0.55,
                                  ),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  slide.icon,
                                  size: 56,
                                  color: scheme.primary,
                                ),
                              ),
                              const SizedBox(height: 28),
                              Text(
                                slide.title,
                                style: Theme.of(context).textTheme.headlineSmall,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                slide.description,
                                style: Theme.of(context).textTheme.bodyLarge
                                    ?.copyWith(color: scheme.onSurfaceVariant),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List<Widget>.generate(_slides.length, (int index) {
                      final bool active = index == _currentPage;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: active ? 22 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: active
                              ? scheme.primary
                              : scheme.outlineVariant,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: _nextPage,
                    child: Text(_isLastPage ? 'Get Started' : 'Next'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OnboardingSlide {
  const _OnboardingSlide({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;
}
