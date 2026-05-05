import 'package:flutter/material.dart';
import 'package:flutter_application_1/src/pages/home/menuBlock.dart';
import 'package:flutter_application_1/src/route/app_route.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title:const Text("Home Page"),
      ),
      body: Container(
        color: Colors.grey[100],
        child:  Center(
          child: Wrap(
            children: [
              menuBlock(context, "Counter", AppRoute.counter),
              menuBlock(context, "Todolist", AppRoute.todolist),
              menuBlock(context, "Call List", AppRoute.callList),
              menuBlock(context, "Office", AppRoute.office),
            ],
          )
        ),
      ),
     
    );
  }
}