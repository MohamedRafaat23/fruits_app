import 'package:flutter/material.dart';
import 'package:fruits_app/core/ui/home/taps/cart/cart_tap.dart';
import 'package:fruits_app/core/ui/home/taps/fav/fave_tap.dart';
import 'package:fruits_app/core/ui/home/taps/home_tap/home_tap.dart';
import 'package:fruits_app/core/ui/home/taps/more/more_tap.dart';
import 'package:fruits_app/core/ui/home/taps/order/ordars_tap.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const String routeName = "/homescreen";

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  List<Widget> tabs = [HomeTap(), OrdarsTap(), CartTap(), FaveTap(), MoreTap()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(child: tabs[_selectedIndex]),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF1B5E20),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex,
          backgroundColor: Colors.transparent,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white70,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(
                icon: Icon(Icons.receipt_long), label: "Orders"),
            BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart), label: "Cart"),
            BottomNavigationBarItem(
                icon: Icon(Icons.favorite), label: "Fave"),
            BottomNavigationBarItem(icon: Icon(Icons.menu), label: "More"),
          ],
        ),
      ),
    );
  }
}
