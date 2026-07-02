import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:app/features/pages/home/home.dart';
import 'package:app/features/pages/cart/cart.dart';
import 'package:app/features/pages/account/account.dart';
class EcommerceApp extends StatefulWidget {
   static const String routeName = '/EcommerceApp';
   const EcommerceApp({super.key});

  @override
  State<EcommerceApp> createState() => _EcommerceAppState();
}

class _EcommerceAppState extends State<EcommerceApp> {
  int currentIndex = 0;
  final List<Widget> widgetOptions = [
     HomePage(),
     CartPage(),
     AccountPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, child) {
        return MaterialApp(
        home: Scaffold(
          appBar: AppBar(
            title: const Text(''),
            
          ),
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
      
            
            items: 
          const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'cart'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Account'),
          ],

          ),
         )
        );
      }
    );
  }
}