import 'package:blog_app/core/provider/userProvider.dart';
import 'package:blog_app/module/usersScreen/widget/userCard.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Users Screen")),
      body: FutureBuilder(
        future: Provider.of<UserProvider>(context, listen: false).getAllUser(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }
          return ListView.builder(
            itemCount: Provider.of<UserProvider>(context).users.length,
            itemBuilder: (context, index) {
              return UserCard(
                user: Provider.of<UserProvider>(context).users[index],
              );
            },
          );
        },
      ),
    );
  }
}
