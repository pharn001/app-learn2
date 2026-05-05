import 'package:flutter/material.dart';

Widget menuBlock(BuildContext context, String title, String routeName) {
  return GestureDetector(
    onTap: () {
      Navigator.pushNamed(
        context,routeName
      );
    },
    child: Container(
      width: 150,
      height: 100,
      margin: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Center(
        child: Text(
          title,
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    ),
  );
}