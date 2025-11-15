import 'package:flutter/material.dart';

class CartTap extends StatelessWidget {
  const CartTap({super.key});
  static const String routeName = "/cart_tap";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cart"),
      ),
      body: const Center(
        child: Text("This is the Cart Tap"),
      ),
    );
  }
}