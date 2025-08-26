import 'package:flutter/material.dart';
import 'package:user_app/pages/RideMapPage/choose_vehicle.dart';
import 'package:user_app/pages/RideMapPage/ride_map_page.dart';
import 'package:user_app/pages/authentication/login_screen.dart';
import 'package:user_app/pages/authentication/otp_verification.dart';
import 'package:user_app/pages/authentication/phone_number_checker.dart';
import 'package:user_app/pages/authentication/signup_screen.dart';
import 'package:user_app/pages/bottom_navigation_screen/account_page.dart';
import 'package:user_app/pages/bottom_navigation_screen/activity_page.dart';
import 'package:user_app/pages/bottom_navigation_screen/bottom_screen.dart';
import 'package:user_app/pages/bottom_navigation_screen/home_page.dart';
import 'package:user_app/pages/bottom_navigation_screen/services_page.dart';
import 'package:user_app/pages/edit/edit_screen.dart';
import 'package:user_app/pages/settigs/settings_screen.dart';
import 'package:user_app/pages/splash/splash_page.dart';

class AppRoutes{
  static const String splash_page = '/';
  static const String phone_number_checker_page = '/phone_number_checker_page';
  static const String otp_verification_page = '/otp_verification_page';
  static const String login_screen = '/login_screen';
  static const String signup_screen = '/signup_screen';
  static const String bottom_screen = '/bottom_screen';
  static const String home_page = '/home_page';
  static const String services_page = '/services_page';
  static const String activity_page = '/activity_page';
  static const String account_page = '/account_page';
  static const String ride_map_page = '/ride_map_page';
  static const String choose_vehicle_page = '/choose_vehicle_page';
  static const String edit_page = '/edit_page';
  static const String settings_page = '/settings_page';

  static Map<String, Widget Function(BuildContext)> getRoutes()=>{
    splash_page : (context) => SplashPage(),
    phone_number_checker_page : (context) => PhoneNumberChecker(),
    otp_verification_page : (context) => OtpVerification(),
    login_screen : (context) => LoginScreen(),
    signup_screen : (context) => SignupScreen(),
    bottom_screen : (context) => BottomScreen(),
    home_page : (context) => HomePage(),
    services_page : (context) => ServicesPage(),
    activity_page : (context) => ActivityPage(),
    account_page : (context) => AccountPage(),
    ride_map_page : (context) => RideMapPage(),
    choose_vehicle_page : (context) => ChooseVehicle(),
    edit_page : (context) => EditProfileScreen(),
    settings_page : (context) => SettingsScreen(),
  };
}