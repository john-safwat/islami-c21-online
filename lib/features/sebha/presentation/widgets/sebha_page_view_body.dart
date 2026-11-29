import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_colors.dart';

class SebhaPageViewBody extends StatelessWidget {
  const SebhaPageViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            children: [
              Text('سَبِّحِ اسْمَ رَبِّكَ الأعلى' , style: TextStyle(color: AppColors.white , fontSize: 36  , fontWeight: .w700),)
            ],
          ),
        )
      ],
    );
  }
}
