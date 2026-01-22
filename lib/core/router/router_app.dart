import 'package:blog_app/core/model/postModel.dart';
import 'package:blog_app/core/model/userModel.dart';
import 'package:blog_app/module/favorite/favoriteScreen.dart';
// import 'package:blog_app/module/authScreens/registerScreen.dart';
// import 'package:blog_app/module/authScreens/signInSreen.dart';
import 'package:blog_app/module/home/home.dart';
import 'package:blog_app/module/postDetailScreen/postDetailsScreen.dart';
import 'package:blog_app/module/userDetails/userDetails.dart';
import 'package:blog_app/module/usersScreen/usersScreen.dart';
import 'package:blog_app/utils/string/routeName.dart';
import 'package:flutter/material.dart';

class RouterApp {
  Route getRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteName.initial:
        return MaterialPageRoute(builder: (context) => Home());
      case RouteName.home:
        return MaterialPageRoute(builder: (context) => Home());
      // case RouteName.signIn:
      //   return MaterialPageRoute(builder: (context) => SignInScreen());
      // case RouteName.register:
      //   return MaterialPageRoute(builder: (context) => RegisterScreen());
      case RouteName.users:
        return MaterialPageRoute(builder: (context) => UsersScreen());
      case RouteName.postDetails:
        return MaterialPageRoute(
          builder: (context) =>
              PostDetailsScreen(post: settings.arguments as PostModel),
        );
      case RouteName.favorite:
        return MaterialPageRoute(builder: (context) => FavoriteScreen());
      case RouteName.userDetails:
        return MaterialPageRoute(
          builder: (context) =>
              UserDetails(user: settings.arguments as UserModel),
        );
      default:
        return MaterialPageRoute(builder: (context) => Home());
    }
  }
}
