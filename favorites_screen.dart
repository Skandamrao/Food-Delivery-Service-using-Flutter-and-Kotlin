import 'package:flutter/material.dart';
import '../utils/dummy_data.dart';
import '../widgets/food_card.dart';

class FavoritesScreen extends StatelessWidget {
  final Set<String> favoriteIds;
  final void Function(String) onOpen;
  const FavoritesScreen(
      {super.key, required this.favoriteIds, required this.onOpen});

  @override
  Widget build(BuildContext context) {
    final favs = restaurants.where((r) => favoriteIds.contains(r.id)).toList();
    return Padding(
      padding: const EdgeInsets.all(16),
      child: favs.isEmpty
          ? const Center(child: Text('No favorites yet. Tap ♥ to add.'))
          : ListView.builder(
              itemCount: favs.length,
              itemBuilder: (context, index) {
                final r = favs[index];
                return RestaurantCard(
                  restaurant: r,
                  isFavorite: true,
                  onFavoriteToggle: () {},
                  onTap: () => onOpen(r.id),
                );
              },
            ),
    );
  }
}
