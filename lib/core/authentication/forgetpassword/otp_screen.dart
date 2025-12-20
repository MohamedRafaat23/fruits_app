import 'package:flutter/material.dart';
import 'package:fruits_app/core/authentication/login_screen.dart';
import 'package:fruits_app/widgets/custom_filledButton_button.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});
  static const String routeName = 'otpscreen';
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              "Fruit Market",
              style: TextStyle(
                color: Color(0xff204F38),
                fontSize: 42,
                fontWeight: FontWeight.w900,
              ),
            ),

            SizedBox(height: height * 0.04),
            Text(
              "Enter Received OTP",
              style: TextStyle(
                color: Colors.black,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: height * 0.03),
            Center(child: Image.asset("assets/Focus.png")),
            SizedBox(height: height * 0.04),
            CustomFilledButton(onPressed: () {
              Navigator.pushNamed(context, LoginScreen.routeName);
            }, child: Text("Confirm OTP")),
            SizedBox(height: height * 0.02),
            Text("60", style: TextStyle(color: Colors.grey, fontSize: 30)),
            SizedBox(height: height * 0.01),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Not received OTP? ",
                style: TextStyle(
                    fontSize: 16
                    ),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    " Try again",
                    style: TextStyle(color: Color(0xff235C95),
                    fontSize: 18
                    ),
                    
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
