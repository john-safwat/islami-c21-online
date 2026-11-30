import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_c21_online/core/theme/app_colors.dart';
import 'package:islami_c21_online/core/theme/app_fonts.dart';
import 'package:islami_c21_online/models/sura.dart';

class SuraDetailsScreen extends StatefulWidget {
  final Sura sura;

  const SuraDetailsScreen({required this.sura, super.key});

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  String? content;

  @override
  void initState() {
    super.initState();
    _loadSura();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        foregroundColor: AppColors.gold,
        title: Text(widget.sura.nameEn),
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
                    widget.sura.nameAr,
                    style: titleLarge(color: AppColors.gold),
                    textAlign: .center,
                  ),
                ),
                Image.asset("assets/images/img_right_corner.png", width: 100),
              ],
            ),
          ),
          Expanded(
            child: content == null
                ? Center(
                    child: CircularProgressIndicator(color: AppColors.gold),
                  )
                : Directionality(
                    textDirection: TextDirection.rtl,
                    child: SingleChildScrollView(
                      padding: EdgeInsets.all(16),
                      child: Text(
                        content!,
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

  Future<void> _loadSura() async {
    var data = await rootBundle.loadString(
      "assets/files/${widget.sura.id + 1}.txt",
    );
    List<String> verses = data.trim().split("\n");
    String content = "";
    for (int i = 0; i < verses.length; i++) {
      content += "[${i + 1}] ${verses[i]} ";
    }
    this.content = content;
    print(content);
    setState(() {});
  }
}
