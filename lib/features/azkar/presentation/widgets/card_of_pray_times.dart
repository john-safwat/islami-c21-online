import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';

class CardOfPrayTimes extends StatelessWidget {
  const CardOfPrayTimes({
    super.key,
    required this.height,
    required this.width,
  });

  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 290,
      width: .infinity,
      decoration: BoxDecoration(
        color: AppColors.darkGold,
        borderRadius: BorderRadius.circular(35),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: SvgPicture.asset(
              Assets.assetsImagesCustomShape,
              fit: .fill,
            ),
          ),
    
          Positioned(
            top: height * 0.005,
            left: width * 0.07,
            child: Text(
              '16 Jul,\n2024',
              style: TextStyle(
                color: AppColors.white,
                fontSize: 16,
                fontWeight: .w600,
              ),
            ),
          ),
    
          Positioned(
            top: height * 0.005,
            right: width * 0.07,
            child: Text(
              '09 Muh,\n1446',
              style: TextStyle(
                color: AppColors.white,
                fontSize: 16,
                fontWeight: .w600,
              ),
              textAlign: .right,
            ),
          ),
    
          Positioned(
            top: height * 0.005,
            right: 0,
            left: 0,
            child: Column(
              spacing: 6,
    
              children: [
                Text(
                  'Pray Time',
                  style: TextStyle(
                    color: AppColors.darkGold,
                    fontSize: 19,
                    fontWeight: .w700,
                  ),
                  textAlign: .center,
                ),
                Text(
                  'Tuesday',
                  style: TextStyle(
                    color: AppColors.black,
                    fontSize: 19,
                    fontWeight: .w700,
                  ),
                  textAlign: .center,
                ),
              ],
            ),
          ),
    
          Positioned(
            top: height * 0.1,
            bottom: height * 0.07,
            right: 0,
            left: 0,
            child: CarouselSlider(
              options: CarouselOptions(
                // padEnds: false,
                enlargeFactor: 0.3,
                height: MediaQuery.of(context).size.height * 0.35,
                enlargeCenterPage: true,
                enableInfiniteScroll: true,
                autoPlay: false,
                autoPlayInterval: const Duration(seconds: 3),
                autoPlayAnimationDuration: const Duration(
                  milliseconds: 800,
                ),
                autoPlayCurve: Curves.elasticIn,
                scrollDirection: Axis.horizontal,
                viewportFraction: 0.27,
                initialPage: 0,
    
                pauseAutoPlayOnTouch: true,
                pageSnapping: true,
                disableCenter: false,
                clipBehavior: Clip.hardEdge,
                scrollPhysics: const BouncingScrollPhysics(),
              ),
              items: [1, 2, 3, 4, 5].map((movie) {
                return Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: .topCenter,
                      end: .bottomRight,
                      colors: [Color(0xff202020), Color(0xffB19768)],
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: .stretch,
                    mainAxisAlignment: .center,
                    spacing: 5,
                    children: [
                      Text(
                        'ASR',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 16,
                          fontWeight: .w700,
                        ),
                        textAlign: .center,
                      ),
                      Text(
                        '04:38',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 24,
                          fontWeight: .w700,
                        ),
                        textAlign: .center,
                      ),
                      Text(
                        'PM',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 16,
                          fontWeight: .w700,
                        ),
                        textAlign: .center,
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
    
          Positioned(
            bottom: height * 0.02,
            right: 0,
            left: 0,
            child: Text(
              'Next Pray - 02:32 PM',
              style: TextStyle(
                color: AppColors.black,
                fontSize: 16,
                fontWeight: .w700,
              ),
              textAlign: .center,
            ),
          ),
          Positioned(
            bottom: height * 0.01,
            right: width * 0.08,
    
            child: IconButton(
              onPressed: () {},
              icon: Image.asset(
                Assets.assetsImagesSouraAudioMuted,
                height: 25,
                width: 25,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
