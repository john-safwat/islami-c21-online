import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/features/quran/data/models/sura_model.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_styles.dart';

class SuraDetailsPageViewBody extends StatefulWidget {
  const SuraDetailsPageViewBody({super.key, required this._suraModel});

  final SuraModel _suraModel;

  @override
  State<SuraDetailsPageViewBody> createState() =>
      _SuraDetailsPageViewBodyState();
}

class _SuraDetailsPageViewBodyState extends State<SuraDetailsPageViewBody> {
  String? content;
  Future<void> loadSuras() async {
    final data = await rootBundle.loadString(
      'assets/suras_files/${widget._suraModel.suraId + 1}.txt',
    );
    debugPrint(data);
    List<String> verses = data.trim().split('\n');
    String content = '';
    for (int i = 0; i < verses.length; i++) {
      content = '$content [     ${i + 1}     ]      \n${verses[i]} \n';
    }
    this.content = content;
    setState(() {});
  }

  @override
  void initState() {
    loadSuras();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: .spaceBetween,
            crossAxisAlignment: .end,
            children: [
              Image.asset(
                Assets.assetsImagesSouraGoldLeftCorner,
                height: 55,
                width: 55,
              ),
              Text(widget._suraModel.suraArName, style: AppStyles.semiBold20),
              Image.asset(
                Assets.assetsImagesSouraGoldRightCorner,
                height: 55,
                width: 55,
              ),
            ],
          ),
        ),
        Expanded(
          flex: 6,
          child: content == null
              ? Center(child: CircularProgressIndicator(color: AppColors.gold))
              : SingleChildScrollView(
                  padding: EdgeInsets.all(16),
                  physics: BouncingScrollPhysics(),
                  child: Directionality(
                    textDirection: .rtl,
                    child: Text(
                      content.toString(),
                      style: AppStyles.semiBold20.copyWith(fontSize: 24),
                      textAlign: .center,
                    ),
                  ),
                ),
        ),
        Image.asset(Assets.assetsImagesMosque02),
      ],
    );
  }
}
