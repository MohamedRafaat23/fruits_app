import 'package:flutter/material.dart';
import 'package:fruits_app/core/ui/home/taps/home_tap/widgets/filltered_button.dart';
import 'package:fruits_app/core/ui/home/taps/home_tap/widgets/sellar_card.dart';

class HomeTap extends StatefulWidget {
  const HomeTap({super.key});

  @override
  State<HomeTap> createState() => _HomeTapState();
}

class _HomeTapState extends State<HomeTap> {
  @override
  Widget build(BuildContext context) {
   return Scaffold(
      appBar: AppBar(
        leading: const SizedBox(),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xff204F38)),
            onPressed: () {},
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: (){
              showDialog(context: context,
               builder:(context)=>FillteredButton(),
               );
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 12.0),
              child: Image.asset(
                "assets/filter_icon.png",
                width: 24,
                height: 24,
              ),
            ),
          ),
        ],
        title: const Text(
          "Fruits Market",
          style: TextStyle(
            color: Color(0xff204F38),
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        children: [
          const SizedBox(height: 12),

          // Banner
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Container(
              height: 120,
              color: Colors.teal[100],
              child: Image.asset("assets/Frame 2863.png", fit: BoxFit.cover),
            ),
          ),

          const SizedBox(height: 16),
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
                          Text("Dogs"),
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
                          Text("Phones"),
                        ],
                      ),
                    ],
                  ),
                ),

          // Sellers title
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Sellers",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  "Show all",
                  style: TextStyle(color: Colors.teal),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Example seller cards
          SellerCard(
            isOpen: true,
            name: "Fresh Fruits",
            category: "Beverages",
            distance: "2.5 KM",
            delivery: "0.5 KD",
            image: "assets/Frame 22.png",
          ),
          SellerCard(
            isOpen: false,
            name: "Pizza King",
            category: "Pizza",
            distance: "3.2 KM",
            delivery: "0.8 KD",
            image: "assets/Frame 22.png",
          ),
          SellerCard(
            isOpen: true,
            name: "Chicken Hub",
            category: "Fried Chicken",
            distance: "2.5 KM",
            delivery: "Free",
            image: "assets/Frame 22.png",
          ),
        ],
      ),
    );
  }
}
