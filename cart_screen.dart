import 'package:flutter/material.dart';
import '../models/restaurant.dart';
import '../utils/coupons.dart';
import 'order_tracking_screen.dart';

class CartScreen extends StatefulWidget {
  final Map<String, int> items; // foodId -> qty
  final Restaurant restaurant;
  const CartScreen({super.key, required this.items, required this.restaurant});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final couponCtrl = TextEditingController();
  double discount = 0.0;

  double get subtotal {
    double sum = 0;
    for (final e in widget.items.entries) {
      final item = widget.restaurant.menu.firstWhere((i) => i.id == e.key);
      sum += item.price * e.value;
    }
    return sum;
  }

  @override
  Widget build(BuildContext context) {
    final total = subtotal * (1 - discount);

    return Scaffold(
      appBar: AppBar(title: const Text('Your Cart')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: widget.items.entries.map((e) {
                  final item = widget.restaurant.menu.firstWhere((i) => i.id == e.key);
                  return ListTile(
                    title: Text(item.name),
                    subtitle: Text('₹${item.price.toStringAsFixed(0)} x ${e.value}'),
                    trailing: Text('₹${(item.price * e.value).toStringAsFixed(0)}'),
                  );
                }).toList(),
              ),
            ),
            const Divider(),
            TextField(
              controller: couponCtrl,
              decoration: const InputDecoration(hintText: 'Enter Coupon Code'),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () {
                    final code = couponCtrl.text.trim().toUpperCase();
                    setState(() {
                      discount = coupons[code] ?? 0.0;
                    });
                  },
                  child: const Text('Apply'),
                ),
                const SizedBox(width: 12),
                if (discount > 0) Chip(label: Text('Discount: ${(discount*100).toStringAsFixed(0)}%')),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Total', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('₹${total.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const OrderTrackingScreen()));
                },
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Text('Place Order'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
