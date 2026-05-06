import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class SportswearDetailsScreen extends StatelessWidget {
  const SportswearDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sportswear Details'),
        backgroundColor: AppColors.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'تفاصيل الملابس الرياضية',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text('وصف المنتج الرياضي هنا مع مقاسات وأسعار وميزات.'),
          ],
        ),
      ),
    );
  }
}
