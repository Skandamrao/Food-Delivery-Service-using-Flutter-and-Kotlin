import 'food_item.dart';

class Restaurant {
  final String id;
  final String name;
  final double rating;
  final bool isVeg;
  final List<String> cuisines;
  final double distanceKm;
  final String imageUrl;
  final List<FoodItem> menu;
  Restaurant({
    required this.id,
    required this.name,
    required this.rating,
    required this.isVeg,
    required this.cuisines,
    required this.distanceKm,
    required this.imageUrl,
    required this.menu,
  });
}
