import 'package:flutter/material.dart';
import 'package:islami_c17/models/test_mixin.dart';
import 'package:islami_c17/screens/quran_tab/quran_tab_content.dart';
import 'package:islami_c17/utils/app_assets.dart';
import 'package:islami_c17/utils/app_colors.dart';

import 'hadeeth_tab/hadeeth_tab_content.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  static const String routeName = '/home';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with Logger {
  int selectedIndex = 0;
  final List<TabInfo> tabs = [
    TabInfo(
      iconPath: AppAssets.quranIcon,
      backgroundImage: "assets/images/Background.png",
      content: QuranTabContent(),
      label: "Quran",
    ),
    TabInfo(
      iconPath: AppAssets.hadeethIcon,
      backgroundImage: "assets/images/Background.png",
      content: HadeethTabContent(),
      label: "Hadeeth",
    ),
    TabInfo(
      iconPath: AppAssets.sebhaIcon,
      backgroundImage: "assets/images/Background.png",
      content: Container(),
      label: "sebha",
    ),
    TabInfo(
      iconPath: AppAssets.radioIcon,
      backgroundImage: "assets/images/Background.png",
      content: Container(),
      label: "Radio",
    ),
    TabInfo(
      iconPath: AppAssets.timeIcon,
      backgroundImage: "assets/images/Background.png",
      content: Container(),
      label: "Time",
    ),
  ];



  @override
  Widget build(BuildContext context) => Stack(
    children: [
      Image.asset(
        tabs[selectedIndex].backgroundImage,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
      ),
      Scaffold(
        backgroundColor: AppColors.transparentColor,
        bottomNavigationBar: NavigationBar(
          labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
          labelTextStyle: WidgetStateProperty.all(
            const TextStyle(color: Colors.white),
          ),
          onDestinationSelected: (int index) {
            setState(() {
              selectedIndex = index;
            });
          },
          indicatorColor: AppColors.blackColor.withOpacity(.6),
          selectedIndex: selectedIndex,
          backgroundColor: AppColors.primaryColor,

          destinations: List.generate(
            tabs.length,
            (index) => _buildNavigationDist(
              iconPath: tabs[index].iconPath,
              isSelected: selectedIndex == index,
              label: tabs[index].label,
            ),
          ),
        ),
        body: Column(
          children: [
            Image.asset(AppAssets.headerImage),
            tabs[selectedIndex].content,
          ],
        ),
      ),
    ],
  );

  NavigationDestination _buildNavigationDist({
    required String iconPath,
    required String label,
    required bool isSelected,
  }) => NavigationDestination(
    icon: _buildNavIcon(iconPath: iconPath, isSelected: false),
    label: label,
    selectedIcon: _buildNavIcon(iconPath: iconPath, isSelected: isSelected),
  );

  ImageIcon _buildNavIcon({
    required String iconPath,
    required bool isSelected,
  }) => ImageIcon(
    AssetImage(iconPath),
    color: isSelected ? Colors.white : AppColors.blackColor,
  );
}

class TabInfo {
  TabInfo({
    required this.iconPath,
    required this.backgroundImage,
    required this.content,
    required this.label,
  });

  final String iconPath;
  final String label;
  final String backgroundImage;
  final Widget content;
}
