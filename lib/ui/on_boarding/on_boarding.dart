import 'package:islami_c21_online/core/const/assets_paths.dart';
import 'package:islami_c21_online/core/const/strings.dart';
import 'package:islami_c21_online/core/routes/app_routes.dart';
import 'package:islami_c21_online/core/theme/app_colors.dart';
import 'package:islami_c21_online/core/theme/app_fonts.dart';
import 'package:islami_c21_online/ui/on_boarding/on_boarding_page.dart';
import 'package:islami_c21_online/ui/on_boarding/widgets/page_indecator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnBoarding extends StatefulWidget {
  const OnBoarding({super.key});

  @override
  State<OnBoarding> createState() => _OnBoardingState();
}

class _OnBoardingState extends State<OnBoarding> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                onPageChanged: (int index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                controller: _pageController,
                children: [
                  OnBoardingPage(
                    title: Strings.onBoardingTitle1,
                    imgPath: AssetsPaths.onBoardingImg1,
                  ),
                  OnBoardingPage(
                    title: Strings.onBoardingTitle2,
                    imgPath: AssetsPaths.onBoardingImg2,
                    content: Strings.onBoardingContent2,
                  ),
                  OnBoardingPage(
                    title: Strings.onBoardingTitle3,
                    imgPath: AssetsPaths.onBoardingImg3,
                    content: Strings.onBoardingContent3,
                  ),
                  OnBoardingPage(
                    title: Strings.onBoardingTitle4,
                    imgPath: AssetsPaths.onBoardingImg4,
                    content: Strings.onBoardingContent4,
                  ),
                  OnBoardingPage(
                    title: Strings.onBoardingTitle5,
                    imgPath: AssetsPaths.onBoardingImg5,
                    content: Strings.onBoardingContent5,
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: .center,
              children: [
                TextButton(
                  onPressed: _currentIndex == 0 ? null : _onBackPressed,
                  style: TextButton.styleFrom(overlayColor: AppColors.gold),
                  child: Text(
                    _currentIndex == 0 ? '' : 'Back',
                    style: titleSmall(color: AppColors.gold),
                  ),
                ),
                Spacer(),
                PageIndecator(currentIndex: _currentIndex, pageCount: 5),
                Spacer(),
                TextButton(
                  onPressed: _currentIndex == 4
                      ? _onFinishPressed
                      : _onNextPressed,
                  style: TextButton.styleFrom(overlayColor: AppColors.gold),
                  child: Text(
                    _currentIndex == 4 ? 'Finish' : 'Next',
                    style: titleSmall(color: AppColors.gold),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _onNextPressed() {
    _pageController.nextPage(
      duration: Duration(milliseconds: 300),
      curve: Curves.linear,
    );
  }

  void _onBackPressed() {
    _pageController.previousPage(
      duration: Duration(milliseconds: 300),
      curve: Curves.linear,
    );
  }

  Future<void> _onFinishPressed() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('seenOnboarding', true);
    if (!context.mounted) return;
    Navigator.pushReplacementNamed(context, AppRoutes.home);
  }
}
