import 'package:shared_preferences/shared_preferences.dart';

class AppLaunchService {
  static const _hasLaunchedKey = 'has_launched_before';

  static Future<bool> isFirstLaunch() async {
    final prefs = await SharedPreferences.getInstance();
    return !(prefs.getBool(_hasLaunchedKey) ?? false);
  }

  static Future<void> markLaunched() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_hasLaunchedKey, true);
  }
}
