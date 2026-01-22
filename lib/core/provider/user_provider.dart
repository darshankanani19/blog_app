import 'package:blog_app/core/model/users_model.dart';
import 'package:blog_app/core/storage/sql_lite_service.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProvider extends ChangeNotifier {
  UsersModel? user;

  Future<void> getUser(String id) async {
    user = await getUserFromDatabase(id);
    notifyListeners();
  }

  Future<void> currentUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final userId = prefs.getInt('userId');
    if (userId == null) return;
    user = await getUserFromDatabase(userId.toString());
    notifyListeners();
  }

  Future<UsersModel> getUserFromDatabase(String id) async {
    return await DatabaseHelper.getUserModel(id);
  }
}
