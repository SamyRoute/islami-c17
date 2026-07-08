import 'package:flutter/material.dart';
import 'package:islami_c17/models/sura_model.dart';
import 'package:islami_c17/providers/most_recent_provider.dart';
import 'package:islami_c17/utils/app_assets.dart';
import 'package:islami_c17/utils/app_text_styles.dart';
import 'package:provider/provider.dart';

import '../../utils/app_colors.dart';

class MostRecentlyListview extends StatelessWidget {
  const MostRecentlyListview({super.key});

  @override
  Widget build(BuildContext context) {
    final mostProvider = Provider.of<MostRecentProvider>(context);
    final mostRecent = mostProvider.mostRecent;

    return Visibility(
      visible: mostRecent.isEmpty,
      replacement: SizedBox(
        height: MediaQuery.of(context).size.height * .16,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            final suraIndex = mostRecent[index];
            final sura = SuraModel.suraList[suraIndex];
            return MostRecentlyItem(suraModel: sura);
          },
          separatorBuilder: (context, index) => SizedBox(width: 10),
          itemCount: mostRecent.length,
        ),
      ),
      child: Center(
        child: Text(
          "There is no most recent sura",
          style: AppTextStyles.bold20Grey,
        ),
      ),
    );
    // return mostRecent.isEmpty
    //     ? Center(
    //         child: Text(
    //           "There is no most recent sura",
    //           style: AppTextStyles.bold20Grey,
    //         ),
    //       )
    //     : SizedBox(
    //         height: MediaQuery.of(context).size.height * .16,
    //         child: ListView.separated(
    //           scrollDirection: Axis.horizontal,
    //           itemBuilder: (context, index) {
    //             final suraIndex = mostRecent[index];
    //             final sura = SuraModel.suraList[suraIndex];
    //             return MostRecentlyItem(suraModel: sura);
    //           },
    //           separatorBuilder: (context, index) => SizedBox(width: 10),
    //           itemCount: mostRecent.length,
    //         ),
    //       );
  }
}

class MostRecentlyItem extends StatelessWidget {
  final SuraModel suraModel;

  const MostRecentlyItem({super.key, required this.suraModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(bottom: 20, left: 20, top: 20),
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(suraModel.suraEnglishName, style: AppTextStyles.bold24black),
              Text(suraModel.suraArabicName, style: AppTextStyles.bold24black),
              Text(
                "${suraModel.numOfVerses} Verses",
                style: AppTextStyles.bold14black,
              ),
            ],
          ),
          Image.asset(AppAssets.mostRecentlyImage),
        ],
      ),
    );
  }
}
