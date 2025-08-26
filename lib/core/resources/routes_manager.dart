import 'package:evently_hti_sun/features/authentication/login/login_screen.dart';
import 'package:evently_hti_sun/features/authentication/register/register_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

abstract class RoutesManager{
  static const String register = "/register";
  static const String login = "/login";

  static Route? getRoute(RouteSettings settings){
    switch(settings.name){
      case register:{
        return CupertinoPageRoute(builder: (context) => RegisterScreen(),);
      }

      case login:{
        return CupertinoPageRoute(builder: (context) => LoginScreen(),);
      }
    }
  }

}