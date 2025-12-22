import 'package:flutter/material.dart';
import 'package:islami_c17/utils/app_assets.dart';
import 'package:islami_c17/utils/app_text_styles.dart';

import '../../utils/app_colors.dart';

class MostRecentlyListview extends StatelessWidget {
  const MostRecentlyListview({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * .16,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => MostRecentlyItem(),
        separatorBuilder: (context, index) => SizedBox(width: 10),
        itemCount: 10,
      ),
    );
  }
}

class MostRecentlyItem extends StatelessWidget {
  const MostRecentlyItem({super.key});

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
              Text("Al-Anbiya", style: AppTextStyles.bold24black),
              Text("الأنبياء", style: AppTextStyles.bold24black),
              Text("112 Verses", style: AppTextStyles.bold14black),
            ],
          ),
          Image.asset(AppAssets.mostRecentlyImage),
        ],
      ),
    );
  }
}
