import '../models/restaurant.dart';
import '../models/food_item.dart';

final restaurants = <Restaurant>[
  Restaurant(
    id: 'r1',
    name: 'Green Leaf Kitchen',
    rating: 4.5,
    isVeg: true,
    cuisines: ['Indian', 'South Indian'],
    distanceKm: 1.2,
    imageUrl: 'assets/images/restaurant1.png',
    menu: [
      FoodItem(id: 'f1', name: 'Masala Dosa', price: 60, isVeg: true, rating: 4.6),
      FoodItem(id: 'f2', name: 'Idli Vada Combo', price: 55, isVeg: true, rating: 4.2),
    ],
  ),
  Restaurant(
    id: 'r2',
    name: 'Spice Route',
    rating: 4.2,
    isVeg: false,
    cuisines: ['North Indian', 'Biryani'],
    distanceKm: 2.8,
    imageUrl: 'assets/images/restaurant2.png',
    menu: [
      FoodItem(id: 'f3', name: 'Chicken Biryani', price: 180, isVeg: false, rating: 4.5),
      FoodItem(id: 'f4', name: 'Paneer Tikka', price: 150, isVeg: true, rating: 4.1),
    ],
  ),
];
