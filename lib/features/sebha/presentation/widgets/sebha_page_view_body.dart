
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_assets.dart';

class SebhaPageViewBody extends StatefulWidget {
  const SebhaPageViewBody({super.key, this.targetCount = 33});

  final int targetCount;

  @override
  State<SebhaPageViewBody> createState() => _SebhaBodyState();
}

class _SebhaBodyState extends State<SebhaPageViewBody>
    with SingleTickerProviderStateMixin {
  static const List<String> _azkar = [
    'سبحان الله',
    'الحمد لله',
    'الله أكبر',
    'لا إله إلا الله',
  ];

  int _counter = 0;
  int _zekrIndex = 0;
  double _rotationAngle = 0;

  late final AnimationController _animController;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    );
    _rotationAnimation = AlwaysStoppedAnimation<double>(_rotationAngle);
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _onSebhaTap() {
    final double startAngle = _rotationAngle;
    final double stepAngle = (2 * math.pi) / widget.targetCount;
    final double endAngle = startAngle + stepAngle;

    _rotationAnimation = Tween<double>(begin: startAngle, end: endAngle)
        .animate(
          CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic),
        );

    _animController
      ..reset()
      ..forward().then((_) {
        _rotationAngle = endAngle % (2 * math.pi);
      });

    setState(() {
      _counter++;
      if (_counter >= widget.targetCount) {
        _counter = 0;
        _zekrIndex = (_zekrIndex + 1) % _azkar.length;
      }
    });
  }

  void _resetSebha() {
    setState(() {
      _counter = 0;
      _zekrIndex = 0;
      _rotationAngle = 0;
      _rotationAnimation = const AlwaysStoppedAnimation<double>(0);
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final double sebhaBodySize = math.min(size.width * 0.9, 290);
    final double sebhaHeadSize = math.min(size.width * 0.8, 120);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 7),
      child: Center(
        child: Column(
          crossAxisAlignment: .center,
          children: [
            const SizedBox(height: 8),
            const Text(
              'سَبِّحِ اسْمَ رَبِّكَ الْأَعْلَى',
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                shadows: [
                  Shadow(
                    color: Colors.black87,
                    blurRadius: 10,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
            ),
            const Spacer(),
            GestureDetector(
              onTap: _onSebhaTap,
              onLongPress: _resetSebha,
              behavior: HitTestBehavior.opaque,
              child: SizedBox(
                width: sebhaBodySize + 40,
                height: sebhaBodySize + 56,
                child: Stack(
                  clipBehavior: .none,
                  alignment: Alignment.center,
                  children: [
                    // the head of sebha
                    Positioned(
                      top: -size.height * 0.06,
                      child: SizedBox(
                        width: sebhaHeadSize,
                        height: sebhaHeadSize,
                        child: Image.asset(Assets.assetsImagesSebhaSebhaHead),
                      ),
                    ),
                    // the body of hebha
                    Positioned(
                      top: size.height * 0.05,
                      child: AnimatedBuilder(
                        animation: _rotationAnimation,
                        builder: (context, child) {
                          return Transform.rotate(
                            angle: _rotationAnimation.value,
                            child: child,
                          );
                        },
                        child: SizedBox(
                          width: sebhaBodySize,
                          height: sebhaBodySize,
                          child: Image.asset(Assets.assetsImagesSebhaSebhaBody),
                        ),
                      ),
                    ),

                    // azkar words
                    Positioned(
                      top: size.height * 0.05,
                      width: sebhaBodySize,
                      height: sebhaBodySize,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _azkar[_zekrIndex],
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              shadows: [
                                Shadow(color: Colors.black87, blurRadius: 8),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            '$_counter',
                            style: const TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              shadows: [
                                Shadow(color: Colors.black87, blurRadius: 8),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
