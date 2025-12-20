import 'package:flutter/material.dart';
import 'package:fruits_app/core/authentication/forgetpassword/forget_password.dart';
import 'package:fruits_app/core/authentication/validation/validation.dart';
import 'package:fruits_app/core/ui/home/home_screen.dart';
import 'package:fruits_app/widgets/custom_filledButton_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  static const String routeName = "/loginscreen";

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

String selectedCountryCode = "KW";

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
     var width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),

          child: ListView(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Fruit Market",
                    style: TextStyle(
                      color: Color(0xff204F38),
                      fontSize: 42,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  SizedBox(height: height * 0.02),
                  const Text(
                    "Sign Up to Wikala",
                    style: TextStyle(color: Color(0xff204F38), fontSize: 24),
                  ),
          SizedBox(height: height * 0.01),
                  // ======= Phone Number with WhatsApp ==========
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
                 SizedBox(height: height * 0.001),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.grey.shade400),
                    ),
                    child: Row(
                      children: [
                       SizedBox(width: width*0.01),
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
                         SizedBox(width: width*0.01),
                        Expanded(
                          child: TextFormField(
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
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
                  SizedBox(height: height * 0.02),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: const Text(
                      "Paaword *",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                 SizedBox(height: height * 0.001),
                  // Name Field
                  TextFormField(
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) => AppValidator.validatePassword(value),

                    decoration: InputDecoration(
                      hintText: "Password",

                      prefixIcon: const Icon(Icons.person, color: Colors.grey),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, ForgetPassword.routeName);
                        },
                        child: const Text("Forgot Password?", style: TextStyle(color: Color(0xff235C95)),),
                      ),
                    ],
                  ),
                 SizedBox(height: height * 0.03),

                  // Sign Up Button
                  CustomFilledButton(
                    onPressed: () {
                      Navigator.pushNamed(context, HomeScreen.routeName);
                    },
                    child: const Text("login"),
                  ),

                  const SizedBox(height: 20),

                  // Already have account
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Don’t have an account?"),
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, HomeScreen.routeName);
                        },
                        child: const Text(
                          "sign Up",
                          style: TextStyle(color: Color(0xff235C95)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
