import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_routes.dart';

class SplashPageViewBody extends StatefulWidget {
  const SplashPageViewBody({super.key});

  @override
  State<SplashPageViewBody> createState() => _SplashPageViewBodyState();
}

class _SplashPageViewBodyState extends State<SplashPageViewBody> {
  @override
  void initState() {
    Future.delayed(
      Duration(milliseconds: 3200),
      // ignore: use_build_context_synchronously
      () => Navigator.pushNamed(context, AppRoutes.onboarding),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(Assets.assetsImagesSplashBackground, fit: .cover),
        ),
        Positioned(
          top: height * 0.1,
          right: width * 0.15,
          left: width * 0.15,
          child: Image.asset(Assets.assetsImagesMosque01),
        ),
        Positioned(
          top: 0,
          right: 0,
          child: Image.asset(Assets.assetsImagesSplashGlow , width: 100,),
        ),
        Positioned(
          top: height * 0.25,
          right: width * 0.8,
          left: 0,
          child: Image.asset(Assets.assetsImagesSplashShape07),
        ),
        Positioned(
          top: height * 0.25,
          right: 0,
          left: 0,
          child: Image.asset(Assets.assetsImagesSplashOBJECTS2),
        ),
        Positioned(
          top: height * 0.6,
          right: width * 0.3,
          left: width * 0.3,

          child: Image.asset(Assets.assetsImagesSplashIslami1 ),
        ),
        Positioned(
          top: height * 0.65,
          right: 0,
          left: width * 0.75,
          child: Image.asset(Assets.assetsImagesSplashShape04),
        ),
        Positioned(
          bottom: height * 0.05,
          right: width*0.2,
          left: width * 0.2,
          child: Image.asset(Assets.assetsImagesSplashRouteLogo),
        ),
      ],
    );
  }
}

class SplashPageViewBody2 extends StatelessWidget {
  const SplashPageViewBody2({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.black,
      child: Column(
        crossAxisAlignment: .stretch,
        mainAxisAlignment: .center,
        children: [
          Image.asset(
            Assets.assetsImagesSplashOBJECTS2,
            height: 200,
            width: 200,
          ),
        ],
      ),
    );
  }
}
