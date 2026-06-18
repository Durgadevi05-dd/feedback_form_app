import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_model.dart';

class AuthService {

static const String usersKey = "users";

static Future<bool> registerUser(
UserModel user) async {


final prefs =
    await SharedPreferences.getInstance();

List<String> users =
    prefs.getStringList(usersKey) ?? [];

bool exists = users.any((item) {

  final data = UserModel.fromJson(
    jsonDecode(item),
  );

  return data.email.toLowerCase() ==
      user.email.toLowerCase();
});

if (exists) {
  return false;
}

users.add(
  jsonEncode(user.toJson()),
);

await prefs.setStringList(
  usersKey,
  users,
);

return true;


}

static Future<bool> loginUser(
String email,
String password) async {


final prefs =
    await SharedPreferences.getInstance();

List<String> users =
    prefs.getStringList(usersKey) ?? [];

for (var item in users) {

  final user = UserModel.fromJson(
    jsonDecode(item),
  );

  if (user.email.toLowerCase() ==
          email.toLowerCase() &&
      user.password == password) {
    return true;
  }
}

return false;


}

static Future<bool> emailExists(
String email) async {


final prefs =
    await SharedPreferences.getInstance();

List<String> users =
    prefs.getStringList(usersKey) ?? [];

for (var item in users) {

  final user = UserModel.fromJson(
    jsonDecode(item),
  );

  if (user.email.toLowerCase() ==
      email.toLowerCase()) {
    return true;
  }
}

return false;


}

static Future<bool> updatePassword(
String email,
String newPassword) async {


final prefs =
    await SharedPreferences.getInstance();

List<String> users =
    prefs.getStringList(usersKey) ?? [];

for (int i = 0;
    i < users.length;
    i++) {

  final user = UserModel.fromJson(
    jsonDecode(users[i]),
  );

  if (user.email.toLowerCase() ==
      email.toLowerCase()) {

    final updatedUser =
        UserModel(
      name: user.name,
      email: user.email,
      password: newPassword,
    );

    users[i] = jsonEncode(
      updatedUser.toJson(),
    );

    await prefs.setStringList(
      usersKey,
      users,
    );

    return true;
  }
}

return false;


}
}
