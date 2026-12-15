import 'package:flutter/material.dart';
import 'package:islami_c21_online/core/routes/app_routes.dart';
import 'package:islami_c21_online/core/theme/app_colors.dart';
import 'package:islami_c21_online/ui/home/tabs/hadeth_tab.dart';
import 'package:islami_c21_online/ui/home/tabs/quran_tab.dart';
import 'package:islami_c21_online/ui/home/tabs/sebha_tab.dart';
import 'package:islami_c21_online/ui/home/widgets/base_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Widget> tabs = const [
    BaseTab(image: "assets/images/quran_bg.png", child: QuranTab()),
    BaseTab(image: "assets/images/hadeth_bg.png", child: HadethTab()),
    BaseTab(image: "assets/images/ssebha_bg.png", child: SebhaTab()),
    BaseTab(image: "assets/images/radio_bg.png", child: Placeholder()),
    BaseTab(image: "assets/images/time_bg.png", child: Placeholder()),
  ];

  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          tabs[index],
          if (index == 2)
            PositionedDirectional(
              end: 8,
              top: 0,
              child: SafeArea(
                child: IconButton(
                  tooltip: 'Replay introduction',
                  icon: const Icon(Icons.help_outline, color: AppColors.gold),
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRoutes.onboarding),
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: _bottomNavigationBarWidget(
              "assets/images/ic_quran.png",
              index == 0,
            ),
            label: "Quran",
          ),
          BottomNavigationBarItem(
            icon: _bottomNavigationBarWidget(
              "assets/images/ic_hadeth.png",
              index == 1,
            ),
            label: "Hadeth",
          ),
          BottomNavigationBarItem(
            icon: _bottomNavigationBarWidget(
              "assets/images/ic_sebha.png",
              index == 2,
            ),
            label: "Sebha",
          ),
          BottomNavigationBarItem(
            icon: _bottomNavigationBarWidget(
              "assets/images/ic_radio.png",
              index == 3,
            ),
            label: "Radio",
          ),
          BottomNavigationBarItem(
            icon: _bottomNavigationBarWidget(
              "assets/images/ic_time.png",
              index == 4,
            ),
            label: "Time",
          ),
        ],
        currentIndex: index,
        onTap: (newIndex) {
          if (index != newIndex) setState(() => index = newIndex);
        },
        backgroundColor: AppColors.gold,
        selectedItemColor: AppColors.white,
        unselectedItemColor: AppColors.black,
        showSelectedLabels: true,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }

  Widget _bottomNavigationBarWidget(String path, bool isSelected) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 800),
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.black.withAlpha(70) : Colors.transparent,
        borderRadius: BorderRadius.circular(100),
      ),
      child: ImageIcon(AssetImage(path)),
    );
  }
}
