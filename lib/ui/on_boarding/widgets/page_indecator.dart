import 'package:flutter/widgets.dart';
import 'package:islami_c21_online/core/theme/app_colors.dart';

class PageIndecator extends StatelessWidget {
  const PageIndecator({
    super.key,
    required this.currentIndex,
    required this.pageCount,
  });

  final int currentIndex;
  final int pageCount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        mainAxisAlignment: .center,
        children: List.generate(pageCount, (index) {
          return AnimatedContainer(
            duration: Duration(milliseconds: 150),
            margin: EdgeInsets.symmetric(horizontal: 5),
            width: currentIndex == index ? 18 : 5,
            height: 5,
            decoration: BoxDecoration(
              color: currentIndex == index ? AppColors.gold : AppColors.gray,
              borderRadius: BorderRadius.circular(10),
            ),
          );
        }),
      ),
    );
  }
}
