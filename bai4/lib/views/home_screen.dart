import 'package:flutter/material.dart';
import '../models/product.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});


  final List<Product> products = const [
    Product(name: 'Áo thun', price: 150000),
    Product(name: 'Quần jeans', price: 350000),
    Product(name: 'Giày sneaker', price: 500000),
    Product(name: 'Mũ lưỡi trai', price: 120000),
    Product(name: 'Túi xách', price: 280000),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh sách sản phẩm'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(

              title: Text(
                product.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),

              subtitle: Text(
                '${product.price.toStringAsFixed(0)} VNĐ',
              ),
              trailing: const Icon(Icons.arrow_forward_ios),


              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    // Truyền product vào DetailScreen qua constructor
                    builder: (_) => DetailScreen(product: product),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}