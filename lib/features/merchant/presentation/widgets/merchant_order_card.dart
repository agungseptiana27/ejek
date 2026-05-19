import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MerchantOrderCard extends StatelessWidget {
  const MerchantOrderCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push('/merchant/order-detail');
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Order #12345', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 4),
            Text('2x Ayam Geprek'),
            SizedBox(height: 4),
            Text('Total: Rp 36.000'),
            SizedBox(height: 8),
            Text('Menunggu driver', style: TextStyle(color: Colors.orange)),
          ],
        ),
      ),
    );
  }
}
