import 'package:flutter/material.dart';
import 'package:fruits_app/core/ui/home/taps/cart/chekout_screens/checkout_confirmed.dart';
import 'package:fruits_app/core/ui/home/taps/cart/chekout_screens/delivery_adress.dart';
import 'package:fruits_app/core/ui/home/taps/cart/chekout_screens/delivery_time.dart';
import 'package:fruits_app/core/ui/home/taps/cart/chekout_screens/payment.dart';
import 'package:fruits_app/core/ui/home/taps/cart/chekout_screens/widget/checkout_stepper.dart';
import 'package:fruits_app/widgets/custom_filledButton_button.dart';

class CheckoutScreen extends StatefulWidget {
  static const routeName = "/checkout";
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int currentStep = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Checkout")),
      body: ListView(
        children: [
          CheckoutStepper(currentStep: currentStep,),
          const SizedBox(height: 20),

           _buildStepContent(),

          _buildContinueButton(),
        ],
      ),
    );
  }
  Widget _buildStepContent() {
    if (currentStep == 0) return DeliveryTime();
    if (currentStep == 1) return DeliveryAdress();
    if (currentStep == 2) return Payment();

    return Payment();
  }

  Widget _buildContinueButton() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: CustomFilledButton(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 50),
        ),
        onPressed: () {
          setState(() {
            if (currentStep < 2) {
              currentStep++;
            } else if (currentStep == 2) {
              Navigator.pushNamed(context, CheckoutConfirmed.routeName);
            }
          });
        },
       
        child: Text(
          currentStep == 2 ? "place Order " : "Continue",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
