import 'package:flutter/material.dart';
import 'package:fruits_app/core/authentication/auth_screen.dart';
import 'package:fruits_app/core/authentication/forgetpassword/forget_password.dart';
import 'package:fruits_app/core/authentication/forgetpassword/otp_screen.dart';
import 'package:fruits_app/core/authentication/login_screen.dart';
import 'package:fruits_app/core/authentication/signup_withphone_screen.dart';
import 'package:fruits_app/core/onpoarding_sccreens/export_app.dart';
import 'package:fruits_app/core/splash/splash_screen.dart';
import 'package:fruits_app/core/ui/home/home_screen.dart';
import 'package:fruits_app/core/ui/home/taps/cart/cart_tap.dart';
import 'package:fruits_app/core/ui/home/taps/cart/chekout_screens/checkout_confirmed.dart';
import 'package:fruits_app/core/ui/home/taps/cart/chekout_screens/checkout_screen.dart';
import 'package:fruits_app/core/ui/home/taps/home_tap/seller_content.dart';
import 'package:fruits_app/core/ui/home/taps/home_tap/widgets/seller_detailes.dart';
import 'package:fruits_app/core/ui/home/taps/more/more_tap.dart';
import 'package:fruits_app/core/ui/home/taps/more/profile/profile.dart';
import 'package:fruits_app/core/ui/home/taps/more/support/support.dart';
import 'package:fruits_app/core/ui/home/taps/more/termspage/termspage.dart';
import 'package:fruits_app/core/ui/home/taps/order/ordars_tap.dart';
import 'package:fruits_app/core/ui/home/taps/order/order_tracking.dart';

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
        ForgetPassword.routeName:(context)=>ForgetPassword(),
        OtpScreen.routeName:(context)=>OtpScreen(),
      SignUpWithPhoneScreen.routeName:(context)=>SignUpWithPhoneScreen(),
      LoginScreen.routeName:(context)=>LoginScreen(),
      HomeScreen.routeName:(context)=>HomeScreen(),
      CartTap.routeName:(context)=>CartTap(),
      MoreTap.routeName:(context)=>MoreTap(),
        OrdarsTap.routeName:(context)=>OrdarsTap(),
        OrderTracking.routeName:(context)=>OrderTracking(),
      SellerContent.routeName:(context)=>SellerContent(),
      SellerDetails.routeName:(context)=>SellerDetails(),
       CheckoutScreen .routeName:(context)=>CheckoutScreen(),
      CheckoutConfirmed.routeName:(context)=>CheckoutConfirmed(),
      Termspage.routeName:(context)=>Termspage(),  
      Support.routeName:(context)=>Support(), 
      Profile.routeName:(context)=>Profile(),
    },
    initialRoute: SplashScreen.routeName,
    );
  }
}

