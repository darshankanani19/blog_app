import 'package:blog_app/core/provider/auth_provider.dart';
import 'package:blog_app/core/provider/user_provider.dart';
import 'package:blog_app/module/profileScreen/widgets/profile_info_card.dart';
import 'package:blog_app/utils/string/route_name.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text("Profile",style: TextStyle(color: Colors.white)),
        elevation: 0,
        backgroundColor: Colors.blueGrey.shade700,
      ),
      body: Consumer<UserProvider>(
        builder: (context, userProvider, child) {
          if (userProvider.user == null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.person_outline,
                    size: 80,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'No User Logged In',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () async {
                      await Navigator.pushNamed(context, RouteName.login);
                    },
                    icon: const Icon(Icons.login),
                    label: const Text('Login'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueGrey.shade700,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 12,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }

          final isMobile = MediaQuery.of(context).size.width < 600;
          final avatarRadius = isMobile ? 50.0 : 60.0;
          final nameSize = isMobile ? 20.0 : 24.0;
          final emailSize = isMobile ? 12.0 : 14.0;
          final headerPadding = isMobile ? 24.0 : 32.0;

          return SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.blueGrey.shade700,
                        Colors.blueGrey.shade500,
                      ],
                    ),
                  ),
                  padding: EdgeInsets.symmetric(vertical: headerPadding),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: avatarRadius,
                        backgroundColor: Colors.white,
                        child: Text(
                          userProvider.user!.name.substring(0, 1).toUpperCase(),
                          style: TextStyle(
                            fontSize: avatarRadius * 0.8,
                            fontWeight: FontWeight.bold,
                            color: Colors.blueGrey.shade700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          userProvider.user!.name,
                          style: TextStyle(
                            fontSize: nameSize,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            overflow: TextOverflow.ellipsis,
                          ),
                          maxLines: 1,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          userProvider.user!.email,
                          style: TextStyle(
                            fontSize: emailSize,
                            color: Colors.white70,
                            overflow: TextOverflow.ellipsis,
                          ),
                          maxLines: 1,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(isMobile ? 12 : 20),
                  child: Column(
                    children: [
                      ProfileInfoCard(
                        icon: Icons.email_outlined,
                        label: 'Email',
                        value: userProvider.user!.email,
                        color: Colors.blue,
                        isMobile: isMobile,
                      ),
                      const SizedBox(height: 12),
                      ProfileInfoCard(
                        icon: Icons.phone_outlined,
                        label: 'Phone',
                        value: userProvider.user!.phone,
                        color: Colors.green,
                        isMobile: isMobile,
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: isMobile ? double.infinity : 300,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            context.read<AuthProvider>().logout();
                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              RouteName.login,
                              (route) => false,
                            );
                          },
                          icon: const Icon(Icons.logout,color: Colors.white,),
                          label: const Text('Logout',style: TextStyle(color: Colors.white),),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red.shade600,
                            padding: EdgeInsets.symmetric(
                              vertical: isMobile ? 12 : 14,
                              horizontal: isMobile ? 16 : 20,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

