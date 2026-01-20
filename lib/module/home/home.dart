import 'package:blog_app/module/favorite/favoriteScreen.dart';
import 'package:blog_app/module/homeScreen/homeScreen.dart';
import 'package:blog_app/module/setting/settingScreen.dart';
import 'package:blog_app/module/usersScreen/usersScreen.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int initialIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: initialIndex,
        children: [HomeScreen(), SettingScreen(), SettingScreen()],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: initialIndex,
        onTap: (index) {
          setState(() {
            initialIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "settings",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "settings",
          ),
        ],
      ),
    );
  }
}
