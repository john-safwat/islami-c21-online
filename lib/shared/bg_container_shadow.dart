import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_colors.dart';

class BGContainerShadow extends StatelessWidget {
  const BGContainerShadow({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: .bottomCenter,
          end: .topCenter,
          colors: [
            AppColors.black.withAlpha(150),
            AppColors.black.withAlpha(150),
            AppColors.black.withAlpha(150),
            AppColors.black.withAlpha(100),
            AppColors.black.withAlpha(80),
            AppColors.black.withAlpha(50),
          ],
        ),
      ),
    );
  }
}
