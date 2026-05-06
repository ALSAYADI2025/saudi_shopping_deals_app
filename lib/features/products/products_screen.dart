import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = [
      {
        'name': 'iPhone 15 Pro',
        'price': '4,999 ر.س',
        'offer': '10% off',
        'image': 'assets/images/iphone.jpg',
      },
      {
        'name': 'Samsung S24 Ultra',
        'price': '4,299 ر.س',
        'offer': '15% off',
        'image': 'assets/images/samsung.jpg',
      },
      {
        'name': 'MacBook Air',
        'price': '5,499 ر.س',
        'offer': '8% off',
        'image': 'assets/images/macbook.jpg',
      },
      {
        'name': 'Sony WH-1000XM5',
        'price': '1,299 ر.س',
        'offer': '20% off',
        'image': 'assets/images/headphones.jpg',
      },
      {
        'name': 'Apple Watch Series 9',
        'price': '1,899 ر.س',
        'offer': '12% off',
        'image': 'assets/images/watch.jpg',
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text('Products', style: TextStyle(color: AppColors.text)),
        iconTheme: const IconThemeData(color: AppColors.text),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: products.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final product = products[index];
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 12,
                ),
              ],
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  product['image']!,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 60,
                      height: 60,
                      color: AppColors.grey200,
                      child: const Icon(
                        Icons.broken_image,
                        color: AppColors.primary,
                      ),
                    );
                  },
                ),
              ),
              title: Text(
                product['name']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                product['offer']!,
                style: const TextStyle(color: AppColors.primary),
              ),
              trailing: Text(
                product['price']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              onTap: () => Navigator.pushNamed(
                context,
                '/details',
                arguments: product,
              ),
            ),
          );
        },
      ),
    );
  }
}
