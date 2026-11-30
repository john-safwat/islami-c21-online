import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_styles.dart';

class ActiveIconCase extends StatelessWidget {
  const ActiveIconCase({
    super.key,
    required this.iconTxt,
    required this.iconImg,
  });

  final String iconTxt;
  final String iconImg;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 3,
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.black,
                AppColors.black.withAlpha(100),
                AppColors.black.withAlpha(70),
                AppColors.black.withAlpha(150),
              ],
            ),
          ),
          child: SvgPicture.asset(
            iconImg,
            colorFilter: ColorFilter.mode(AppColors.white, BlendMode.srcIn),
            fit: BoxFit.scaleDown,
          ),
        ),
        Text(
          iconTxt,
          style: AppStyles.semiBold12.copyWith(color: AppColors.black)
        ),
      ],
    );
  }
}
