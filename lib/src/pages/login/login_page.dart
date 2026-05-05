import 'package:flutter/material.dart';
import 'package:flutter_application_1/src/models/user.dart';
import 'package:flutter_application_1/src/route/app_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/login/bloc/login_bloc.dart';

// ປ່ຽນຈາກ StatelessWidget ເປັນ StatefulWidget ເພື່ອໃຫ້ມັນຈື່ຄ່າ _count ໄດ້
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // ປະກາດ Controller ໄວ້ໃນ State ເພື່ອໃຫ້ມັນຄົງຄ່າໄວ້ຕະຫຼອດ
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  int _count = 0;

  @override
  void initState() {
    super.initState();
    _usernameController.text = "admin"; // ຕັ້ງຄ່າເລີ່ມຕົ້ນ
  }

  @override
  void dispose() {
    // ຕ້ອງປິດ Controller ເມື່ອບໍ່ໃຊ້ແລ້ວ ເພື່ອປ້ອງກັນ Memory Leak
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginBloc, LoginState>(
      listenWhen: (previous, current) => previous.isAuthen != current.isAuthen,
      listener: (context, state) {
        if (state.isAuthen) {
          Navigator.pushReplacementNamed(context, AppRoute.home);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Username or password is invalid")),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Login Page"),
          actions: [
            IconButton(
              onPressed: () {
                Navigator.pushNamed(context, AppRoute.counter);
              },
              icon: const Icon(Icons.home),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(18.0),
          child: SingleChildScrollView(
            // ໃສ່ກັນໄວ້ເວລາ Keyboard ເດັ້ງຂຶ້ນມາຈໍຈະບໍ່ Error
            child: Card(
              child: Container(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ..._buildTextFields(),
                    const SizedBox(height: 20),
                    ..._buildButtons(),
                    BlocBuilder<LoginBloc, LoginState>(
                      builder: (context, state) {
                        return Text(
                          "Is Authen: ${state.isAuthen}",
                          style: state.isAuthen
                              ? const TextStyle(color: Colors.green)
                              : const TextStyle(color: Colors.red),
                        );
                      },
                    ),
                    const Divider(), // ເສັ້ນຄັ່ນ
                    Row(
                      children: [
                        BlocBuilder<LoginBloc, LoginState>(
                          builder: (context, state) {
                            return Text(
                              "Count: ${state.count}",
                              style: const TextStyle(color: Colors.blue),
                            );
                          },
                        ),
                        IconButton(
                          onPressed: () {
                            context.read<LoginBloc>().add(const LoginAddEvent());
                          },
                          icon: const Icon(Icons.add),
                        ),
                        IconButton(
                          onPressed: () {
                            context.read<LoginBloc>().add(
                              const LoginRemoveEvent(),
                            );
                          },
                          icon: const Icon(Icons.remove),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _handleclickLogin() {
    final user = User(
      username: _usernameController.text,
      Password: _passwordController.text,
    );
    context.read<LoginBloc>().add(LoginAuthenticateEvent(user));
  }

  void _handleclickclear() {
    setState(() {
      _usernameController.clear();
      _passwordController.clear();
    });
  }

  // ປັບໃຫ້ return ເປັນ Widget ເພື່ອຄວາມຢືດຢຸ່ນ
  List<Widget> _buildButtons() {
    return [
      ElevatedButton(onPressed: _handleclickLogin, child: const Text("Login")),
      const SizedBox(height: 10),
      OutlinedButton(onPressed: _handleclickclear, child: const Text("Reset")),
    ];
  }

  List<Widget> _buildTextFields() {
    return [
      TextField(
        controller: _usernameController,
        decoration: const InputDecoration(labelText: "Username"),
      ),
      TextField(
        controller: _passwordController, // ຢ່າລືມໃສ່ Controller ໃຫ້ Password ນຳ
        obscureText: true, // ເຮັດໃຫ້ລະຫັດຜ່ານເປັນດອກຈັນ ****
        decoration: const InputDecoration(labelText: "Password"),
      ),
    ];
  }
}
