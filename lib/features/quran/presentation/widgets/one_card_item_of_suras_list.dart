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
        height: MediaQuery.of(context).size.height * 0.1,
        child: Row(
          children: [
            Stack(
              alignment: .center,
              children: [
                Image.asset(Assets.assetsImagesSouraVectorSora , height: 50,),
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
                mainAxisAlignment: .center,
                crossAxisAlignment: .start,
                children: [
                  Text(
                    suraModel.suraEnName,
                    style: AppStyles.semiBold16.copyWith(
                      color: AppColors.white,
                    )
                  ),
                  Text(
                    '${suraModel.suraversesNum} Verses',
                    style: AppStyles.semiBold12
                  ),
                ],
              ),
            ),
            Expanded(child: SizedBox()),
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
