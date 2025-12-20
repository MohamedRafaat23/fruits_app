import 'package:flutter/material.dart';
import 'package:fruits_app/core/ui/home/taps/home_tap/widgets/sellar_card.dart';

class FaveTap extends StatelessWidget {
  const FaveTap({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle:true ,
        leading: Icon(
          Icons.arrow_back_ios_new_outlined,
          color: Color(0xff204F38,),
        ),
        title: Text("Favorite",style: TextStyle(color:  Color(0xff204F38), fontWeight: FontWeight.bold),),
      ),
      body: ListView(children: [
  SellerCard(isOpen: true, name: "Fresh Fruits", category: "Fruits", distance: "1.5 KM", delivery: "1.0 KD", image: "assets/Frame 23.png",),
    SellerCard(isOpen: true, name: "Fresh Fruits", category: "Fruits", distance: "1.5 KM", delivery: "1.0 KD", image: "assets/Frame 23.png",),
      SellerCard(isOpen: true, name: "Fresh Fruits", category: "Fruits", distance: "1.5 KM", delivery: "1.0 KD", image: "assets/Frame 23.png",)


      ],)
    );
  }
}
