import 'package:flutter/material.dart';
import 'package:islami_c17/models/sura_model.dart';
import 'package:islami_c17/screens/quran_tab/sura_list_widget.dart';
import 'package:islami_c17/utils/app_text_styles.dart';
import 'package:provider/provider.dart';

import '../../providers/most_recent_provider.dart';
import 'most_recently_listview.dart';
import 'search_field_widget.dart';

class QuranTabContent extends StatefulWidget {
  QuranTabContent({super.key});

  @override
  State<QuranTabContent> createState() => _QuranTabContentState();
}

class _QuranTabContentState extends State<QuranTabContent> {
  List<SuraModel> filterList = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    filterList = SuraModel.suraList;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      loadMostRecent();
    });
  }

  loadMostRecent() async {
    context.read<MostRecentProvider>().getMostRecent();
  }

  onChanged(String text) {
    if (text.isEmpty) {
      filterList = SuraModel.suraList;
    }
    filterList = SuraModel.suraList.where((sura) {
      return sura.suraArabicName.contains(text) ||
          sura.suraEnglishName.toLowerCase().contains(text.toLowerCase());
    }).toList();
    setState(() {});
  }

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
            SearchField(onChanged: onChanged),
            Text("Most Recently", style: AppTextStyles.bold16white),
            MostRecentlyListview(),
            Text("Suras List", style: AppTextStyles.bold16white),
            Expanded(
              child: SuraListWidget(
                filterList: filterList,
                // onRefresh: loadMostRecent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
