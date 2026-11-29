import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_routes.dart';
import 'package:islami_app/utils/app_styles.dart';

class PageViewBody extends StatelessWidget {
  const PageViewBody({
    super.key,
    required this.img,
    required this.text,
    required this.subText,
    required this.curruntPageIndex,
    this.nextOnpress,
    this.backOnpress,
  });

  final String img;
  final String text;
  final String subText;
  final double curruntPageIndex;
  final void Function()? nextOnpress;
  final void Function()? backOnpress;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(flex: 4, child: Image.asset(img)),
        Gap(50),
        Text(text, style: AppStyles.semiBold24, textAlign: .center),
        Gap(40),
        Text(subText, style: AppStyles.semiBold16, textAlign: .center),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Column(
              mainAxisAlignment: .end,
              children: [
                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    TextButton(
                      onPressed: backOnpress,
                      child: Text(
                        'Back',
                        style: AppStyles.semiBold16,
                        textAlign: .center,
                      ),
                    ),
                    DotsIndicator(
                      dotsCount: 5,
                      animate: true,
                      axis: .horizontal,
                      position: curruntPageIndex,
                      decorator: DotsDecorator(
                        activeColor: AppColors.gold,
                        // color: AppColors.gold
                        size: const Size.square(9.0),
                        activeSize: const Size(18.0, 9.0),
                        activeShape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: nextOnpress,
                      child: curruntPageIndex == 4
                          ? GestureDetector(
                              onTap: () => Navigator.pushReplacementNamed(
                                context,
                                AppRoutes.root,
                              ),
                              child: Text(
                                'Finish',
                                style: AppStyles.semiBold16,
                                textAlign: .center,
                              ),
                            )
                          : Text(
                              'Next',
                              style: AppStyles.semiBold16,
                              textAlign: .center,
                            ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
