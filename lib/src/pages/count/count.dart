import 'package:flutter/material.dart';
import 'package:flutter_application_1/src/pages/bloc/login/bloc/login_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text("Sompharn vangvern C-CS2-PM2"),
        centerTitle: true,
        elevation: 0,
      ),

      body: Center(
        child: Card(
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                
                const Text(
                  "Counter",
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 10),

                /// 🔥 Count
                BlocBuilder<LoginBloc, LoginState>(
                  builder: (context, state) {
                    return Text(
                      "${state.count}",
                      style: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    );
                  },
                ),

                const SizedBox(height: 20),

                /// 🔘 Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    /// ➖
                    FloatingActionButton(
                      heroTag: "btn1",
                      backgroundColor: Colors.red,
                      onPressed: () {
                        context.read<LoginBloc>().add(
                              const LoginRemoveEvent(),
                            );
                      },
                      child: const Icon(Icons.remove),
                    ),

                    const SizedBox(width: 20),

                    /// ➕
                    FloatingActionButton(
                      heroTag: "btn2",
                      backgroundColor: Colors.green,
                      onPressed: () {
                        context.read<LoginBloc>().add(
                              const LoginAddEvent(),
                            );
                      },
                      child: const Icon(Icons.add),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}