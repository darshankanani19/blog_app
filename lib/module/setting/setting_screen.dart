import 'package:blog_app/core/provider/auth_provider.dart';
import 'package:blog_app/core/provider/screen_provider.dart';
import 'package:blog_app/core/provider/user_provider.dart';
import 'package:blog_app/module/setting/widgets/setting_menu_card.dart';
import 'package:blog_app/utils/string/route_name.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            SizedBox(height: 36),
            SettingMenuCard(
              icon: Icons.person,
              title: "Profile",
              onTap: () {
                Provider.of<UserProvider>(context, listen: false).currentUser();
                Navigator.pushNamed(context, RouteName.profile);
              },
            ),
            SizedBox(height: 8),

            SettingMenuCard(
              icon: Icons.favorite,
              title: "Favorite",
              onTap: () {
                Provider.of<ScreenProvider>(context, listen: false).changeIndex(1);
                
                Navigator.pushNamed(context, RouteName.favorite);
              },
            ),
            SizedBox(height: 8),

            SettingMenuCard(
              icon: Icons.logout,
              title: "Logout",
              onTap: () async {
                Navigator.popUntil(context, (route) => route.isFirst);
                await context.read<AuthProvider>().logout();
              },
            ),
          ],
        ),
      ),
    );
  }
}
