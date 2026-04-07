import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // GlobalKey để điều khiển Form (validate, save, reset)
  final _formKey = GlobalKey<FormState>();

  // Controller để đọc giá trị TextField
  final _usernameController = TextEditingController();

  @override
  void dispose() {
    // Giải phóng bộ nhớ khi widget bị xóa
    _usernameController.dispose();
    super.dispose();
  }

  void _goToProfile() {
    // Kiểm tra validate trước khi navigate
    if (_formKey.currentState!.validate()) {
      Navigator.pushNamed(
        context,
        '/profile',
        arguments: _usernameController.text.trim(), // Gửi username sang Profile
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey, // Gắn key vào Form
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Nhập tên người dùng',
                style: TextStyle(fontSize: 18),
              ),
              const Text(
                'Nguyễn Văn Hưng - 6451071029',
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 16),

              // TextFormField có validate
              TextFormField(
                controller: _usernameController,
                decoration: const InputDecoration(
                  labelText: 'Username',
                  border: OutlineInputBorder(),
                  hintText: 'Nhập tên của bạn...',
                ),
                validator: (value) {
                  // Validate: không được để trống
                  if (value == null || value.trim().isEmpty) {
                    return 'Tên không được để trống!';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              ElevatedButton(
                onPressed: _goToProfile,
                child: const Text('Go to Profile'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}