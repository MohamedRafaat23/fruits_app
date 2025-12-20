import 'package:flutter/material.dart';
import 'package:fruits_app/core/ui/home/taps/order/order_tracking.dart';
import 'package:fruits_app/widgets/custom_filledButton_button.dart';

class CheckoutConfirmed extends StatelessWidget {
  const CheckoutConfirmed({super.key});
static const String routeName="confirmed";
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
       appBar: AppBar(
        centerTitle: true,
        title: const Text("Checkout"),
      ),
    body:  Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Center(child: Image.asset("assets/Group 2828.png")),
            SizedBox(height: height*0.08,),
            Text("YOUR ORDER IS CONFIRMED!" , style: TextStyle(color: Color(0xff204F38), fontSize: 24, fontWeight:FontWeight.bold),),
              SizedBox(height: height*0.02,),
            Text("Your order code: #243188",style: TextStyle(color: Colors.grey, fontSize: 16),),
           SizedBox(height: height*0.01,),
            Text("Thank you for choosing our products!",style: TextStyle(color: Colors.grey, fontSize: 16),),
            SizedBox(height: height*0.02,),
            CustomFilledButton(onPressed: (){}, child: Text("Continue Shopping", style: TextStyle(fontWeight:FontWeight.bold, color: Colors.white, fontSize: 16),)),
           SizedBox(height: height*0.02,),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                minimumSize: Size(double.infinity, height * 0.06),
                
              ),
              onPressed: (){
                Navigator.pushNamed(context, OrderTracking.routeName);
              }, 
              child: Text("Track Order", style: TextStyle(fontWeight:FontWeight.bold, color: Color(0xff204F38), fontSize: 16),))
      
          ],
        ),
    ),
    );
  }
}