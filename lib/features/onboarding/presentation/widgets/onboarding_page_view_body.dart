import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'page_view_body.dart';


class OnboardingPageViewBody extends StatefulWidget {
  const OnboardingPageViewBody({super.key});

  @override
  State<OnboardingPageViewBody> createState() => _OnboardingPageViewBodyState();
}

class _OnboardingPageViewBodyState extends State<OnboardingPageViewBody> {
  late PageController _pageController;
  int curruntIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: curruntIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          flex: 1,
          child: Stack(
            children: [
              Positioned(
                top: MediaQuery.of(context).size.height * 0.02,
                right: MediaQuery.of(context).size.width * 0.15,
                left: MediaQuery.of(context).size.width * 0.15,
                child: Image.asset(Assets.assetsImagesMosque01),
              ),
              Positioned(
                top: MediaQuery.of(context).size.height * 0.11,
                right: MediaQuery.of(context).size.width * 0.3,
                left: MediaQuery.of(context).size.width * 0.3,
                child: Image.asset(Assets.assetsImagesSplashIslami1),
              ),
            ],
          ),
        ),
        Expanded(
          flex: 3,
          child: PageView(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                curruntIndex = index;
              });
            },
            children: [
              PageViewBody(
                img: Assets.assetsImagesOnBoardingHerhhba,
                text: 'Welcome to islami App',
                subText: '',
                curruntPageIndex: curruntIndex.toDouble(),
                nextOnpress: () {
                  _pageController.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
                backOnpress: () {
                  _pageController.previousPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
              ),
              PageViewBody(
                img: Assets.assetsImagesOnBoardingKabba,
                text: 'Welcome to islami App',
                subText: 'We Are Very Excited To Have You In Our Community',
                curruntPageIndex: curruntIndex.toDouble(),
                nextOnpress: () {
                  _pageController.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
                backOnpress: () {
                  _pageController.previousPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
              ),
              PageViewBody(
                img: Assets.assetsImagesOnBoardingWelcome,
                text: 'Reading the Quran',
                subText: 'Read, and your Lord is the Most Generous',
                curruntPageIndex: curruntIndex.toDouble(),
                nextOnpress: () {
                  _pageController.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
                backOnpress: () {
                  _pageController.previousPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
              ),
              PageViewBody(
                img: Assets.assetsImagesOnBoardingBearish,
                text: 'Bearish',
                subText: 'Praise the name of your Lord, the Most High',
                curruntPageIndex: curruntIndex.toDouble(),
                nextOnpress: () {
                  _pageController.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
                backOnpress: () {
                  _pageController.previousPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
              ),
              PageViewBody(
                img: Assets.assetsImagesOnBoardingRadio,
                text: 'Holy Quran Radio',
                subText: 'You can listen to the Holy Quran Radio through the application for free and easily',
                curruntPageIndex: curruntIndex.toDouble(),
                nextOnpress: () {
                  _pageController.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
                backOnpress: () {
                  _pageController.previousPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
