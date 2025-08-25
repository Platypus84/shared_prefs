import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

SharedPreferences? _prefs;

Future<void> initSharedPrefs() async {
  _prefs = await SharedPreferences.getInstance();
}

Future<bool> saveText(String key, String value) async {
  try {
    return _prefs!.setString(key, value);
  } catch (e) {
    debugPrint("Fehler beim Speichern von $key: $e");
    return false;
  }
}

String loadText(String key) {
  return 'Hallo ${_prefs?.getString(key)} 🙂';
}

Future<bool> setAppMode(String key, bool value) async {
  try {
    return _prefs!.setBool(key, value);
  } catch (e) {
    debugPrint("Fehler beim Speichern von $key: $e");
    return false;
  }
}

bool getAppMode(String key) {
  return _prefs?.getBool(key) ?? false;
}
