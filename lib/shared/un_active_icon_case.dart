import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class UnActiveIconCase extends StatelessWidget {
  const UnActiveIconCase({
    super.key,
    required this.iconImg,
    required this.curruntIndex,
    required this.onTap,
  });
  final String iconImg;
  final int curruntIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(curruntIndex),
      child: SvgPicture.asset(iconImg),
    );
  }
}
