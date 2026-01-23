import 'package:blog_app/core/provider/auth_provider.dart';
import 'package:blog_app/core/provider/screen_provider.dart';
import 'package:blog_app/module/authScreens/screens/login_screen.dart';
import 'package:blog_app/module/favorite/screens/favorite_screen.dart';
import 'package:blog_app/module/homeScreen/screens/home_screen.dart';
import 'package:blog_app/module/setting/screens/setting_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeNavigator extends StatefulWidget {
  const HomeNavigator({super.key});

  @override
  State<HomeNavigator> createState() => _HomeNavigatorState();
}

class _HomeNavigatorState extends State<HomeNavigator> {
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
        return authProvider.isLoggedIn
            ? Scaffold(
                body: Consumer<ScreenProvider>(
                  builder: (context, screenProvider, child) {
                    return IndexedStack(
                      index: screenProvider.initialIndex,
                      children: [
                        HomeScreen(),
                        FavoriteScreen(),
                        SettingScreen(),
                      ],
                    );
                  },
                ),
                bottomNavigationBar: BottomNavigationBar(
                  currentIndex: context.watch<ScreenProvider>().initialIndex,
                  onTap: (index) {
                    context.read<ScreenProvider>().changeIndex(index);
                  },
                  items: [
                    BottomNavigationBarItem(
                      icon: Icon(Icons.home),
                      label: "home",
                    ),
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
              )
            : LoginScreen();
      },
    );
  }
}
