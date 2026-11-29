import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'one_card_item_of_hadith.dart';

class HorizontalCarouselSliderOfHadith extends StatelessWidget {
  const HorizontalCarouselSliderOfHadith({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(
        height: MediaQuery.of(context).size.height * 0.65,
        enlargeCenterPage: true,
        enableInfiniteScroll: true,
        autoPlay: false,
        autoPlayInterval: const Duration(seconds: 3),
        autoPlayAnimationDuration: const Duration(milliseconds: 800),
        autoPlayCurve: Curves.elasticIn,
        scrollDirection: Axis.horizontal,
        viewportFraction: 0.75,
        initialPage: 0,
        pauseAutoPlayOnTouch: true,
        pageSnapping: true,
        disableCenter: false,
        clipBehavior: Clip.none,
        scrollPhysics: const BouncingScrollPhysics(),
      ),
      items: [1, 2, 3, 4, 5].map((movie) {
        return OneCardItemOfHadith();
      }).toList(),
    );
  }
}
