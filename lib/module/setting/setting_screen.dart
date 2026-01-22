import 'package:blog_app/core/provider/authProvider.dart';
import 'package:blog_app/utils/string/routeName.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: Center(child: Text("Settings")),
    );
  }
}
