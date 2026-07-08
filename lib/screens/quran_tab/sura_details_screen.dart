import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_c17/models/sura_model.dart';
import 'package:islami_c17/utils/app_assets.dart';
import 'package:islami_c17/utils/app_colors.dart';
import 'package:islami_c17/utils/app_text_styles.dart';

class SuraDetailsScreen extends StatefulWidget {
  static const String routeName = 'sura-details';

  SuraDetailsScreen({super.key});

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  List<String> suraVerses = [];

  late SuraModel suraModel;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      loadSuraFile(suraModel.index);
    });
  }

  @override
  Widget build(BuildContext context) {
    suraModel = ModalRoute.of(context)!.settings.arguments as SuraModel;

    return Scaffold(
      appBar: AppBar(title: Text(suraModel.suraEnglishName)),
      body: Stack(
        children: [
          Image.asset(AppAssets.detailsScreenBg, fit: BoxFit.fill),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: suraVerses.isEmpty
                ? Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryColor,
                    ),
                  )
                : SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: 50),
                        Text(
                          textAlign: TextAlign.center,
                          suraModel.suraArabicName,
                          style: AppTextStyles.bold24Primary,
                        ),
                        Text.rich(
                          textAlign: TextAlign.center,
                          textDirection: TextDirection.rtl,

                          TextSpan(
                            children: [
                              for (int i = 0; i < suraVerses.length; i++) ...[
                                TextSpan(
                                  text: suraVerses[i],
                                  style: AppTextStyles.bold20Primary,
                                ),
                                TextSpan(
                                  text: "[${i + 1}],",
                                  style: AppTextStyles.bold20Grey,
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  loadSuraFile(int index) async {
    String suraContent = await rootBundle.loadString(
      "assets/files/sura/${index + 1}.txt",
    );
    print(suraContent);
    suraVerses = suraContent.trim().split("\n");
    setState(() {});
  }
}

List<int> ages1 = [1, 2, 3, 4];
List<int> ages2 = [5, 6, ...ages1];
