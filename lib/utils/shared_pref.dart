import 'package:shared_preferences/shared_preferences.dart';

class SharedPref {
  static saveNewSuraList(int newIndex) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> mostList =
        prefs.getStringList(SharedPrefsKeys.mostRecentKey) ?? [];
    mostList.remove(newIndex.toString());
    mostList.insert(0, newIndex.toString());
    if (mostList.length > 5) {
      mostList = mostList.sublist(0, 5);
    }
    await prefs.setStringList(SharedPrefsKeys.mostRecentKey, mostList);
  }

  static Future<List<int>> getMostRecentList() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> mostRecentAsString =
        prefs.getStringList(SharedPrefsKeys.mostRecentKey) ?? [];
    List<int> mostRecentAsInt = mostRecentAsString.map((element) {
      return int.parse(element);
    }).toList();

    return mostRecentAsInt;
  }
}

class SharedPrefsKeys {
  static const String mostRecentKey = "most-resent";
}
