import 'package:flutter/material.dart';
import 'package:islami_c17/models/sura_model.dart';
import 'package:islami_c17/screens/quran_tab/sura_details_screen.dart';
import 'package:islami_c17/utils/app_assets.dart';
import 'package:islami_c17/utils/app_text_styles.dart';
import 'package:islami_c17/utils/shared_pref.dart';
import 'package:provider/provider.dart';

import '../../providers/most_recent_provider.dart';

class SuraListWidget extends StatelessWidget {
  final List<SuraModel> filterList;

  const SuraListWidget({super.key, required this.filterList});

  @override
  Widget build(BuildContext context) {
    final mostRecentProvider = Provider.of<MostRecentProvider>(context);
    return ListView.separated(
      padding: EdgeInsets.zero,
      itemBuilder: (context, index) {
        final sura = filterList[index];
        return InkWell(
          onTap: () async {
            SharedPref.saveNewSuraList(sura.index);

            await Navigator.of(context).pushNamed(
              SuraDetailsScreen.routeName,
              arguments: filterList[index],
            );
            mostRecentProvider.getMostRecent();
            // onRefresh();
          },
          child: SuraItem(sura: filterList[index]),
        );
      },
      separatorBuilder: (context, index) => Divider(
        color: Colors.white,
        thickness: 1,
        endIndent: 30,
        indent: 30,
        height: 20,
      ),
      itemCount: filterList.length,
    );
  }
}

class SuraItem extends StatelessWidget {
  final SuraModel sura;

  const SuraItem({super.key, required this.sura});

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
            Text("${sura.index + 1}", style: AppTextStyles.bold16white),
          ],
        ),
        SizedBox(width: 20),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(sura.suraEnglishName, style: AppTextStyles.bold20white),
            Text(
              "Verses ${sura.numOfVerses}",
              style: AppTextStyles.bold14white,
            ),
          ],
        ),
        Spacer(),
        Text(sura.suraArabicName, style: AppTextStyles.bold20white),
      ],
    );
  }
}
