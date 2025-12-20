import 'package:flutter/material.dart';

class Termspage extends StatelessWidget {
  const Termspage({super.key});
static const String routeName="termspage";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_outlined,
            color: Color(0xff204F38,),
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text("Terms and Conditions",style: TextStyle(color:  Color(0xff204F38), fontWeight: FontWeight.bold),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Image.asset("assets/text.png")
        ),
      ),
    );
  }
}