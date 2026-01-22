import 'package:blog_app/core/provider/auth_provider.dart';
import 'package:blog_app/core/provider/screen_provider.dart';
import 'package:blog_app/module/authScreens/screens/login_screen.dart';
import 'package:blog_app/module/favorite/favorite_screen.dart';
import 'package:blog_app/module/homeScreen/home_screen.dart';
import 'package:blog_app/module/setting/setting_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int initialIndex = 0;
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AuthProvider>().checkLoginStatus();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        if (!authProvider.isLoggedIn) {
          return LoginScreen();
        }
        return Scaffold(
          body: Consumer<ScreenProvider>(
            builder: (context, screenProvider, child) {
              return IndexedStack(
                index: screenProvider.initialIndex,
                children: [HomeScreen(), FavoriteScreen(), SettingScreen()],
              );
            },
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: context.watch<ScreenProvider>().initialIndex,
            onTap: (index) {
              context.read<ScreenProvider>().changeIndex(index);
            },
            items: [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "home"),
              BottomNavigationBarItem(
                icon: Icon(Icons.favorite),
                label: "Favorite",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.settings),
                label: "Settings",
              ),
            ],
          ),
        );
      },
    );
  }
}
