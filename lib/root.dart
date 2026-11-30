import 'package:flutter/material.dart';
import 'package:islami_app/features/Radio/presentation/pages/radio_page_view.dart';
import 'package:islami_app/features/azkar/presentation/pages/azkar_page_view.dart';
import 'package:islami_app/features/hadiith/presentation/pages/hadith_page_view.dart';
import 'package:islami_app/features/quran/presentation/pages/quran_page_view.dart';
import 'package:islami_app/features/sebha/presentation/pages/sebha_page_view.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'shared/active_icon_case.dart';
import 'shared/bg_container_shadow.dart';
import 'shared/un_active_icon_case.dart';

// ignore: must_be_immutable
class Root extends StatefulWidget {
  Root({super.key});

  int curruntIndex = 0;

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  final List<Widget> _pages = [
    QuranPageView(),
    HadithPageView(),
    SebhaPageView(),
    RadioPageView(),
    AzkarPageView(),
  ];

  final List<String> imagesList = [
    Assets.assetsImagesSouraQuranBg,
    Assets.assetsImagesHadithHadithBg,
    Assets.assetsImagesSebhaSebhaBg,
    Assets.assetsImagesSouraAudioRadioBg,
    Assets.assetsImagesSouraMoreBg,
  ];

  void _selectPage(int index) {
    setState(() {
      widget.curruntIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        child: Stack(
          fit: .expand,
          children: [
            Positioned(
              child: Opacity(
                opacity: 0.4,
                child: Image.asset(
                  imagesList[widget.curruntIndex],
                  fit: .cover,
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              left: 0,
              child: BGContainerShadow(),
            ),
            Positioned(
              top: MediaQuery.of(context).size.height * 0.03,
              right: MediaQuery.of(context).size.width * 0.15,
              left: MediaQuery.of(context).size.width * 0.15,
              child: Image.asset(Assets.assetsImagesMosque01),
            ),
            Positioned(
              top: MediaQuery.of(context).size.height * 0.13,
              right: MediaQuery.of(context).size.width * 0.3,
              left: MediaQuery.of(context).size.width * 0.3,
              child: Image.asset(Assets.assetsImagesSplashIslami1),
            ),
            Positioned.fill(
              top: MediaQuery.of(context).size.height * 0.18,
              right: MediaQuery.of(context).size.width * 0,
              left: MediaQuery.of(context).size.width * 0,
              child: _pages[widget.curruntIndex],
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 45.0),
        child: AnimatedContainer(
          duration: Duration(seconds: 5),
          height: 80,
          width: double.infinity,
          decoration: BoxDecoration(color: AppColors.gold),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 7),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                widget.curruntIndex == 0
                    ? ActiveIconCase(
                        iconImg: Assets.assetsImagesIconsBottomNavBavQuran,
                        iconTxt: 'Quran',
                      )
                    : UnActiveIconCase(
                        iconImg: Assets.assetsImagesIconsBottomNavBavQuran,
                        curruntIndex: 0,
                        onTap: _selectPage,
                      ),
                widget.curruntIndex == 1
                    ? ActiveIconCase(
                        iconImg: Assets.assetsImagesIconsBottomNavBavHadith,
                        iconTxt: 'Hadith',
                      )
                    : UnActiveIconCase(
                        iconImg: Assets.assetsImagesIconsBottomNavBavHadith,
                        curruntIndex: 1,
                        onTap: _selectPage,
                      ),
                widget.curruntIndex == 2
                    ? ActiveIconCase(
                        iconImg: Assets.assetsImagesIconsBottomNavBavNecklace,
                        iconTxt: 'Sebha',
                      )
                    : UnActiveIconCase(
                        iconImg: Assets.assetsImagesIconsBottomNavBavNecklace,
                        curruntIndex: 2,
                        onTap: _selectPage,
                      ),
                widget.curruntIndex == 3
                    ? ActiveIconCase(
                        iconImg: Assets.assetsImagesIconsBottomNavBavRadio,
                        iconTxt: 'Radio',
                      )
                    : UnActiveIconCase(
                        iconImg: Assets.assetsImagesIconsBottomNavBavRadio,
                        curruntIndex: 3,
                        onTap: _selectPage,
                      ),
                widget.curruntIndex == 4
                    ? ActiveIconCase(
                        iconImg: Assets.assetsImagesIconsBottomNavBavTime,
                        iconTxt: 'Azkar',
                      )
                    : UnActiveIconCase(
                        iconImg: Assets.assetsImagesIconsBottomNavBavTime,
                        curruntIndex: 4,
                        onTap: _selectPage,
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
