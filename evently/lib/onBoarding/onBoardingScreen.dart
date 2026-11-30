import 'package:evently/appthemes/colors.dart';
import 'package:evently/auth_UI/login.dart';
import 'package:evently/onBoarding/onboardingModel.dart';
import 'package:evently/theme_controller.dart';
import 'package:flutter/material.dart';


class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  static const String routeName = '/onboarding';

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _current = 0;

  bool get _isLast => _current == onboardingPages.length - 1;

  void _finish() {
  Navigator.pushReplacementNamed(context, loginScreen.routeName);
}

  void _next() {
    if (_isLast) {
      _finish();
    } else {
      _controller.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    }
  }

  void _back() {
    _controller.previousPage(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accent = isDark ? AppColors.white : AppColors.main;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: 56,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _current > 0
                        ? IconButton(
                            onPressed: _back,
                            icon: Icon(Icons.arrow_back_ios_new_rounded,
                                size: 20, color: accent),
                          )
                        : const SizedBox(width: 48),
                    if (!_isLast && _current > 0)
                      TextButton(
                        onPressed: _finish,
                        child: Text('Skip',
                            style: TextStyle(color: accent, fontSize: 14)),
                      ),
                  ],
                ),
              ),
            ),

            // Pages
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: onboardingPages.length,
                onPageChanged: (i) => setState(() => _current = i),
                itemBuilder: (_, i) => _OnboardingPage(
                  data: onboardingPages[i],
                  showThemeToggle: i == 0,
                ),
              ),
            ),

            // Dots
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                onboardingPages.length,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 8,
                  width: _current == i ? 24 : 8,
                  decoration: BoxDecoration(
                    color: _current == i
                        ? AppColors.main
                        : (isDark ? AppColors.strokeDark : AppColors.stroke),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),

            // Button
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
              child: ElevatedButton(
                onPressed: _next,
                child: Text(
                  _current == 0
                      ? "Let's Start"
                      : _isLast
                          ? 'Get Started'
                          : 'Next',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  const _OnboardingPage({
    required this.data,
    required this.showThemeToggle,
  });

  final OnboardingModel data;
  final bool showThemeToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final titleColor = isDark ? AppColors.white : AppColors.main;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const SizedBox(height: 8),
          Image.asset(
            data.image,
            height: MediaQuery.of(context).size.height * 0.42,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 24),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              data.title,
              style: theme.textTheme.titleLarge?.copyWith(
                color: titleColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              data.description,
              style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
            ),
          ),
          if (showThemeToggle) ...[
            const SizedBox(height: 24),
            const _ThemeToggle(),
          ],
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _ThemeToggle extends StatelessWidget {
  const _ThemeToggle();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, mode, __) {
        final isDark = mode == ThemeMode.dark;
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Theme',
              style: theme.textTheme.titleMedium?.copyWith(
                color: isDark ? AppColors.white : AppColors.main,
              ),
            ),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: AppColors.main, width: 2),
              ),
              child: Row(
                children: [
                  _ThemeOption(
                    icon: Icons.light_mode_rounded,
                    selected: !isDark,
                    onTap: () => themeNotifier.value = ThemeMode.light,
                  ),
                  const SizedBox(width: 4),
                  _ThemeOption(
                    icon: Icons.dark_mode_rounded,
                    selected: isDark,
                    onTap: () => themeNotifier.value = ThemeMode.dark,
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ThemeOption extends StatelessWidget {
  const _ThemeOption({
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: selected ? AppColors.main : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: 20,
          color: selected ? AppColors.white : AppColors.main,
        ),
      ),
    );
  }
}