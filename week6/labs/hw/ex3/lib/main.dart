import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

enum Product {
  dart('Dart', 'The programming language used by Flutter.', 'assets/dart.png'),
  flutter(
    'Flutter',
    'A toolkit for building beautiful apps.',
    'assets/flutter.png',
  ),
  firebase(
    'Firebase',
    'A platform for building mobile applications.',
    'assets/firebase.png',
  );

  const Product(this.title, this.description, this.imagePath);

  final String title;
  final String description;
  final String imagePath;
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProductsPage(),
    );
  }
}

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      backgroundColor: Colors.blue,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ProductCard(product: Product.dart),
          ProductCard(product: Product.flutter),
          ProductCard(product: Product.firebase),
        ],
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Image.asset(product.imagePath, width: 70, height: 70),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(product.description),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
