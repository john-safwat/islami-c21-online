import 'package:islami_c21_online/ui/on_boarding/on_boarding.dart';
import 'package:material_ui/material_ui.dart';
import 'package:islami_c21_online/core/routes/app_routes.dart';
import 'package:islami_c21_online/models/hadeth.dart';
import 'package:islami_c21_online/models/sura.dart';
import 'package:islami_c21_online/ui/hadeth_details/hadeth_details_screen.dart';
import 'package:islami_c21_online/ui/home/home_screen.dart';
import 'package:islami_c21_online/ui/splash/splash_screen.dart';
import 'package:islami_c21_online/ui/sura_details/sura_details_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final bool onboardingSeen = prefs.getBool('seenOnboarding') ?? false;

  runApp(MyApp(onboardingSeen: onboardingSeen));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.onboardingSeen});
  final bool onboardingSeen;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        AppRoutes.splash: (_) => SplashScreen(onBoardingSeen: onboardingSeen),
        AppRoutes.home: (_) => HomeScreen(),
        AppRoutes.suraDetails: (BuildContext context) {
          Sura sura = ModalRoute.of(context)?.settings.arguments as Sura;
          return SuraDetailsScreen(sura: sura);
        },
        AppRoutes.hadethDetails: (BuildContext context) {
          Hadeth hadeth = ModalRoute.of(context)?.settings.arguments as Hadeth;
          return HadethDetailsScreen(hadeth: hadeth);
        },
        AppRoutes.onBoarding: (_) => OnBoarding(),
      },
      initialRoute: AppRoutes.splash,
    );
  }
}
