import 'package:flutter/material.dart';
import 'package:fruits_app/core/ui/home/taps/more/widget/moretab_content.dart';

class MoreTap extends StatelessWidget {
  const MoreTap({super.key});
static const String routeName="moretap";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
        centerTitle:true ,
        leading: Icon(
          Icons.arrow_back_ios_new_outlined,
          color: Color(0xff204F38,),
        ),
        title: Text("Favorite",style: TextStyle(color:  Color(0xff204F38), fontWeight: FontWeight.bold),),
      ),
      body: SingleChildScrollView(
        child: MoretabContent(),
      ),
    );
  }
}