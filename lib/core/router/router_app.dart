import 'package:blog_app/core/model/post_model.dart';
import 'package:blog_app/module/authScreens/screens/login_screen.dart';
import 'package:blog_app/module/authScreens/screens/register_screen.dart';
import 'package:blog_app/module/favoriteScreen/screens/favorite_screen.dart';
import 'package:blog_app/module/homeNavigator/screens/home_navigator.dart';
import 'package:blog_app/module/postDetailScreen/screens/post_details_screen.dart';
import 'package:blog_app/module/profileScreen/screens/profile_screen.dart';
import 'package:blog_app/utils/string/route_name.dart';
import 'package:flutter/material.dart';

class RouterApp {
  Route getRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteName.initial:
        return MaterialPageRoute(builder: (context) => HomeNavigator());
      case RouteName.home:
        return MaterialPageRoute(builder: (context) => HomeNavigator());
      case RouteName.postDetails:
        return MaterialPageRoute(
          builder: (context) =>
              PostDetailsScreen(post: settings.arguments as PostModel),
        );
      case RouteName.login:
        return MaterialPageRoute(builder: (context) => LoginScreen());
      case RouteName.register:
        return MaterialPageRoute(builder: (context) => RegisterScreen());
      case RouteName.favorite:
        return MaterialPageRoute(builder: (context) => FavoriteScreen());
      case RouteName.profile:
        return MaterialPageRoute(builder: (context) => ProfileScreen());
      default:
        return MaterialPageRoute(builder: (context) => HomeNavigator());
    }
  }
}
