import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        // Nút back tự động xuất hiện vì HomeScreen còn trên stack
      ),
      body: const Center(
        child: Text(
          'About our company',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}