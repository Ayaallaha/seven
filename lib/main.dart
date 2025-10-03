import 'package:flutter/material.dart';
import 'package:test1/Login/login_form_screen.dart';
import 'package:test1/Register/register_form_screen.dart';
import 'package:test1/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Auth Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // أكثر منظمة باستخدام المسارات المسماة
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/register': (context) => const RegisterScreen(),
        '/login': (context) => const LoginScreen(),
      },
    );
  }
}
String baseApi='http://10.5.49.57:8000';
