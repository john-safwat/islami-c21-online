import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_styles.dart';

class MostRecentlyHeader extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'Most Recently',
          style:AppStyles.semiBold16.copyWith(color: AppColors.white)
        ),
      ],
    );
  }
}
