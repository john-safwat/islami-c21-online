import 'package:flutter/material.dart';
import 'package:islami_c21_online/core/theme/app_colors.dart';
import 'package:islami_c21_online/core/theme/app_fonts.dart';

import '../../../core/theme/assets_app.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int _counter = 0;
  int _tasbeehIndex = 0;
  double _angle = 0;

  final List<String> _azkar = ["سبحان الله", "الحمد لله", "الله أكبر"];

  void _onSebhaTap() {
    _counter++;
    _angle += 0.18;

    if (_counter > 33) {
      _counter = 1;
      _tasbeehIndex = (_tasbeehIndex + 1) % _azkar.length;
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppAssets.sebhaBackground),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        color: AppColors.black.withAlpha(140),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "سَبِّحِ اسْمَ رَبِّكَ الأعلى",
              style: titleLarge(size: 26, color: AppColors.white),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            GestureDetector(
              onTap: _onSebhaTap,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Transform.rotate(
                    angle: _angle,
                    child: Image.asset(
                      AppAssets.sebhaBeads,
                      width: 290,
                      height: 290,
                      fit: BoxFit.contain,
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _azkar[_tasbeehIndex],
                        style: titleMedium(size: 24, color: AppColors.white),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "$_counter",
                        style: titleLarge(size: 32, color: AppColors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
