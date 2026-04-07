import 'package:flutter/material.dart';

class Page2Screen extends StatelessWidget {
  const Page2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Page 2'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Nguyễn Văn Hưng-645101029', style: TextStyle(fontSize: 20)),
            const Text('Màn hình Page 2', style: TextStyle(fontSize: 20)),
            const SizedBox(height: 24),

            // Nút Next bình thường
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/page1');
              },
              child: const Text('Next'),
            ),
            const SizedBox(height: 16),

            // Nút Go Home → xóa hết stack về Home
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                // popUntil → pop liên tục cho đến khi gặp route '/'
                Navigator.popUntil(
                  context,
                  ModalRoute.withName('/'),
                );
              },
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    );
  }
}