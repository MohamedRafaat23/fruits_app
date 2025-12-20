import 'package:flutter/material.dart';
import 'package:fruits_app/core/ui/home/taps/cart/cart_tap.dart';

class SellerDetails extends StatefulWidget {
  const SellerDetails({super.key});
  static const String routeName = "/seller_details";

  @override
  State<SellerDetails> createState() => _SellerDetailsState();
}

class _SellerDetailsState extends State<SellerDetails> {
  String? selectedWeight;
  String? selectedAddon;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "product Name",
          style: TextStyle(
            color: Color(0xff204F38),
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_outlined,
            color: Color(0xff204F38),
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Color(0xff204F38)),
            onPressed: () {},
          ),
          GestureDetector(
            child: Padding(
              padding: const EdgeInsets.only(right: 12.0),
              child: Image.asset(
                "assets/share_icon.png",
                width: 20,
                height: 20,
                color: const Color(0xff204F38),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    "assets/image 10.png",
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Text(
                      "Product name",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    Text("KD12.00 "),
                    SizedBox(width: 8),
                    Text(
                      "KD14.00",
                      style: TextStyle(
                        decoration: TextDecoration.lineThrough,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),

                Text(
                  "Lorem ipsum dolor sit amet, consectetur adipiscing elit,\nsed do eiusmod tempor incididunt ut labore et dolore\nmagna aliqua. Ut enim ad minim veniam, quis nostrud\nexercitation ullamco laboris nisi ut aliquip ex ea\ncommodo consequat.",

                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                ExpansionTile(
                  title: Text(
                    "select Weight",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  children: [
                    RadioListTile<String>(
                      value: "50 Gram - 4.00 KD",
                      groupValue: selectedWeight,
                      title: const Text("50 Gram - 4.00 KD"),
                      onChanged: (value) =>
                          setState(() => selectedWeight = value),
                    ),
                    RadioListTile<String>(
                      value: "1 Kg - 6.25 KD",
                      groupValue: selectedWeight,
                      title: const Text("1 Kg - 6.25 KD"),
                      onChanged: (value) =>
                          setState(() => selectedWeight = value),
                    ),
                    RadioListTile<String>(
                      value: "2 Kg - 12.00 KD",
                      groupValue: selectedWeight,
                      title: const Text("2 Kg - 12.00 KD"),
                      onChanged: (value) =>
                          setState(() => selectedWeight = value),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // -------- Select Addons --------
                ExpansionTile(
                  title: const Text(
                    "Select Addons",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  children: [
                    RadioListTile<String>(
                      value: "50 Gram - 4.00 KD",
                      groupValue: selectedAddon,
                      title: const Text("50 Gram - 4.00 KD"),
                      onChanged: (value) =>
                          setState(() => selectedAddon = value),
                    ),
                    RadioListTile<String>(
                      value: "1 Kg - 6.25 KD",
                      groupValue: selectedAddon,
                      title: const Text("1 Kg - 6.25 KD"),
                      onChanged: (value) =>
                          setState(() => selectedAddon = value),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [ FilledButton(style: ButtonStyle(backgroundColor: WidgetStateProperty.all(Color(0xff204F38))),
                    
                    onPressed: (){
                      Navigator.pushNamed(context, CartTap.routeName);
                    }, child: Row(children: [
                    Icon(Icons.shopping_cart_outlined, color: Colors.white,),
                    SizedBox(width: 8,),
                    Text("Add to Cart", style: TextStyle(color: Colors.white),)
                  ],)),
              ])
              ],
            ),
          ],
        ),
      ),
    );
  }
}
