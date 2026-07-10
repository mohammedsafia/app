import 'package:app/core/widgets/badge_icon.dart';
import 'package:app/features/pages/cart/cubit/cart_cubit.dart';
import 'package:app/features/pages/favourites/cubit/favourites_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/features/pages/home/home.dart';
import 'package:app/features/pages/cart/cart.dart';
import 'package:app/features/pages/favourites/favourite.dart';

class EcommerceApp extends StatefulWidget {
  static const String routeName = '/EcommerceApp';
  const EcommerceApp({super.key});

  @override
  State<EcommerceApp> createState() => _EcommerceAppState();
}

class _EcommerceAppState extends State<EcommerceApp> {
  int currentIndex = 0;
  final List<Widget> widgetOptions = [HomePage(), CartScreen(), FavPage()];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: widgetOptions[currentIndex],

        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,

          selectedIconTheme: const IconThemeData(color: Colors.blue),
          currentIndex: currentIndex,
          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },

          items: [
            const BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: BlocBuilder<CartCubit, CartState>(
                builder: (context, state) {
                  return BadgeIcon(
                    icon: Icons.shopping_cart,
                    count: context.watch<CartCubit>().cartItems.length
                  );
                },
              ),
              label: 'cart',
            ),
             BottomNavigationBarItem(
              icon: BlocBuilder<FavCubit, FavState>(
                builder: (context, state) {
                  return BadgeIcon(
                      icon: Icons.favorite,
                      count: context.watch<FavCubit>().favoriteItems.length
                    ,);
                },
              ),
              label: 'Account',
            ),
          ],
        ),
      ),
    );
  }
}
