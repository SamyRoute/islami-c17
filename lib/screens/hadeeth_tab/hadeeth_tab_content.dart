import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_c17/utils/app_assets.dart';
import 'package:islami_c17/utils/app_colors.dart';
import 'package:islami_c17/utils/app_text_styles.dart';

import '../../models/hadeeth_model.dart';

class HadeethTabContent extends StatefulWidget {
  HadeethTabContent({super.key});

  @override
  State<HadeethTabContent> createState() => _HadeethTabContentState();
}

class _HadeethTabContentState extends State<HadeethTabContent> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadHadeethFiles();
  }

  @override
  Widget build(BuildContext context) {
    print("in Hadeth");
    return Expanded(
      child: CarouselSlider.builder(
        itemCount: hadeethList.length,
        itemBuilder: (BuildContext context, int itemIndex, int pageViewIndex) =>
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.primaryColor,
                borderRadius: BorderRadius.circular(20),
                image: DecorationImage(
                  image: AssetImage(AppAssets.hadeethBg),
                  fit: BoxFit.fill,
                ),
              ),
              child: Column(
                children: [
                  Text(
                    hadeethList[itemIndex].title,
                    style: AppTextStyles.bold24black,
                  ),
                  SizedBox(height: 20),
                  Expanded(
                    child: Text(
                      hadeethList[itemIndex].content.join(),

                      textDirection: TextDirection.rtl,
                      overflow: TextOverflow.fade,
                      style: AppTextStyles.bold24black,
                    ),
                  ),
                ],
              ),
            ),
        options: CarouselOptions(
          height: double.infinity,

          aspectRatio: 16 / 9,
          viewportFraction: .8,
          initialPage: 0,
          enableInfiniteScroll: true,
          reverse: false,
          autoPlay: true,
          autoPlayInterval: Duration(seconds: 3),
          autoPlayAnimationDuration: Duration(milliseconds: 800),
          autoPlayCurve: Curves.fastOutSlowIn,
          enlargeCenterPage: true,
          enlargeFactor: 0.3,
          scrollDirection: Axis.horizontal,
        ),
      ),
    );
  }

  List<HadeethModel> hadeethList = [];

  loadHadeethFiles() async {
    for (int i = 1; i <= 50; i++) {
      String hadeethContent = await rootBundle.loadString(
        "assets/files/hadeeth/h$i.txt",
      );
      List<String> lines = hadeethContent.split("\n");
      String hadeethTitle = lines[0];
      lines.removeAt(0);
      HadeethModel hadeethModel = HadeethModel(
        title: hadeethTitle,
        content: lines,
      );
      hadeethList.add(hadeethModel);
    }
    setState(() {});
  }
}
