import 'package:blog_app/core/model/userModel.dart';
import 'package:blog_app/utils/string/routeName.dart';
import 'package:flutter/material.dart';

class UserCard extends StatelessWidget {
  final UserModel user;
  const UserCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(context).pushNamed(RouteName.userDetails, arguments: user);
      },
      child: Card(
        child: ListTile(title: Text(user.name), subtitle: Text(user.email)),
      ),
    );
  }
}
