import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _selectedMethod = 'credit_card';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment'),
        backgroundColor: AppColors.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            RadioListTile<String>(
              title: const Text('Credit Card'),
              value: 'credit_card',
              groupValue: _selectedMethod,
              onChanged: (value) => setState(() => _selectedMethod = value!),
            ),
            RadioListTile<String>(
              title: const Text('Debit Card'),
              value: 'debit_card',
              groupValue: _selectedMethod,
              onChanged: (value) => setState(() => _selectedMethod = value!),
            ),
            RadioListTile<String>(
              title: const Text('Apple Pay'),
              value: 'apple_pay',
              groupValue: _selectedMethod,
              onChanged: (value) => setState(() => _selectedMethod = value!),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
              ),
              onPressed: () => Navigator.pop(context),
              child: const Text('Continue'),
            ),
          ],
        ),
      ),
    );
  }
}
