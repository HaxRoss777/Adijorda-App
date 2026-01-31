import 'package:adijorda/src/pages/home/home_page.dart';
import 'package:adijorda/src/pages/splash/splash_page.dart';
import 'package:adijorda/src/routes/routes.dart';
import 'package:flutter/material.dart';

abstract class Pages {
  static const String initial = Routes.splash;

  static final Map<String, Widget Function(BuildContext)> routes = {
    Routes.splash: (_) => SplashPage(),
    Routes.home: (_) => HomePage(),
  };
}
