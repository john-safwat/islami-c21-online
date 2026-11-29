import 'package:flutter/material.dart';
import '../widgets/hadith_page_view_body.dart';

class HadithPageView extends StatelessWidget {
  const HadithPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        bottom: false,
        child: HadithPageViewBody(),
      ),
    );
  }
}
