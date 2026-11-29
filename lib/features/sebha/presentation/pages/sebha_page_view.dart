import 'package:flutter/material.dart';

import '../widgets/sebha_page_view_body.dart';

class SebhaPageView extends StatelessWidget {
  const SebhaPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(child: SebhaPageViewBody()),
    );
  }
}
