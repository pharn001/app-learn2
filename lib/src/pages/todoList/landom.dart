import 'package:flutter/material.dart';
import 'dart:math';

class Mytodo extends StatefulWidget {
  const Mytodo({super.key});

  @override
  State<Mytodo> createState() => _MytodoState();
}

class _MytodoState extends State<Mytodo> {
  Color _bgColor = Colors.white;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Todo List")),
      body: AnimatedContainer(
        duration: Duration(seconds: 1),
        color: _bgColor, // ນຳຕົວປ່ຽນສີມາໃຊ້ບ່ອນນີ້
        width: double.infinity,
        height: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("ສົມພານໃງ ",style: TextStyle(fontSize: 50,fontFamily: 'Lao_SomVang', fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: _handlechenge,
                child: Text("Change Color"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handlechenge() {
    setState(() {
      _bgColor = Color.fromARGB(
        255,
        Random().nextInt(256),
        Random().nextInt(256),
        Random().nextInt(256),
      );
    });
  }
}
