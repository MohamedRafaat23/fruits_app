import 'package:flutter/material.dart';
import 'package:fruits_app/core/authentication/forgetpassword/otp_screen.dart';
import 'package:fruits_app/core/authentication/validation/validation.dart';
import 'package:fruits_app/widgets/custom_filledButton_button.dart';

class ForgetPassword extends StatefulWidget {
 const ForgetPassword({super.key});
  static const String routeName = 'forgetpassword';

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  TextEditingController phoneController = TextEditingController();

  String selectedCountryCode = "KW";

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
             SizedBox(height: height*0.01),
            const Text(
              "Sign Up to Wikala",
              style: TextStyle(color: Color(0xff204F38), fontSize: 24),
            ),
            const SizedBox(height: 30),
            Align(
              alignment: Alignment.centerLeft,
              child: const Text(
                "Phone Number with WhatsApp *",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.grey.shade400),
              ),
              child: Row(
                children: [
                  DropdownButton<String>(
                    value: selectedCountryCode,
                    underline: const SizedBox(),
                    items: const [
                      DropdownMenuItem(value: "KW", child: Text("KW")),
                      DropdownMenuItem(value: "EG", child: Text("EG")),
                      DropdownMenuItem(value: "SA", child: Text("SA")),
                    ],
                    onChanged: (value) {
                      setState(() {
                        selectedCountryCode = value!;
                      });
                    },
                  ),
                  Container(height: 25, width: 1, color: Colors.grey),
                  SizedBox(width: 8),
                  Expanded(
                    child: TextFormField(
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: AppValidator.validatePhone,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        hintText: "Mobile Number",
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 14,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: height*0.02,),
            CustomFilledButton(onPressed: (){
              Navigator.pushNamed(context, OtpScreen.routeName);
            }, child:Text("Submit"))
          ],
        ),
      ),
    );
  }
}
