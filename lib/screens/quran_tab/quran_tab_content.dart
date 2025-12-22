import 'package:flutter/material.dart';
import 'package:islami_c17/screens/quran_tab/sura_list_widget.dart';
import 'package:islami_c17/utils/app_text_styles.dart';

import 'most_recently_listview.dart';
import 'search_field_widget.dart';

class QuranTabContent extends StatelessWidget {
  const QuranTabContent({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    TextTheme textTheme = TextTheme.of(context);
    return Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * .04),
        child: Column(
          spacing: height * .02,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            SearchField(),
            Text("Most Recently", style: AppTextStyles.bold16white),
            MostRecentlyListview(),
            Text("Suras List", style: AppTextStyles.bold16white),
            Expanded(child: SuraListWidget()),
          ],
        ),
      ),
    );
  }
}
