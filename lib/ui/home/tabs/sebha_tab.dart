import 'package:islami_c21_online/core/const/assets_paths.dart';
import 'package:islami_c21_online/core/const/strings.dart';
import 'package:islami_c21_online/core/theme/app_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int sebhaCounter = 0;

  @override
  void initState() {
    _getSebhaCounter();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 45.0),
      child: Column(
        crossAxisAlignment: .center,
        children: [
          Text(Strings.sebhaTsbeehTitle, style: titleLarge(size: 36)),
          SizedBox(height: 32),
          Stack(
            alignment: .center,
            children: [
              Column(
                mainAxisAlignment: .center,
                crossAxisAlignment: .center,
                children: [
                  SizedBox(height: 72),
                  Text(Strings.sebhaTsbeehContent, style: titleLarge(size: 36)),
                  SizedBox(height: 36),
                  Text(sebhaCounter.toString(), style: titleLarge(size: 36)),
                ],
              ),
              InkWell(
                onTap: _onTasbehPress,
                onLongPress: _onLongPress,
                child: Image.asset(AssetsPaths.sebha),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _onTasbehPress() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    int counter = prefs.getInt('counter') ?? 0;
    counter++;
    prefs.setInt('counter', counter);
    _getSebhaCounter();
  }

  Future<void> _onLongPress() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setInt('counter', 0);
    _getSebhaCounter();
  }

  Future<void> _getSebhaCounter() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    sebhaCounter = prefs.getInt('counter') ?? 0;
    setState(() {});
  }
}
