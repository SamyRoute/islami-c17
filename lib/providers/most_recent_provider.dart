import 'package:flutter/cupertino.dart';
import 'package:islami_c17/utils/shared_pref.dart';

class MostRecentProvider extends ChangeNotifier {
  //data
  List<int> mostRecent = [];

  //change data
  getMostRecent() async {
    mostRecent = await SharedPref.getMostRecentList();
    print("mostRecent");
    notifyListeners();
  }
}
