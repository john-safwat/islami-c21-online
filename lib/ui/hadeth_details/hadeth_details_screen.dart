import 'package:material_ui/material_ui.dart';
import 'package:islami_c21_online/core/theme/app_colors.dart';
import 'package:islami_c21_online/core/theme/app_fonts.dart';
import 'package:islami_c21_online/models/hadeth.dart';

class HadethDetailsScreen extends StatelessWidget {
  final Hadeth hadeth;

  const HadethDetailsScreen({required this.hadeth, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        foregroundColor: AppColors.gold,
        title: Text(hadeth.title),
        surfaceTintColor: Colors.transparent,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Image.asset("assets/images/img_left_corner.png", width: 100),
                Expanded(
                  child: Text(
                    hadeth.title,
                    style: titleLarge(color: AppColors.gold),
                    textAlign: .center,
                  ),
                ),
                Image.asset("assets/images/img_right_corner.png", width: 100),
              ],
            ),
          ),
          Expanded(
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: SingleChildScrollView(
                padding: EdgeInsets.all(16),
                child: Text(
                  hadeth.content,
                  style: titleMedium(color: AppColors.gold),
                  textAlign: .center,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
