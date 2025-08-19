import 'package:flutter/material.dart';
import '../utils/dummy_data.dart';
import '../widgets/bottom_navbar.dart';
import '../widgets/food_card.dart';
import 'restaurant_screen.dart';
import 'favorites_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tab = 0;
  String query = '';
  final selectedFilters = <String>{};
  final favorites = <String>{};

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildHome(context),
      FavoritesScreen(favoriteIds: favorites.toSet(), onOpen: _openRestaurant),
      const ProfileScreen(),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Foodie')),
      body: pages[_tab],
      bottomNavigationBar: AppBottomNavBar(currentIndex: _tab, onTap: (i) => setState(() => _tab = i)),
    );
  }

  Widget _buildHome(BuildContext context) {
    final filtered = restaurants.where((r) {
      final matchesQuery = r.name.toLowerCase().contains(query.toLowerCase());
      final matchesFilter = selectedFilters.isEmpty ||
          selectedFilters.any((f) =>
              (f == 'Veg' && r.isVeg) ||
              (f == 'Non-Veg' && !r.isVeg) ||
              r.cuisines.map((c) => c.toLowerCase()).contains(f.toLowerCase()));
      return matchesQuery && matchesFilter;
    }).toList();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            decoration: const InputDecoration(
              hintText: 'Search for food or restaurants',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
            onChanged: (v) => setState(() => query = v),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            children: [
              for (final f in ['Veg', 'Non-Veg', 'South Indian', 'Biryani'])
                FilterChip(
                  label: Text(f),
                  selected: selectedFilters.contains(f),
                  onSelected: (val) => setState(() {
                    if (val) selectedFilters.add(f); else selectedFilters.remove(f);
                  }),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final r = filtered[index];
                final isFav = favorites.contains(r.id);
                return RestaurantCard(
                  restaurant: r,
                  isFavorite: isFav,
                  onFavoriteToggle: () {
                    setState(() {
                      if (isFav) { favorites.remove(r.id); } else { favorites.add(r.id); }
                    });
                  },
                  onTap: () => _openRestaurant(r.id),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _openRestaurant(String id) {
    final r = restaurants.firstWhere((e) => e.id == id);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => RestaurantScreen(restaurant: r)),
    );
  }
}
