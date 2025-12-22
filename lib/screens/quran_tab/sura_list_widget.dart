import 'package:flutter/material.dart';
import 'package:islami_c17/models/sura_model.dart';
import 'package:islami_c17/utils/app_assets.dart';
import 'package:islami_c17/utils/app_text_styles.dart';

class SuraListWidget extends StatelessWidget {
  const SuraListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.zero,
      itemBuilder: (context, index) => SuraItem(index: index),
      separatorBuilder: (context, index) => Divider(
        color: Colors.white,
        thickness: 1,
        endIndent: 30,
        indent: 30,
        height: 20,
      ),
      itemCount: SuraModel.suraList.length,
    );
  }
}

class SuraItem extends StatelessWidget {
  final int index;

  const SuraItem({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Image.asset(
              AppAssets.suraNumber,
              height: 60,
              width: 60,
              fit: BoxFit.fill,
            ),
            Text("${index + 1}", style: AppTextStyles.bold16white),
          ],
        ),
        SizedBox(width: 20),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              SuraModel.suraList[index].suraEnglishName,
              style: AppTextStyles.bold20white,
            ),
            Text(
              "Verses ${SuraModel.suraList[index].numOfVerses}",
              style: AppTextStyles.bold14white,
            ),
          ],
        ),
        Spacer(),
        Text(
          SuraModel.suraList[index].suraArabicName,
          style: AppTextStyles.bold20white,
        ),
      ],
    );
  }
}
