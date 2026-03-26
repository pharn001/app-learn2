

import 'package:flutter/material.dart';
import 'package:flutter_application_1/src/pages/count/count.dart';
import 'package:flutter_application_1/src/pages/home/home_page.dart';
import 'package:flutter_application_1/src/pages/login/login_page.dart';

class AppRoute {
  static const String login = "/";
  static const String home = "/home";
  static const String counter = "/counter";

  static Map<String, WidgetBuilder> get routes => {
        login: (context) => const LoginPage(),
        home: (context) => const HomePage(),
        counter: (context) => const CounterPage(),
      };
}