import 'package:flutter/material.dart';
import 'package:islami_app/features/splash/presentation/widgets/splash_page_view_body.dart';

class SplashPageView extends StatelessWidget {
  const SplashPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        top: false,
        child: SplashPageViewBody()));
  }
}
