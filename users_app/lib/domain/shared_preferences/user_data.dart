import 'package:shared_preferences/shared_preferences.dart';

class UserData {
  static String? name;
  static String? email;
  static String? phone;
  static String? id;

  static void clear() {
    name = null;
    email = null;
    phone = null;
    id = null;
  }

  static Future<void> saveToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('name', name ?? '');
    prefs.setString('email', email ?? '');
    prefs.setString('phone', phone ?? '');
    prefs.setString('id', id ?? '');
  }

  static Future<void> loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    name = prefs.getString('name');
    email = prefs.getString('email');
    phone = prefs.getString('phone');
    id = prefs.getString('id');
  }
}
