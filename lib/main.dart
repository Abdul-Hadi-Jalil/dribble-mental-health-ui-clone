import 'package:dribble_mental_health_ui_clone/app.dart';
import 'package:dribble_mental_health_ui_clone/screens/home_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dribble Mental Health app ui clone',
      home: const HomeScreen(),
    );
  }
}
