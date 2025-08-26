import 'package:flutter/material.dart';
import '../pages/authentication/login_screen.dart';
import '../pages/authentication/signup_screen.dart';
import '../pages/splash/splash_page.dart';


class AppRoutes{
  static const String splash_page = '/';
  static const String login_screen = '/login_screen';
  static const String signup_screen = '/signup_screen';
  static const String bottom_screen = '/bottom_screen';


  static Map<String, Widget Function(BuildContext)> getRoutes()=>{
    splash_page : (context) => SplashPage(),
    login_screen : (context) => LoginScreen(),
    signup_screen : (context) => SignupScreen(),

  };
}