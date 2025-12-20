import 'package:flutter/material.dart';
import 'package:fruits_app/widgets/custom_filledButton_button.dart';

class Support extends StatelessWidget {
  const Support({super.key});
static const String routeName="support";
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
        title: Text("Support",style: TextStyle(color:  Color(0xff204F38), fontWeight: FontWeight.bold),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          Text("Name"),
          TextFormField(
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: Colors.grey),
            ),
          ),
          ),
          SizedBox(height: 10,),
            Text("Mobile Number"),
          TextFormField(
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: Colors.grey),
            ),
          ),
          ),
            Text("Message"),
          TextFormField(
            maxLines: 5,
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: Colors.grey),
            ),
          ),
          ),
          SizedBox(height: 20,),
          CustomFilledButton(onPressed: (){}, child: Text("Submit")),
          SizedBox(height: 16,),
          Center(child: Image.asset("assets/Framee.png"))
        ],),
      )
    );
  }
}