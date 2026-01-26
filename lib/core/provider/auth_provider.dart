import 'package:blog_app/core/model/users_model.dart';
import 'package:blog_app/core/provider/post_provider.dart';
import 'package:blog_app/core/storage/sql_lite_service.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;
  bool isLoading = false;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  static String? validateEmail(String? email) {
    if (email == null || email.isEmpty) {
      return "Email is required";
    }
    if (!RegExp(
      r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]+",
    ).hasMatch(email)) {
      return "Invalid email";
    }
    return null;
  }

  static String? validatePassword(String? password) {
    if (password == null || password.length < 8) {
      return "Password must be at least 8 characters";
    }
    return null;
  }

  static String? validateName(String? name) {
    if (name == null || name.isEmpty) {
      return "Name is required";
    }
    return null;
  }

  static String? validatePhone(String? phone) {
    if (phone == null || !RegExp(r'^\d{10}$').hasMatch(phone)) {
      return "Invalid phone number";
    }
    return null;
  }

  Future<void> login() async {
    isLoading = true;
    notifyListeners();
    _isLoggedIn = await DatabaseHelper.login(
      emailController.text,
      passwordController.text,
    );
    if (!_isLoggedIn) {
      isLoading = false;
      notifyListeners();
      return;
    }
    SharedPreferences storage = await SharedPreferences.getInstance();
    await storage.setBool('isLoggedIn', isLoggedIn);
    await storage.setInt(
      'userId',
      (await DatabaseHelper.getUserId(
        emailController.text,
        passwordController.text,
      )),
    );
    isLoading = false;
    notifyListeners();
  }

  Future<void> logout() async {
    _isLoggedIn = false;
    emailController.clear();
    passwordController.clear();
    nameController.clear();
    phoneController.clear();
    final storage = await SharedPreferences.getInstance();
    await storage.clear();
    PostProvider().clearData();
    notifyListeners();
  }

  Future<void> checkLoginStatus() async {
    isLoading = true;
    notifyListeners();
    SharedPreferences storage = await SharedPreferences.getInstance();
    _isLoggedIn = storage.getBool('isLoggedIn') ?? false;
    final savedUserId = storage.getInt('userId');
    if (savedUserId != null && savedUserId != 0) {
      _isLoggedIn = true;
    }
    isLoading = false;
    notifyListeners();
  }

  Future<void> register() async {
    isLoading = true;
    notifyListeners();
    SharedPreferences storage = await SharedPreferences.getInstance();
    try {
      await DatabaseHelper.insertUser(
        UsersModel(
          name: nameController.text,
          email: emailController.text,
          phone: phoneController.text,
          password: passwordController.text,
        ),
      );
    } catch (e) {
      isLoading = false;
      print(e);
      notifyListeners();
      return;
    }
    _isLoggedIn = true;
    await storage.setBool('isLoggedIn', isLoggedIn);
    await storage.setInt(
      'userId',
      (await DatabaseHelper.getUserId(
        emailController.text,
        passwordController.text,
      )),
    );
    isLoading = false;
    notifyListeners();
  }
}
