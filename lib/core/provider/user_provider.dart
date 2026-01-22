import 'package:blog_app/core/model/userModel.dart';
import 'package:blog_app/core/model/users_model.dart';
import 'package:blog_app/core/storage/sqlLiteService.dart';
import 'package:flutter/material.dart';
import 'package:blog_app/core/Service/userService.dart';

class UserProvider extends ChangeNotifier {
  UserService _userService = UserService();
  List<UserModel> _users = [];
  List<UserModel> get users => _users;
  Future<void> getAllUser() async {
    _users = await _userService.getAllUser();
    notifyListeners();
  }

  Future<UserModel> getUser(int id) async {
    return await _userService.getUser(id);
  }

  // data base user
}
