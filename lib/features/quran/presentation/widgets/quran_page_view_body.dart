import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:islami_app/features/quran/data/models/sura_model.dart';
import 'package:islami_app/features/quran/presentation/widgets/one_card_item_of_suras_list.dart';
import 'package:islami_app/utils/app_colors.dart';

import 'horizontal_list_of_suras.dart';
import 'most_recently_header.dart';
import 'quran_search_text_field.dart';
import 'suras_list_header.dart';

class QuranPageViewBody extends StatelessWidget {
  QuranPageViewBody({super.key});

  final surasList = surasInfo();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              children: [
                QuranSearchTextField(),
                Gap(20),
                MostRecentlyHeader(),
                Gap(10),
                HorizontalListOfSuras(),
                Gap(10),
                SurasListHeader(),
                Gap(10),
              ],
            ),
          ),
          SliverList.separated(
            itemCount: surasList.length,
            itemBuilder: (context, index) {
              return OneCardItemOfSurasList(suraModel: surasList[index]);
            },
            separatorBuilder: (context, index) {
              return Divider(color: AppColors.white, endIndent: 40, indent: 40);
            },
          ),
        ],
      ),
    );
  }
}
