import 'package:flutter/material.dart';
import 'package:islami_c21_online/core/routes/app_routes.dart';
import 'package:islami_c21_online/models/hadeth.dart';
import 'package:islami_c21_online/models/sura.dart';
import 'package:islami_c21_online/ui/hadeth_details/hadeth_details_screen.dart';
import 'package:islami_c21_online/ui/home/home_screen.dart';
import 'package:islami_c21_online/ui/home/tabs/sebha_tab.dart';
import 'package:islami_c21_online/ui/onboarding/onboarding_screen.dart';
import 'package:islami_c21_online/ui/splash/splash_screen.dart';
import 'package:islami_c21_online/ui/sura_details/sura_details_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        AppRoutes.splash: (_) => SplashScreen(),
        AppRoutes.onboarding: (_) => OnboardingScreen(),
        AppRoutes.home: (_) => HomeScreen(),
        AppRoutes.sebha: (_) => SebhaTab(),
        AppRoutes.suraDetails: (BuildContext context) {
          Sura sura = ModalRoute.of(context)?.settings.arguments as Sura;
          return SuraDetailsScreen(sura: sura);
        },
        AppRoutes.hadethDetails: (BuildContext context) {
          Hadeth hadeth = ModalRoute.of(context)?.settings.arguments as Hadeth;
          return HadethDetailsScreen(hadeth: hadeth);
        },
      },
      initialRoute: AppRoutes.onboarding,
    );
  }
}
