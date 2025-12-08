import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import 'dart:convert';

class AuthService {
  static const String userKey = 'registered_user';

  Future<void> registerUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(userKey, jsonEncode(user.toJson()));
  }

  Future<User?> getRegisteredUser() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(userKey);

    if (jsonString == null) return null;
    return User.fromJson(jsonDecode(jsonString));
  }

  bool loginAsAdmin(String username, String password) {
    return username == "admin" && password == "12345";
  }

  Future<bool> login(String username, String password) async {

    if (loginAsAdmin(username, password)) {
      return true;
    }

    final user = await getRegisteredUser();
    if (user == null) return false;

    return user.username == username && user.password == password;
  }
}
