import 'package:islami_c21_online/core/const/assets_paths.dart';
import 'package:islami_c21_online/core/theme/app_colors.dart';
import 'package:islami_c21_online/core/theme/app_fonts.dart';
import 'package:material_ui/material_ui.dart';

class OnBoardingPage extends StatelessWidget {
  OnBoardingPage({
    super.key,
    required this.title,
    required this.imgPath,
    this.content = '',
  });

  String title;
  String imgPath;
  String content;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          spacing: 24,
          children: [
            Row(
              mainAxisAlignment: .center,
              children: [Image.asset(AssetsPaths.onBoardingTopImg)],
            ),
            Image.asset(imgPath),
            Text(
              title,
              style: titleMedium(color: AppColors.gold),
              textAlign: .center,
            ),
            if (content.isNotEmpty)
              Text(
                content,
                style: titleSmall(color: AppColors.gold),
                textAlign: .center,
              ),
          ],
        ),
      ),
    );
  }
}
