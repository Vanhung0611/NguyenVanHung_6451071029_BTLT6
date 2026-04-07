import 'package:flutter/material.dart';
import '../views/home_screen.dart';
import '../views/page1_screen.dart';
import '../views/page2_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stack Management',
      debugShowCheckedModeBanner: false,
      // Cần Named Routes vì popUntil dùng tên route
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/page1': (context) => const Page1Screen(),
        '/page2': (context) => const Page2Screen(),
      },
    );
  }
}