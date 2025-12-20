import 'package:flutter/material.dart';
import 'package:fruits_app/core/ui/home/taps/order/widget/order_steper.dart';
import 'package:fruits_app/widgets/custom_filledButton_button.dart';

class OrderTracking extends StatelessWidget {
  const OrderTracking({super.key});
  static const String routeName = "orderTracking";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_outlined,),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text("Order Tracking"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Your Order Code: #882610", style: TextStyle(color: Colors.grey),),
                Text("3 items - 37.50 KD", style: TextStyle(color: Colors.grey),),
                  Text("Payment Method : Cash", style: TextStyle(color: Colors.grey),),

          ],),
            OrderSteper(currentStep: 3),
            CustomFilledButton(onPressed: (){}, child: Text("Confirm")),
            SizedBox(height: 10,),
           FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red
            ),
            onPressed: (){
              Navigator.pop(context);
            }, child: Text("Cancel Order"))
            
            ]),
      ),
    );
  }
}
