import 'package:carousel_slider_plus/carousel_slider_plus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:islami_c21_online/core/routes/app_routes.dart';
import 'package:islami_c21_online/core/theme/app_colors.dart';
import 'package:islami_c21_online/core/theme/app_fonts.dart';
import 'package:islami_c21_online/models/hadeth.dart';

class HadethTab extends StatefulWidget {
  const HadethTab({super.key});

  @override
  State<HadethTab> createState() => _HadethTabState();
}

class _HadethTabState extends State<HadethTab> {
  List<Hadeth> ahadeth = [];

  @override
  void initState() {
    super.initState();
    _loadAhadeth();
  }

  Future<void> _loadAhadeth() async {
    for (int i = 1; i <= 50; i++) {
      var data = await rootBundle.loadString("assets/files/h$i.txt");
      List<String> lines = data.trim().split("\n");
      String title = lines.first;
      String content = lines.sublist(1).join(" ");
      ahadeth.add(Hadeth(title, content));
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return ahadeth.isEmpty
        ? Center(child: CircularProgressIndicator(color: AppColors.gold))
        : Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: CarouselSlider.builder(
              options: CarouselOptions(
                height: double.infinity,
                viewportFraction: 0.75,
                initialPage: 0,
                enableInfiniteScroll: true,
                reverse: false,
                enlargeCenterPage: true,
                enlargeFactor: 0.3,
                scrollDirection: Axis.horizontal,
              ),
              itemCount: ahadeth.length,
              itemBuilder: (context, itemIndex, pageViewIndex) {
                return _hadethCard(ahadeth[itemIndex]);
              },
            ),
          );
  }

  Widget _hadethCard(Hadeth hadeth) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.hadethDetails,
          arguments: hadeth,
        );
      },
      child: Container(
        height: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.gold,
          image: DecorationImage(
            image: AssetImage("assets/images/HadithCardBackGround 1.png"),
          ),
          borderRadius: BorderRadius.circular(28),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Image.asset(
                    "assets/images/Mosque-02 2.png",
                    width: double.infinity,
                    fit: .cover,
                  ),
                ],
              ),
            ),

            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      ImageIcon(
                        AssetImage("assets/images/img_left_corner.png"),
                        size: 64,
                        color: AppColors.black,
                      ),
                      Expanded(
                        child: Text(
                          hadeth.title,
                          style: labelLarge(color: AppColors.black),
                          textAlign: .center,
                        ),
                      ),
                      ImageIcon(
                        AssetImage("assets/images/img_right_corner.png"),
                        size: 64,
                        color: AppColors.black,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      hadeth.content,
                      style: labelMedium(color: AppColors.black),
                      textAlign: .center,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
