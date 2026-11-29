import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';

class OneCardItemOfAzkar extends StatelessWidget {
  const OneCardItemOfAzkar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 190,
      width: 300,
      decoration: BoxDecoration(
        color: AppColors.black,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.gold, width: 2),
      ),
      child: Column(
        children: [
          Gap(8),
          Image.asset(Assets.assetsImagesBgEmailIcon1),
          Gap(2),
          Text(
            'Evening Azkar',
            style: TextStyle(
              color: AppColors.white,
              fontSize: 16,
              fontWeight: .w600,
            ),
          ),
          Gap(8),
        ],
      ),
    );
  }
}
