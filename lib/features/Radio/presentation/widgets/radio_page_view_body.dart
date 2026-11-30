import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'active_radio_choice.dart';
import 'active_reciters_choice.dart';
import 'one_card_item_of_reciters.dart';

class RadioPageViewBody extends StatelessWidget {
  const RadioPageViewBody({super.key});

  final bool isActive = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              children: [
                isActive == true ? ActiveRecitersChoice() : ActiveRadioChoice(),
                Gap(15),
              ],
            ),
          ),
          SliverAnimatedList(
            initialItemCount: 5,
            itemBuilder: (context, index, animation) {
              var height = MediaQuery.of(context).size.height;
              var width = MediaQuery.of(context).size.width;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: OneCardItemOfReciters(height: height, width: width),
              );
            },
          ),
        ],
      ),
    );
  }
}
