// import 'dart:developer';

import 'package:app/bloc_observer.dart';
import 'package:app/features/app.dart';
import 'package:app/features/auth/cubit/login_cubit.dart';
import 'package:app/features/cubit/product_cubit.dart';
// import 'package:app/features/pages/home/home.dart';
import 'package:app/features/pages/log_in-page.dart';
// import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:pretty_dio_logger/pretty_dio_logger.dart';

Future<void> main() async {
  runApp( MyApp());
  Bloc.observer = AppBlocObserver();

}

class MyApp extends StatelessWidget {  
  
   MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      child: MultiBlocProvider(
        providers: [
          BlocProvider<LoginCubit>(create:(context)=> LoginCubit()),
          BlocProvider<ProductCubit>(create: (context) => ProductCubit()..getAllProducts(),)
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: LoginView(),
          routes: {
            '/home': (context) =>  EcommerceApp(),},
        ),
      ),
    );
  }
}
//BlocProvider(
          //create: (context) => ProductCubit()..getAllProducts()