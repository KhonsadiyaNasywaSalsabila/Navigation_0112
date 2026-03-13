import 'package:flutter/material.dart';
import 'package:navigation/auth/login.dart';
import 'package:navigation/main_layout.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  @override
  Widget build(BuildContext context) {
    return MainLayout(
      title: 'Register',
      showAppBar: false,
      child: Container(),
    );
  }
}