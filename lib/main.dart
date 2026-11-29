import 'package:flutter/material.dart';
import 'package:islami_app/features/hadiith/presentation/pages/hadith_page_view.dart';
import 'package:islami_app/features/hadith_details/presentation/pages/hadith_details_page_view.dart';
import 'package:islami_app/features/quran/data/models/sura_model.dart';
import 'package:islami_app/features/quran/presentation/pages/quran_page_view.dart';
import 'package:islami_app/features/sura_details/presentation/pages/sura_details_page_view.dart';
import 'package:islami_app/features/onboarding/presentation/pages/onboarding_page_view.dart';
import 'package:islami_app/features/splash/presentation/pages/splash_page_view.dart';
import 'package:islami_app/root.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_routes.dart';

void main() {
  runApp(IslamiApp());
}

class IslamiApp extends StatelessWidget {
  const IslamiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Islami App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: AppColors.black,
        appBarTheme: AppBarTheme(
          backgroundColor: AppColors.black,
          surfaceTintColor: Colors.transparent,
        ),
      ),
      routes: {
        AppRoutes.root: (context) => Root(),
        AppRoutes.splash: (context) => SplashPageView(),
        AppRoutes.onboarding: (context) => OnboardingPageView(),
        AppRoutes.quran: (context) => QuranPageView(),
        AppRoutes.suraDetails: (context) {
          final SuraModel suraModel =
              ModalRoute.of(context)!.settings.arguments as SuraModel;
          return SuraDetailsPageView(suraModel: suraModel);
        },
        AppRoutes.hadith: (context) => HadithPageView(),
        AppRoutes.hadithDetails: (context) => HadithDetailsPageView(),
      },
      home: SplashPageView(),
    );
  }
}
