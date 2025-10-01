import 'package:flutter/material.dart';

class ConfirmationPage extends StatelessWidget {
  final double totalAmount;

  const ConfirmationPage({super.key, required this.totalAmount});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Confirmation'),
        backgroundColor: Colors.black,
      ),
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, color: Colors.greenAccent, size: 80),
            const SizedBox(height: 16),
            const Text(
              'Your order has been placed!',
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
            const SizedBox(height: 12),
            Text(
              'Total: ₹${totalAmount.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 16, color: Colors.orangeAccent),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orangeAccent,
              ),
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: const Text('Back to Menu', style: TextStyle(color: Colors.black),),
            ),
          ],
        ),
      ),
    );
  }
}