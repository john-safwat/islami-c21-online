import 'package:flutter/material.dart';
import 'package:islami_app/features/hadith_details/presentation/widgets/hadith_details_page_view_body.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_styles.dart';

class HadithDetailsPageView extends StatelessWidget {
  const HadithDetailsPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        leading: IconButton.outlined(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
          color: AppColors.gold,
        ),
        title: Text('hadith 1', style: AppStyles.semiBold20),
        centerTitle: true,
      ),
      body: SafeArea(child: HadithDetailsPageViewBody()));
  }
}
