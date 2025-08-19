import 'package:flutter/material.dart';
import '../models/restaurant.dart';
import '../widgets/rating_star.dart';
import 'cart_screen.dart';

class RestaurantScreen extends StatefulWidget {
  final Restaurant restaurant;
  const RestaurantScreen({super.key, required this.restaurant});

  @override
  State<RestaurantScreen> createState() => _RestaurantScreenState();
}

class _RestaurantScreenState extends State<RestaurantScreen> {
  final cart = <String, int>{}; // foodId -> qty

  double get total {
    double sum = 0;
    for (final entry in cart.entries) {
      final item = widget.restaurant.menu.firstWhere((m) => m.id == entry.key);
      sum += item.price * entry.value;
    }
    return sum;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.restaurant.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RatingStar(rating: widget.restaurant.rating),
                Text(widget.restaurant.isVeg ? 'Veg' : 'Mixed'),
              ],
            ),
            const SizedBox(height: 12),
            Text(widget.restaurant.cuisines.join(' • ')),
            const Divider(height: 32),
            const Text('Menu', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: widget.restaurant.menu.length,
                itemBuilder: (context, index) {
                  final m = widget.restaurant.menu[index];
                  final qty = cart[m.id] ?? 0;
                  return Card(
                    child: ListTile(
                      title: Text(m.name),
                      subtitle: Text('${m.isVeg ? 'Veg' : 'Non-Veg'} • ⭐ ${m.rating.toStringAsFixed(1)}'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(icon: const Icon(Icons.remove_circle_outline), onPressed: qty>0?() => setState(() => cart[m.id] = qty-1):null),
                          Text(qty.toString()),
                          IconButton(icon: const Icon(Icons.add_circle_outline), onPressed: () => setState(() => cart[m.id] = qty+1)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12),
        child: ElevatedButton(
          onPressed: total > 0 ? () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => CartScreen(items: cart, restaurant: widget.restaurant)));
          } : null,
          child: Text('View Cart • ₹${total.toStringAsFixed(0)}'),
        ),
      ),
    );
  }
}
