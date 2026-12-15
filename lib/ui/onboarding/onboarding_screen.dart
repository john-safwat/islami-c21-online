import 'package:flutter/material.dart';
import 'package:islami_c21_online/core/routes/app_routes.dart';
import 'package:islami_c21_online/core/theme/app_colors.dart';
import 'package:islami_c21_online/core/theme/app_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  static const completedKey = 'onboardingCompleted';

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const pages = [
    ('welcome_calligraphy.png', 'Welcome to Islami', ''),
    ('kabba.png', 'Our community', 'We’re glad to have you with us.'),
    (
      'welcome.png',
      'Reading the Quran',
      'Read, and your Lord is the Most Generous.',
    ),
    (
      'bearish.png',
      'Daily dhikr',
      'Praise the name of your Lord, the Most High.',
    ),
    ('radio.png', 'Holy Quran Radio', 'Listen to the words of the Quran.'),
  ];

  final controller = PageController();
  int current = 0;
  bool finishing = false;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void goTo(int index) {
    controller.animateToPage(
      index,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeInOut,
    );
  }

  Future<void> finish() async {
    if (finishing) return;
    setState(() => finishing = true);
    final navigator = Navigator.of(context);
    if (navigator.canPop()) {
      // Replaying the tour should preserve the active tab and counter.
      navigator.pop();
      return;
    }
    try {
      final preferences = await SharedPreferences.getInstance();
      await preferences.setBool(OnboardingScreen.completedKey, true);
    } catch (error) {
      debugPrint('Unable to save the welcome screen preference: $error');
    }
    if (mounted) navigator.pushReplacementNamed(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    final isLast = current == pages.length - 1;
    final buttonStyle = TextButton.styleFrom(
      foregroundColor: AppColors.gold,
      textStyle: bodyLarge(weight: FontWeight.bold),
    );
    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Column(
              children: [
                SizedBox(
                  height: MediaQuery.sizeOf(context).height * .18,
                  child: Image.asset(
                    'assets/images/img_header.png',
                    fit: BoxFit.contain,
                    semanticLabel: 'Islami',
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: controller,
                    itemCount: pages.length,
                    onPageChanged: (index) => setState(() => current = index),
                    itemBuilder: (context, index) {
                      final (image, title, description) = pages[index];
                      return LayoutBuilder(
                        builder: (context, size) => SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              minHeight: size.maxHeight,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Image.asset(
                                  'assets/images/$image',
                                  height: size.maxHeight * .62,
                                  fit: BoxFit.contain,
                                  cacheWidth: 900,
                                  excludeFromSemantics: true,
                                ),
                                Text(
                                  title,
                                  textAlign: TextAlign.center,
                                  style: titleMedium(color: AppColors.gold),
                                ),
                                if (description.isNotEmpty)
                                  Text(
                                    description,
                                    textAlign: TextAlign.center,
                                    style: titleSmall(color: AppColors.gold),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: current == 0
                              ? null
                              : TextButton(
                                  style: buttonStyle,
                                  onPressed: () => goTo(current - 1),
                                  child: const Text('Back'),
                                ),
                        ),
                      ),
                      Semantics(
                        label: 'Page ${current + 1} of ${pages.length}',
                        child: Row(
                          children: List.generate(pages.length, (index) {
                            final selected = current == index;
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 180),
                              width: selected ? 20 : 8,
                              height: 8,
                              margin: const EdgeInsets.symmetric(horizontal: 3),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: selected
                                    ? AppColors.gold
                                    : AppColors.gray,
                              ),
                            );
                          }),
                        ),
                      ),
                      Expanded(
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            style: buttonStyle,
                            onPressed: finishing
                                ? null
                                : isLast
                                ? finish
                                : () => goTo(current + 1),
                            child: Text(isLast ? 'Finish' : 'Next'),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
