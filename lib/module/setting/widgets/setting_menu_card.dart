import 'package:flutter/material.dart';

// ignore: must_be_immutable
class SettingMenuCard extends StatelessWidget {
  IconData? icon;
  String? title;
  VoidCallback? onTap;
  SettingMenuCard({
    super.key,
    required this.icon,
    this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: SizedBox(
          child: ListTile(
            leading: Icon(icon),
            title: Text(title ?? ""),
            trailing: Icon(Icons.arrow_forward),
          ),
        ),
      ),
    );
  }
}
