# Food Delivery App (Flutter)

A clean UI prototype for a food delivery service built with Flutter, including 6 add-ons:
- Search & Filters
- Favorites / Wishlist
- Dark Mode
- Google Maps (Order Tracking)
- Discount Coupons
- Ratings & Reviews

## Screens Included
Splash, Login, Home, Restaurant, Cart, Order Tracking (Map), Favorites, Profile/Settings.

## Quick Start
```bash
# 1) Ensure Flutter SDK is installed
flutter --version

# 2) Get packages
flutter pub get

# 3) Run
flutter run
```

> Tip: Use an Android emulator or a physical device.

## Google Maps Setup
1. Create an API key from Google Cloud (Maps SDK for Android/iOS enabled).
2. Android: Add this to `android/app/src/main/AndroidManifest.xml` inside `<application>`:
```xml
<meta-data android:name="com.google.android.maps.v2.API_KEY" android:value="YOUR_API_KEY"/>
```
3. iOS: In `ios/Runner/AppDelegate.swift`, ensure Google Maps is initialized with your key (see google_maps_flutter docs).

You can still run the app without a key; the map will show a blank/tile-less view. For submission screenshots, it's fine to show the map container with a placeholder if needed.

## Structure
```
lib/
  main.dart
  models/
    food_item.dart
    restaurant.dart
  screens/
    splash_screen.dart
    login_screen.dart
    home_screen.dart
    restaurant_screen.dart
    cart_screen.dart
    order_tracking_screen.dart
    favorites_screen.dart
    profile_screen.dart
  widgets/
    bottom_navbar.dart
    custom_button.dart
    food_card.dart
    rating_star.dart
  utils/
    theme.dart
    coupons.dart
    dummy_data.dart
```

## Notes
- This is a UI-first project; state is kept in simple in-memory lists for clarity.
- For production, add proper state management and real data sources.
- Take screenshots of each screen and include them in your GitHub repo.
