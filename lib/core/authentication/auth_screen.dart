import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fruits_app/core/authentication/login_screen.dart';
import 'package:fruits_app/core/authentication/signup_withphone_screen.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});
  static const String routeName = "/authscreen";

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
     var width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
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
              const SizedBox(height: 10),
              const Text(
                "Welcome to Our App",
                style: TextStyle(color: Color(0xff204F38), fontSize: 24),
              ),
               SizedBox(height: height * 0.03),

              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xff7C8594)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: () {
                  Navigator.pushNamed(context, SignUpWithPhoneScreen.routeName);
                },
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.call, color: Colors.black),
                    SizedBox(width: 10),
                    Text(
                      "Sign in with Phone Number",
                      style: TextStyle(color: Color(0xff204F38)),
                    ),
                  ],
                ),
              ),
               SizedBox(height: height * 0.02),

              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xff7C8594)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: () {},
                child:  Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(FontAwesomeIcons.google, color: Color(0xff242729)),
                    SizedBox(width: width*0.02),
                    Text(
                      "Sign in with Google",
                      style: TextStyle(color: Color(0xff204F38)),
                    ),
                  ],
                ),
              ),
               SizedBox(height: height * 0.01),

              FilledButton(
                style: OutlinedButton.styleFrom(
                  backgroundColor: Color(0xff235C95),
                  side: const BorderSide(color: Color(0xff204F38)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: () {},
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(FontAwesomeIcons.facebook),
                    SizedBox(width: 10),
                    Text(
                      "Sign in with Facebook",
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
               SizedBox(height: height * 0.01),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already member?"),
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, LoginScreen.routeName);
                    },
                    child: Text(
                      "Sign in",
                      style: TextStyle(color: Color(0xff235C95)),
                    ),
                  ),
                ],
              ),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: TextStyle(color: Colors.grey),
                  children: [
                    const TextSpan(text: 'By continue you agree to our '),
                    TextSpan(
                      text: 'Terms of service',
                      style: const TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          //Todo: open terms of service link
                        },
                    ),
                    TextSpan(text: "and Our"),
                    TextSpan(
                      text: " Privacy Policy",
                      style: const TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                      recognizer: TapGestureRecognizer()..onTap = () {
                        //Todo: open privacy policy link
                      }
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
