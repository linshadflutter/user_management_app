import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:user_management_app/models/user%20models.dart';


class UserProvider extends ChangeNotifier {
  List<UserModel> _allUsers = [];
  List<UserModel> _users = [];

  List<UserModel> get users => _users;

  // 🔥 Load users on app start
  Future<void> loadUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString("users");

    if (data != null) {
      List decoded = jsonDecode(data);
      _allUsers =
          decoded.map((e) => UserModel.fromJson(e)).toList();
      _users = List.from(_allUsers);
      notifyListeners();
    }
  }

  // 🔥 Save users
  Future<void> saveUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final data =
        jsonEncode(_allUsers.map((e) => e.toJson()).toList());
    await prefs.setString("users", data);
  }

  // ➕ Add user
  void addUser(UserModel user) {
    _allUsers.add(user);
    _users = List.from(_allUsers);
    saveUsers(); // 🔥 SAVE
    notifyListeners();
  }

  // 🔍 Search
  List<UserModel> searchUser(String query) {
    return _users
        .where((u) =>
            u.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  // 🔽 Sorting
  void sortAll() {
    _users = List.from(_allUsers);
    notifyListeners();
  }

  void sortElder() {
    _users = _allUsers.where((u) => u.age > 60).toList();
    notifyListeners();
  }

  void sortYounger() {
    _users = _allUsers.where((u) => u.age <= 60).toList();
    notifyListeners();
  }
}