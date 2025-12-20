import 'package:flutter/material.dart';
import 'package:fruits_app/core/authentication/login_screen.dart';
import 'package:fruits_app/core/authentication/validation/validation.dart';
import 'package:fruits_app/widgets/custom_filledButton_button.dart';

class SignUpWithPhoneScreen extends StatefulWidget {
  const SignUpWithPhoneScreen({super.key});
  static const String routeName = "/signinscreen";

  @override
  State<SignUpWithPhoneScreen> createState() => _SignInWithPhoneScreenState();
}

class _SignInWithPhoneScreenState extends State<SignUpWithPhoneScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  String selectedCountryCode = "KW";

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
      body: Scaffold(
        body: 
         Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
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
                     SizedBox(height: height * 0.01),
                    // Name Field
                    TextFormField(
                      controller: nameController,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: AppValidator.validateName,

                      decoration: InputDecoration(
                        hintText: "First and Last Name",
                        prefixIcon: const Icon(
                          Icons.person,
                          color: Colors.grey,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                    ),

                   SizedBox(height: height * 0.03),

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
                     SizedBox(height: height * 0.01),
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
                              controller: phoneController,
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
                    SizedBox(height: height * 0.01),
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
                    SizedBox(height: height * 0.01),
                    // Name Field
                    TextFormField(
                      controller: nameController,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) =>
                          AppValidator.validatePassword(value),

                      decoration: InputDecoration(
                        hintText: "Password",

                        prefixIcon: const Icon(
                          Icons.person,
                          color: Colors.grey,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                    ),
  SizedBox(height: height * 0.03),

                    // Sign Up Button
                    CustomFilledButton(
                      onPressed: () {
                          Navigator.pushNamed(context, LoginScreen.routeName);
                      },
                      child: const Text("Sign Up"),
                    ),

                   SizedBox(height: height * 0.02),

                    // Already have account
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Already have an account?"),
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, LoginScreen.routeName);
                          },
                          child: const Text(
                            "Login",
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
      ),
    );
  }
}
