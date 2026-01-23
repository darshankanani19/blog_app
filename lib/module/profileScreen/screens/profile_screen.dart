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
      body: Consumer<UserProvider>(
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

          return ListView(
            children: [
              Center(
                child: CircleAvatar(
                  radius: 50,
                  child: Text(
                    userProvider.user!.name.substring(0, 1),
                    style: TextStyle(fontSize: 30),
                  ),
                ),
              ),
              SizedBox(height: 32),

              Container(
                width: MediaQuery.of(context).size.width * 0.9,
                height: 30,
                padding: EdgeInsets.only(left: 16),
                decoration: BoxDecoration(
                  color: Colors.blueGrey.shade100,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(15),
                    topRight: Radius.circular(15),
                  ),
                ),
                child: Text(
                  userProvider.user!.name,
                  style: TextStyle(
                    color: Colors.blueGrey,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 8),
              Container(
                width: MediaQuery.of(context).size.width * 0.9,
                height: 60,
                padding: EdgeInsets.only(left: 16),

                decoration: BoxDecoration(
                  color: Colors.blueGrey.shade50,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Icon(Icons.email, color: Colors.blueGrey),
                    SizedBox(height: 4),
                    Text(
                      userProvider.user!.email,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                        color: Colors.blueGrey,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8),

              Container(
                width: MediaQuery.of(context).size.width * 0.9,
                height: 60,
                padding: EdgeInsets.only(left: 16),
                decoration: BoxDecoration(
                  color: Colors.blueGrey.shade50,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,

                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.phone, color: Colors.blueGrey),
                    SizedBox(height: 4),
                    Text(
                      userProvider.user!.phone,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                        color: Colors.blueGrey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
