import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_styles.dart';

class HorizontalListOfSuras extends StatelessWidget {
  const HorizontalListOfSuras({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SingleChildScrollView(
      scrollDirection: .horizontal,
      child: Row(
        spacing: 12,
        children: List.generate(4, (index) {
          return Container(
            height: height*0.2,
            width: width*0.75,
            decoration: BoxDecoration(
              color: AppColors.gold,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: .start,
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Text(
                          'Al-Anbiya الأنبياء',
                          style: AppStyles.semiBold24.copyWith(
                            color: AppColors.black,
                          ),
                        ),
                        Text(
                          '112 Verses ',
                          style: AppStyles.semiBold14.copyWith(
                            color: AppColors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Image.asset(Assets.assetsImagesSouraQuranSura),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
