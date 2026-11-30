import 'package:flutter/material.dart';
import 'package:islami_app/features/quran/data/models/sura_model.dart';
import 'package:islami_app/features/sura_details/presentation/widgets/sura_details_page_view_body.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_styles.dart';

class SuraDetailsPageView extends StatelessWidget {
  const SuraDetailsPageView({super.key, required this._suraModel});

  final SuraModel _suraModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton.outlined(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
          color: AppColors.gold,
        ),
        title: Text(_suraModel.suraEnName, style: AppStyles.semiBold20),
        centerTitle: true,
      ),
      body: SafeArea(
        bottom: false,
        top: false,
        child: SuraDetailsPageViewBody(
          suraModel: _suraModel,
          // suraModel: _suraModel,
        ),
      ),
    );
  }
}
