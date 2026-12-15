import 'package:flutter/material.dart';
import 'package:islami_c21_online/core/theme/app_fonts.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  static const prayers = ['سبحان الله', 'الحمد لله', 'الله أكبر'];
  static const beads = 33;
  int taps = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    taps =
        PageStorage.of(context).readState(context, identifier: 'sebhaTaps')
            as int? ??
        0;
  }

  void increment() {
    setState(() => taps++);
    PageStorage.of(context).writeState(context, taps, identifier: 'sebhaTaps');
  }

  @override
  Widget build(BuildContext context) {
    // The 33rd tap belongs to the current dhikr. Tap 34 starts the next.
    final round = taps == 0 ? 0 : (taps - 1) ~/ beads;
    final count = taps - round * beads;
    final prayer = prayers[round % prayers.length];
    final style = titleLarge(size: 36);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
      child: Column(
        children: [
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                'سَبِّحِ اسْمَ رَبِّكَ الْأَعْلَى',
                textDirection: TextDirection.rtl,
                style: style,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            flex: 7,
            child: FittedBox(
              child: Semantics(
                button: true,
                label: 'سبّح',
                value: '$prayer، $count',
                onTap: increment,
                excludeSemantics: true,
                child: GestureDetector(
                  key: const Key('beads'),
                  behavior: HitTestBehavior.opaque,
                  excludeFromSemantics: true,
                  onTap: increment,
                  child: SizedBox(
                    width: 379,
                    height: 460,
                    child: Stack(
                      alignment: Alignment.topCenter,
                      children: [
                        Image.asset(
                          'assets/images/sebha_head.png',
                          width: 145,
                          height: 86,
                        ),
                        Positioned(
                          bottom: 0,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              AnimatedRotation(
                                turns: taps / beads,
                                duration: const Duration(milliseconds: 180),
                                curve: Curves.easeOut,
                                child: Image.asset(
                                  'assets/images/sebha_body.png',
                                  width: 379,
                                  height: 381,
                                ),
                              ),
                              SizedBox(
                                width: 235,
                                height: 165,
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        prayer,
                                        textDirection: TextDirection.rtl,
                                        style: style,
                                      ),
                                      Text(
                                        '$count',
                                        key: const Key('count'),
                                        style: style,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
