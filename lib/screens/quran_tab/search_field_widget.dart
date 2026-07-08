import 'package:flutter/material.dart';
import 'package:islami_c17/utils/app_assets.dart';
import 'package:islami_c17/utils/app_colors.dart';

import '../../utils/app_text_styles.dart';

class SearchField extends StatelessWidget {
  final void Function(String)? onChanged;

  const SearchField({super.key, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: (text) {
        onChanged!(text);
      },
      style: AppTextStyles.bold20white,
      decoration: InputDecoration(
        prefixIcon: Image.asset(
          AppAssets.quranIcon,
          color: AppColors.primaryColor,
        ),
        prefixIconColor: AppColors.primaryColor,
        labelText: "Sura Name",
        labelStyle: AppTextStyles.bold16white,
        // hintText: "Sura Name",
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(
            color: AppColors.primaryColor,
            width: 2,
            style: BorderStyle.solid,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(
            color: AppColors.primaryColor,
            width: 2,
            style: BorderStyle.solid,
          ),
        ),
      ),
    );
  }
}
