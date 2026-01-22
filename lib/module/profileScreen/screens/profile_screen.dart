import 'package:blog_app/core/provider/user_provider.dart';
import 'package:blog_app/utils/string/route_name.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile")),
      body: Center(
        child: Consumer<UserProvider>(
          builder: (context, userProvider, child) {
            if (userProvider.user == null) {
              return Center(
                child: ElevatedButton(
                  onPressed: () async {
                    await Navigator.pushNamed(context, RouteName.login);
                  },
                  child: Text("Login"),
                ),
              );
            }

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: CircleAvatar(
                    radius: 50,
                    child: Text(userProvider.user!.name.substring(0, 1)),
                  ),
                ),
                Text(userProvider.user!.name),

                Text(userProvider.user!.email),
                Text(userProvider.user!.phone),
              ],
            );
          },
        ),
      ),
    );
  }
}
