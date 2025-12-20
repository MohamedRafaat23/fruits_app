import 'package:flutter/material.dart';
import 'package:fruits_app/core/ui/home/taps/home_tap/widgets/sellar_card.dart';
import 'package:fruits_app/core/ui/home/taps/home_tap/widgets/seller_detailes.dart';

class SellerContent extends StatelessWidget {
  const SellerContent({super.key});
  static const String routeName = "/seller_content";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_outlined,
            color: Color(0xff204F38),
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xff204F38)),
            onPressed: () {},
          ),
        ],
        title: const Text(
          textAlign: TextAlign.center,
          "Fruits Market",
          style: TextStyle(
            color: Color(0xff204F38),
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Column(
              children: [
                SellerCard(
                  isOpen: false,
                  name: "Fresh Fruits",
                  category: "Fruits",
                  distance: "2.5 KM",
                  delivery: "0.5 KD",
                ),
                SizedBox(height: 20),
                Text(
                  "Category Details ",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Column(
                        children: [
                          Image.asset("assets/Frame 26.png"),
                          Text("Fruits"),
                        ],
                      ),

                      SizedBox(width: 10),
                      Column(
                        children: [
                          Image.asset("assets/Frame 24.png"),
                          Text("Vegetables"),
                        ],
                      ),
                      SizedBox(width: 10),
                      Column(
                        children: [
                          Image.asset("assets/Frame 25.png"),
                          Text("Juices"),
                        ],
                      ),
                      SizedBox(width: 10),
                      Column(
                        children: [
                          Image.asset("assets/Frame 27.png"),
                          Text("Dried"),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  "Products",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                SellerCard(
                  isOpen: true,
                  name: "Pizza",
                  category: "Fast Food",
                  distance: "1.5 KM",
                  delivery: "1.0 KD",
                  image: "assets/Frame 23.png",
                  onTap: () =>
                      Navigator.pushNamed(context, SellerDetails.routeName),
                ),
                SizedBox(height: 10),
                SellerCard(
                  isOpen: true,
                  name: "Fresh Fruits",
                  category: "Fruits",
                  distance: "1.5 KM",
                  delivery: "1.0 KD",
                  image: "assets/Frame 23.png",
                  onTap: () =>
                      Navigator.pushNamed(context, SellerDetails.routeName),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
