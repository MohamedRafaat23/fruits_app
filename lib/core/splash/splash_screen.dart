import 'package:flutter/material.dart';
import 'package:fruits_app/core/onpoarding_sccreens/export_app.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  static const String routeName = "/splash";

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3)).then((_){
      // ignore: use_build_context_synchronously
      Navigator.pushReplacementNamed((context), ExportApp.routeName);
    });
  }


  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size; // حجم الشاشة

    return Scaffold(
      backgroundColor: Colors.white, // الخلفية
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Image.asset(
              "assets/iPhone 14 & 15 Pro Max - 1.png",
              width: size.width * 0.8, 
              fit: BoxFit.fill, // يخلي الصورة متناسبة
            ),
          ),
        ],
      ),
      
    );
  }
}
