import 'package:flutter/material.dart';
import 'package:flutter_application_1/src/pages/bloc/login/bloc/login_bloc.dart';
import 'package:flutter_application_1/src/pages/login/login_page.dart';
import 'package:flutter_application_1/src/pages/todoList/landom.dart';
import 'package:flutter_application_1/src/pages/todoList/todoList.dart';
import 'package:flutter_application_1/src/route/app_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final navigatorState = GlobalKey<NavigatorState>();

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider<LoginBloc>(create: (context) => LoginBloc())],
      child: MaterialApp(
        title: "Home Page",
        routes: AppRoute.routes,
        navigatorKey: navigatorState,
      ),
    );
  }
}
