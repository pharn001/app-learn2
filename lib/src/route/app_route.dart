

import 'package:flutter/material.dart';
import 'package:flutter_application_1/src/pages/call_list/call_list_pate.dart';
import 'package:flutter_application_1/src/pages/count/count.dart';
import 'package:flutter_application_1/src/pages/home/home_page.dart';
import 'package:flutter_application_1/src/pages/login/login_page.dart';
import 'package:flutter_application_1/src/pages/office/page.dart';
import 'package:flutter_application_1/src/pages/todoList/todolist.dart';

class AppRoute {
  static const String login = "/";
  static const String home = "/home";
  static const String counter = "/counter";
  static const String todolist = "/todolist";
  static const String callList = "/callList";
  static const String office = "/office";
  static Map<String, WidgetBuilder> get routes => {
        login: (context) => const LoginPage(),
        home: (context) => const HomePage(),
        counter: (context) => const CounterPage(),
        todolist: (context) => const TodoListApp(),
        callList: (context) => const ContactListScreen(),
        office: (context) => const ShopHomePage(),
      };
}