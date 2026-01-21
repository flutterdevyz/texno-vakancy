import 'package:shared_preferences/shared_preferences.dart';

class CacheService {
  static SharedPreferences? preferences;

  static Future<void> init() async {
    preferences ??= await SharedPreferences.getInstance();
  }

  /// Token
  static Future<void> saveToken(String data) async {
    await preferences!.setString("token", data);
  }

  static String getToken() {
    return preferences?.getString("token") ?? "";
  }

  static Future<void> removeToken() async {
    await preferences!.remove("token");
  }
}
