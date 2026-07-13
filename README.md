# E_commerce

An E-Commerce mobile application built with Flutter using Bloc (Cubit) for state management.  
The app allows users to browse products, search, manage favourites, and add items to the shopping cart.

## Features
- Search products
- Add/Remove products from Favourites
- Shopping Cart
- Increase & decrease product quantity
- Product Details Screen
- State Management using Bloc/Cubit
- REST API integration using Dio
- Responsive UI using Flutter ScreenUtil
- Error handling

## Screens
- Login
- HomeScreen
- Product Details
- Favorites
- Cart 

## Technologies Used
- Flutter
- Dart
- Bloc (Cubit)
- Dio
- flutter_screenutil
- REST API

## Project Structure

```
lib
├── config
│
├── core
│
├── error
│
├── features
│   ├── auth
│   │   ├── cubit
│   │   ├── data
│   │   │   ├── auth_repo.dart
│   │   │   └── auth_web_service.dart
│   │   └── login_page.dart
│   │
│   ├── home
│   │   ├── cubit
│   │   ├── models
│   │   ├── home.dart
│   │   └── item_detailed.dart
│   │
│   ├── cart
│   │   ├── cubit
│   │   ├── models
│   │   ├── services
│   │   ├── screens
│   │   └── cart.dart
│   │
│   └── favourites
│       ├── cubit
│       ├── models
│       ├── screens
│       └── favourite. dart
│
├── app.dart
└── main.dart
```






