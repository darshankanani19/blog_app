// import 'package:blog_app/core/provider/authProvider.dart';
import 'dart:io';

import 'package:blog_app/core/provider/postProvider.dart';
import 'package:blog_app/core/provider/userProvider.dart';
import 'package:blog_app/core/router/Route.dart';
import 'package:blog_app/utils/string/routeName.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Required for Windows / Linux / macOS
  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => PostProvider()),
        // ChangeNotifierProvider(create: (_) => Authprovider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: RouteName.initial,
      onGenerateRoute: RouterApp().getRoute,
    );
  }
}
