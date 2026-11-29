import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'card_of_pray_times.dart';
import 'one_card_item_of_azkar.dart';

class AzkarPageViewBody extends StatelessWidget {
  const AzkarPageViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: CardOfPrayTimes(height: height, width: width),
          ),
          SliverToBoxAdapter(child: Gap(35)),
          SliverAnimatedGrid(
            initialItemCount: 2,
            itemBuilder: (context, index, animation) {
              return OneCardItemOfAzkar();
            },
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.8,
            ),
          ),
        ],
      ),
    );
  }
}
