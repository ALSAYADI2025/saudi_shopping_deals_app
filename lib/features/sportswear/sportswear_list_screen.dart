import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class SportswearListScreen extends StatelessWidget {
  const SportswearListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sportswear List'),
        backgroundColor: AppColors.primary,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 6,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.sports_basketball),
              title: Text('Sportswear Item ${index + 1}'),
              subtitle: const Text('تفاصيل المنتج الرياضي'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () => Navigator.pushNamed(context, '/sportswear-details'),
            ),
          );
        },
      ),
    );
  }
}
