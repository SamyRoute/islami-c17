import 'package:flutter/material.dart';
import 'package:islami_c17/providers/most_recent_provider.dart';
import 'package:islami_c17/screens/home_screen.dart';
import 'package:islami_c17/screens/quran_tab/sura_details_screen.dart';
import 'package:islami_c17/utils/app_colors.dart';
import 'package:islami_c17/utils/app_text_styles.dart';
import 'package:provider/provider.dart';

main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MostRecentProvider(),
      child: MaterialApp(
        darkTheme: ThemeData(),
        theme: ThemeData(
          scaffoldBackgroundColor: AppColors.blackColor,
          appBarTheme: AppBarTheme(
            backgroundColor: AppColors.blackColor,
            centerTitle: true,
            foregroundColor: AppColors.primaryColor,
            titleTextStyle: AppTextStyles.bold20Primary,
          ),
          textTheme: TextTheme(
            headlineMedium: TextStyle(
              fontFamily: "Janna LT",
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        themeMode: ThemeMode.light,
        initialRoute: HomeScreen.routeName,
        debugShowCheckedModeBanner: false,
        routes: {
          HomeScreen.routeName: (_) => HomeScreen(),
          SuraDetailsScreen.routeName: (_) => SuraDetailsScreen(),
        },
      ),
    );
  }
}
