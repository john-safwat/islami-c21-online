import 'package:flutter/material.dart';

import '../widgets/radio_page_view_body.dart';

class RadioPageView extends StatelessWidget {
  const RadioPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(child: RadioPageViewBody()),
    );
  }
}
