import 'package:flutter/material.dart';
import 'horizontal_carousel_slider_of_hadith.dart';

class HadithPageViewBody extends StatelessWidget {
  const HadithPageViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      clipBehavior: .none,
      slivers: [
        SliverToBoxAdapter(
          child: HorizontalCarouselSliderOfHadith(),
        ),
      ],
    );

  }
}
