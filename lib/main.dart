import 'package:flutter/material.dart';
import 'package:fruits_app/core/authentication/auth_screen.dart';
import 'package:fruits_app/core/authentication/login_screen.dart';
import 'package:fruits_app/core/authentication/signup_withphone_screen.dart';
import 'package:fruits_app/core/onpoarding_sccreens/export_app.dart';

import 'package:fruits_app/core/splash/splash_screen.dart';
import 'package:fruits_app/core/ui/home/home_screen.dart';
import 'package:fruits_app/core/ui/home/taps/cart_tap.dart';
import 'package:fruits_app/core/ui/home/taps/home/home_tap/seller_content.dart';
import 'package:fruits_app/core/ui/home/taps/widgets/seller_detailes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
    routes: {
      SplashScreen.routeName:(context)=>SplashScreen(),
      ExportApp.routeName:(context)=>ExportApp(),
      AuthScreen.routeName:(context)=>AuthScreen(),
      SignUpWithPhoneScreen.routeName:(context)=>SignUpWithPhoneScreen(),
      LoginScreen.routeName:(context)=>LoginScreen(),
      HomeScreen.routeName:(context)=>HomeScreen(),
      CartTap.routeName:(context)=>CartTap(),
      SellerContent.routeName:(context)=>SellerContent(),
      SellerDetails.routeName:(context)=>SellerDetails(),
    
    },
    initialRoute: AuthScreen.routeName,
    );
  }
}

