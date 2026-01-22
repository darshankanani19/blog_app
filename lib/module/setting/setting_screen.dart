import 'package:blog_app/core/provider/auth_provider.dart';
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
      appBar: AppBar(title: const Text("Settings")),
      body: ListView(
        children: [
          settingMenuCard(
            icon: Icons.person,
            title: "Profile",
            onTap: () {
              Provider.of<UserProvider>(context, listen: false).currentUser();
              Navigator.pushNamed(context, RouteName.profile);
            },
          ),
          settingMenuCard(
            icon: Icons.logout,
            title: "Logout",
            onTap: () {
              context.read<AuthProvider>().logout();
              Navigator.pushNamed(context, RouteName.initial);
            },
          ),
        ],
      ),
    );
  }
}
