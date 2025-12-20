import 'package:flutter/material.dart';
import 'package:fruits_app/core/ui/home/taps/cart/chekout_screens/checkout_screen.dart';
import 'package:fruits_app/core/ui/home/taps/cart/widget/card_widget.dart';

class CartTap extends StatefulWidget {
  const CartTap({super.key});
  static const String routeName = "/cart_tap";

  @override
  State<CartTap> createState() => _CartTapState();
}

class _CartTapState extends State<CartTap> {
  @override
  Widget build(BuildContext context) {
    //  final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Cart",
          style: TextStyle(fontWeight: FontWeight.w900, color:Color(0xff1F4B2C) ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          CardWidget(),
          CardWidget(),
          CardWidget(),
          SizedBox(height: 20),
          Row(children:[ Expanded(child: Divider())]),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Subtotal",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              Text(
                "36.00 KD",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ],
          ),
           SizedBox(height: height * 0.01),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Shipping Charges",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              Text(
                "1.50 KD",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          SizedBox(height: height * 0.01),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Bag Total",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              Text(
                "37.50 KD",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ],
          ),
          SizedBox(height: height * 0.01),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "4 items in cart",
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const Text(
                    "37.50 KD",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff1F4B2C),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 26,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                onPressed: () {
                  Navigator.pushNamed(context, CheckoutScreen.routeName);
                },
                child: const Text(
                  "Proceed To Checkout",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
