import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_styles.dart';

class QuranSearchTextField extends StatelessWidget {
  const QuranSearchTextField({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      cursorColor: AppColors.gold,
      decoration: InputDecoration(
        fillColor: AppColors.black.withValues(alpha: 0.6),
        filled: true,

        contentPadding: EdgeInsets.all(20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          borderSide: BorderSide(color: AppColors.gold, width: 1.3),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          borderSide: BorderSide(color: AppColors.gold, width: 1.3),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          borderSide: BorderSide(color: AppColors.gold, width: 1.8),
        ),
        prefixIcon: FittedBox(
          fit: .scaleDown,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: SvgPicture.asset(
              Assets.assetsImagesIconsBottomNavBavQuran,
              color: AppColors.gold,
            ),
          ),
        ),
        hintText: 'Sura Name',
        hintStyle: AppStyles.semiBold16.copyWith(color: AppColors.white),
      ),
    );
  }
}
