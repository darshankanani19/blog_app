import 'package:blog_app/core/model/users_model.dart';
import 'package:blog_app/core/storage/sql_lite_service.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProvider extends ChangeNotifier {
  UsersModel? user;

  Future<void> getUserId(String id) async {
    user = await getUserIdFromDatabase(id);
    notifyListeners();
  }

  Future<void> currentUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final userId = prefs.getInt('userId');
    if (userId == null) return;
    user = await getUserIdFromDatabase(userId.toString());
    notifyListeners();
  }

  Future<UsersModel> getUserIdFromDatabase(String id) async {
    return await DatabaseHelper.getUserIdModel(id);
  }

  void clearUser() {
    user = null;
    notifyListeners();
  }
}
