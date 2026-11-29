import 'package:flutter/material.dart';
import '../widgets/azkar_page_view_body.dart';

class AzkarPageView extends StatelessWidget {
  const 
  AzkarPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(child: AzkarPageViewBody()),
    );
  }
}
