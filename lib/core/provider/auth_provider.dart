import 'package:blog_app/core/model/users_model.dart';
import 'package:blog_app/core/storage/sqlLiteService.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;
  Future<void> login(String email, String password) async {
    _isLoggedIn = await DatabaseHelper.login(email, password);
    SharedPreferences storage = await SharedPreferences.getInstance();
    await storage.setBool('isLoggedIn', _isLoggedIn);
    await storage.setString(
      'userId',
      (await DatabaseHelper.getUser(email, password)).toString(),
    );
    notifyListeners();
  }

  Future<void> logout() async {
    _isLoggedIn = false;
    SharedPreferences storage = await SharedPreferences.getInstance();
    await storage.setBool('isLoggedIn', _isLoggedIn);
    await storage.remove('userId');
    notifyListeners();
  }

  Future<void> checkLoginStatus() async {
    SharedPreferences storage = await SharedPreferences.getInstance();
    _isLoggedIn = storage.getBool('isLoggedIn') ?? false;
    notifyListeners();
  }

  Future<void> register(
    String name,
    String email,
    String password,
    String phone,
  ) async {
    SharedPreferences storage = await SharedPreferences.getInstance();
    await DatabaseHelper.insertUser(
      UsersModel(name: name, email: email, phone: phone, password: password),
    );
    _isLoggedIn = true;
    await storage.setBool('isLoggedIn', _isLoggedIn);
    await storage.setString(
      'userId',
      (await DatabaseHelper.getUser(email, password)).toString(),
    );
    notifyListeners();
  }
}
