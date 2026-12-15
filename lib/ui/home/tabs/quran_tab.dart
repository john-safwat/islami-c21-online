import 'package:flutter/material.dart';
import 'package:islami_c21_online/core/routes/app_routes.dart';
import 'package:islami_c21_online/core/theme/app_colors.dart';
import 'package:islami_c21_online/core/theme/app_fonts.dart';
import 'package:islami_c21_online/models/sura.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<Sura> searchList = [];
  List<Sura> mostRecentList = [];
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _getMostRecentList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: searchController,
              style: labelLarge(color: AppColors.white),
              onChanged: _search,
              decoration: InputDecoration(
                hint: Text(
                  "Search for ..",
                  style: labelMedium(color: AppColors.white),
                ),
                filled: true,
                fillColor: AppColors.black.withAlpha(70),
                prefixIcon: ImageIcon(
                  AssetImage("assets/images/ic_quran.png"),
                  color: AppColors.gold,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: AppColors.gold),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: AppColors.gold),
                ),
              ),
            ),
          ),
        ),
        if (searchList.isEmpty && searchController.text.isEmpty)
          ..._homeBody(context),
        if (searchList.isNotEmpty || searchController.text.isNotEmpty)
          _searchBody(context),
      ],
    );
  }

  Future<void> _onSuraPress(String suraId) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    List<String> mostRecentIds = preferences.getStringList("mostRecent") ?? [];
    if (mostRecentIds.contains(suraId)) {
      mostRecentIds.remove(suraId);
    }
    await preferences.setStringList("mostRecent", [suraId, ...mostRecentIds]);
    if (mounted) _getMostRecentList();
  }

  Future<void> _getMostRecentList() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    List<String> mostRecentIds = preferences.getStringList("mostRecent") ?? [];
    if (!mounted) return;
    mostRecentList = [];
    for (var index in mostRecentIds) {
      mostRecentList.add(surasList[int.parse(index)]);
    }
    setState(() {});
  }

  void _search(String input) {
    if (input.isEmpty) {
      setState(() {
        searchList = [];
      });
      return;
    }
    if (RegExp(r'^[a-zA-Z-]+$').hasMatch(input)) {
      // search in english names
      searchList = surasList
          .where(
            (sura) => sura.nameEn.toLowerCase().contains(input.toLowerCase()),
          )
          .toList();
    } else if (RegExp(r'^[\u0600-\u06FF\s]+$').hasMatch(input)) {
      // search in arabic names
      searchList = surasList
          .where((sura) => sura.nameAr.contains(input))
          .toList();
    }
    setState(() {});
  }

  Widget _searchBody(BuildContext context) {
    if (searchList.isEmpty) {
      return SliverToBoxAdapter(
        child: Container(
          height: MediaQuery.of(context).size.height * 0.3,
          alignment: Alignment.center,
          child: Text(
            "No Results Found",
            style: labelLarge(color: AppColors.white),
          ),
        ),
      );
    }
    return SliverList.separated(
      itemBuilder: (_, index) => _suraCard(searchList[index], context),
      separatorBuilder: (_, _) =>
          Divider(color: AppColors.white, indent: 40, endIndent: 40),
      itemCount: searchList.length,
    );
  }

  List<Widget> _homeBody(BuildContext context) {
    return [
      if (mostRecentList.isNotEmpty)
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text("Most Recent", style: labelLarge()),
          ),
        ),
      if (mostRecentList.isNotEmpty)
        SliverToBoxAdapter(
          child: SizedBox(
            height: 150,
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemBuilder: (_, index) =>
                  _mostRecentCard(mostRecentList[index], context),
              separatorBuilder: (_, _) => SizedBox(width: 16),
              itemCount: mostRecentList.length,
            ),
          ),
        ),
      SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text("Sura List", style: labelLarge()),
        ),
      ),
      SliverList.separated(
        itemBuilder: (_, index) => _suraCard(surasList[index], context),
        separatorBuilder: (_, _) =>
            Divider(color: AppColors.white, indent: 40, endIndent: 40),
        itemCount: surasList.length,
      ),
    ];
  }

  Widget _mostRecentCard(Sura sura, BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.suraDetails, arguments: sura);
        _onSuraPress(sura.id.toString());
      },
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.gold,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          children: [
            Column(
              mainAxisAlignment: .spaceBetween,
              crossAxisAlignment: .start,
              children: [
                Text(
                  sura.nameEn,
                  style: labelLarge(color: AppColors.black, weight: .bold),
                ),
                Text(
                  sura.nameAr,
                  style: labelLarge(color: AppColors.black, weight: .bold),
                ),
                Text(
                  sura.versesNumber,
                  style: labelMedium(color: AppColors.black, weight: .bold),
                ),
              ],
            ),
            Image.asset("assets/images/img_most_recent.png"),
          ],
        ),
      ),
    );
  }

  Widget _suraCard(Sura sura, BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.suraDetails, arguments: sura);
        _onSuraPress(sura.id.toString());
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
        child: Row(
          spacing: 16,
          children: <Widget>[
            Stack(
              alignment: .center,
              children: [
                ImageIcon(
                  AssetImage("assets/images/img_sur_number_frame.png"),
                  size: 64,
                  color: AppColors.white,
                ),
                Text((sura.id + 1).toString(), style: labelLarge()),
              ],
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(sura.nameEn, style: labelLarge()),
                  Text(sura.versesNumber, style: labelLarge()),
                ],
              ),
            ),
            Text(sura.nameAr, style: labelLarge()),
          ],
        ),
      ),
    );
  }
}
