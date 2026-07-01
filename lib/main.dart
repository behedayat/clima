import 'package:clima/screens/setting.dart';
import 'package:flutter/material.dart';
import 'screens/home.dart';
import 'screens/manage_city.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Clima Luxe',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0B1220),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0B1220),
          elevation: 0,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const Home(),
        '/ManageCity': (context) => const ManageCity(),
        '/Settings': (context) => const Settings(),
      },
    );
  }
}