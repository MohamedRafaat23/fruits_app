import 'package:flutter/material.dart';
import 'package:fruits_app/core/ui/home/taps/cart/chekout_screens/widget/radio_widget.dart';

class Payment extends StatefulWidget {
  const Payment({super.key});

  @override
  State<Payment> createState() => _PaymentState();
}

class _PaymentState extends State<Payment> {
  String? selectedOption = 'Credit Card/Debit card';

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Coupon Code",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: height * 0.01),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    "Do You Have any Coupon Code?",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
                FilledButton(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(90, 38),
                    backgroundColor: const Color(0xff204F38),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () {},
                  child: const Text("Apply"),
                ),
              ],
            ),
          ),
          SizedBox(height: height * 0.01),
          const Text(
            "Order Details",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: height * 0.01),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Total Items",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              Text(
                "36.00 KD",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          SizedBox(height: height * 0.01),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Subtotal",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              Text(
                "1.50 KD",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          SizedBox(height: height * 0.01),
          Row(children: [Expanded(child: const Divider())]),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Bag Total",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
              Text(
                "37.50 KD",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SizedBox(height: height * 0.01),
          Text(
            "Order Details",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: height * 0.01),
          RadioWidget(
            image: 'assets/Group_2830.png',
            title: 'Credit Card/Debit card',
            value: 'Credit Card/Debit card',
            groupValue: selectedOption ?? "",
            onChanged: (value) {
              setState(() {
                selectedOption = value;
              });
            },
          ),
          RadioWidget(
            image: 'assets/Group_2831.png',
            title: 'Cash of Delivery',
            value: 'Cash of Delivery',
            groupValue: selectedOption ?? "",
            onChanged: (value) {
              setState(() {
                selectedOption = value;
              });
            },
          ),
          RadioWidget(
            image: 'assets/knet.png',
            title: 'Knet',
            value: 'Knet',
            groupValue: selectedOption ?? "",
            onChanged: (value) {
              setState(() {
                selectedOption = value;
              });
            },
          ),
        ],
      ),
    );
  }
}
