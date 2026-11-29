import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:islami_app/features/quran/data/models/sura_model.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_routes.dart';
import 'package:islami_app/utils/app_styles.dart';

class OneCardItemOfSurasList extends StatelessWidget {
  const OneCardItemOfSurasList({super.key, required this.suraModel});

  final SuraModel suraModel;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.suraDetails,
          arguments: suraModel,
        );
      },
      child: SizedBox(
        height: 63,
        child: Row(
          children: [
            Stack(
              alignment: .center,
              children: [
                Image.asset(Assets.assetsImagesSouraVectorSora),
                Text(
                  '${suraModel.suraId + 1}',
                  style: AppStyles.semiBold16
                ),
              ],
            ),
            Gap(25),
            Padding(
              padding: const EdgeInsets.all(5.0),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    suraModel.suraEnName,
                    style: AppStyles.semiBold20.copyWith(
                      color: AppColors.white,
                    )
                  ),
                  Text(
                    '${suraModel.suraversesNum} Verses',
                    style: AppStyles.semiBold16
                  ),
                ],
              ),
            ),
            Spacer(),
            Text(
              suraModel.suraArName,
              style: AppStyles.semiBold20.copyWith(color: AppColors.white)
            ),
          ],
        ),
      ),
    );
  }
}
