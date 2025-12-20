import 'package:flutter/material.dart';
import 'package:fruits_app/core/ui/home/taps/order/widget/order_widget.dart';

class OrdarsTap extends StatelessWidget {
  static const String routeName = "order";
  const OrdarsTap({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: Icon(Icons.arrow_back_ios_outlined, color: Colors.black),
        title: Text(
          "My Order",
          style: TextStyle(
            fontWeight: FontWeight.w900,
            color: Color(0xff1F4B2C),
          ),
        ),
      ),
      body: ListView(
        children: [
          OrderWidget(
            title: '#243188 - 37 KD',
            date: '9 Sep',
            imageF: 'assets/Frame2871.svg',
            imageB: 'assets/frame2873.svg',
            status: 'delivering',
            numOfItems: '3 Items',
          ),
          OrderWidget(
            title: '#243188 - 37 KD',
            date: '20 Sep',
            imageF: 'assets/Frame2871.svg',
            imageB: 'assets/frame2873.svg',
            status: 'finished',
            numOfItems: '3 Items',
          ),
          OrderWidget(
            title: '#243188 - 37 KD',
            date: '10 Sep',
            imageF: 'assets/frame2873.svg',
            imageB: 'assets/frame2866.png',
            status: 'canceled',
            numOfItems: '3 Items',
          ),
          OrderWidget(
            title: '#243188 - 37 KD',
            date: '8 Sep',
            imageF: 'assets/frame2874.png',
            imageB: 'assets/frame2868.svg',
            status: 'working',
            numOfItems: '3 Items',
          ),
        ],
      ),
    );
  }
}
