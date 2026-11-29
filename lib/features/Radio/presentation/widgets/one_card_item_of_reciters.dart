import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';

class OneCardItemOfReciters extends StatelessWidget {
  const OneCardItemOfReciters({
    super.key,
    required this.height,
    required this.width,
  });

  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadiusGeometry.circular(16),
      child: Container(
        height: 160,
        decoration: BoxDecoration(
          color: AppColors.gold,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Image.asset(Assets.assetsImagesMosque02),
            ),
            Positioned(
              top: height * 0.03,
              left: 0,
              right: 0,
              child: Text(
                'Ibrahim Al-Akdar',
                style: TextStyle(
                  color: AppColors.black,
                  fontSize: 22,
                  fontWeight: .w700,
                ),
                textAlign: .center,
              ),
            ),
            Positioned(
              top: height * 0.1,
              left: width * 0.4,
              right: width * 0.4,
              child: IconButton(
                onPressed: () {},
                icon: Image.asset(
                  Assets.assetsImagesSouraAudioPolygon2,
                  height: 40,
                  width: 40,
                ),
              ),
            ),
             Positioned(
              top: height * 0.1,
              left: width * 0.55,
              right: width * 0.25,
              child: IconButton(
                onPressed: () {},
                icon: Image.asset(
                  Assets.assetsImagesSouraAudioVolumeHigh,
                  height: 40,
                  width: 40,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
