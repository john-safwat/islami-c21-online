import 'package:flutter/material.dart';
import 'package:islami_app/features/quran/presentation/widgets/quran_page_view_body.dart';

class QuranPageView extends StatelessWidget {
  const QuranPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(child: QuranPageViewBody()),
    );
  }
}
