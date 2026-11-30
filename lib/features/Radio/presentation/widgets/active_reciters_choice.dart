import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_colors.dart';

class ActiveRecitersChoice extends StatelessWidget {
  const ActiveRecitersChoice({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: AppColors.black.withAlpha(500),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        crossAxisAlignment: .center,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 60),
            child: Center(
              child: Text(
                'Radio',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 22,
                  fontWeight: .w500,
                ),
                textAlign: .center,
              ),
            ),
          ),
          Container(
            height: .infinity,
            width: 190,
            decoration: BoxDecoration(
              color: AppColors.gold,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Text(
                'Reciters',
                style: TextStyle(
                  color: AppColors.black,
                  fontSize: 22,
                  fontWeight: .w500,
                ),
                textAlign: .center,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
