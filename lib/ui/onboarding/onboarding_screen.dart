import 'package:flutter/material.dart';
import 'package:islami_c21_online/core/routes/app_routes.dart';
import 'package:islami_c21_online/core/theme/app_colors.dart';
import 'package:islami_c21_online/core/theme/app_fonts.dart';

import '../../core/theme/assets_app.dart';

class OnboardingItem {
  final String image;
  final String title;
  final String subtitle;

  const OnboardingItem({
    required this.image,
    required this.title,
    required this.subtitle,
  });
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<OnboardingItem> _pages = [
    OnboardingItem(
      image: AppAssets.onboardingWelcome,
      title: "Welcome To Islmi App",
      subtitle: "",
    ),
    OnboardingItem(
      image: AppAssets.onboardingKaaba,
      title: "Welcome To Islami",
      subtitle: "We Are Very Excited To Have You In Our Community",
    ),
    OnboardingItem(
      image: AppAssets.onboardingQuran,
      title: "Reading the Quran",
      subtitle: "Read, and your Lord is the Most Generous",
    ),
    OnboardingItem(
      image: AppAssets.onboardingDua,
      title: "Bearish",
      subtitle: "Praise the name of your Lord, the Most High",
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNextPressed() {
    if (_currentIndex < _pages.length - 1) {
      _pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.home);
    }
  }

  void _onBackPressed() {
    if (_currentIndex > 0) {
      _pageController.previousPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 16),
            Text("Islami", style: titleLarge(size: 32, color: AppColors.gold)),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) {
                  _currentIndex = index;
                  setState(() {});
                },
                itemBuilder: (context, index) {
                  OnboardingItem currentItem = _pages[index];

                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Image.asset(
                            currentItem.image,
                            fit: BoxFit.contain,
                          ),
                        ),
                        SizedBox(height: 16),
                        Text(
                          currentItem.title,
                          style: titleMedium(size: 22, color: AppColors.gold),
                          textAlign: TextAlign.center,
                        ),
                        if (currentItem.subtitle.isNotEmpty) ...[
                          SizedBox(height: 12),
                          Text(
                            currentItem.subtitle,
                            style: titleSmall(size: 18, color: AppColors.gold),
                            textAlign: TextAlign.center,
                          ),
                        ],
                        SizedBox(height: 24),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 70,
                    child: _currentIndex > 0
                        ? TextButton(
                            onPressed: _onBackPressed,
                            child: Text(
                              "Back",
                              style: labelLarge(
                                size: 16,
                                weight: FontWeight.bold,
                                color: AppColors.gold,
                              ),
                            ),
                          )
                        : SizedBox(),
                  ),
                  Row(
                    children: List.generate(_pages.length, (dotIndex) {
                      bool isActive = dotIndex == _currentIndex;
                      return AnimatedContainer(
                        duration: Duration(milliseconds: 250),
                        margin: EdgeInsets.symmetric(horizontal: 4),
                        height: 8,
                        width: isActive ? 20 : 8,
                        decoration: BoxDecoration(
                          color: isActive ? AppColors.gold : AppColors.gray,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      );
                    }),
                  ),
                  SizedBox(
                    width: 70,
                    child: TextButton(
                      onPressed: _onNextPressed,
                      child: Text(
                        _currentIndex == _pages.length - 1 ? "Finish" : "Next",
                        style: labelLarge(
                          size: 16,
                          weight: FontWeight.bold,
                          color: AppColors.gold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
