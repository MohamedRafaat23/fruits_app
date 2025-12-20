import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class OrderWidget extends StatelessWidget {
  final String title;
  final String date;
  final String imageF;
  final String imageB;
  final String status;
  final String numOfItems;

  const OrderWidget({
    super.key,
    required this.title,
    required this.date,
    required this.imageF,
    required this.imageB,
    required this.status,
    required this.numOfItems,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final statusColor = _getStatusColor(status);
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: Colors.grey.shade100,
              child: SvgPicture.asset(
                imageF,
                width: 50,
                height: 50,
                fit: BoxFit.contain,
              ),
            ),

            SizedBox(width: width * 0.04),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: height * 0.008),
                  Row(
                    children: [
                      Text(
                        date,
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      SizedBox(width: width * 0.02),
                      Text(
                        numOfItems,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: height * 0.008),
                  Row(
                    children: [
                      Text(
                        "Statues : ",
                        style: TextStyle(fontSize: 11, color: Colors.grey),
                      ),
                      Text(
                        status,
                        style: TextStyle(color: statusColor, fontSize: 13),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            CircleAvatar(
              radius: 24,
              backgroundColor: Colors.grey.shade200,
              child: SvgPicture.asset(
                imageB,
                width: 50,
                height: 50,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case "delivering":
        return Colors.orange;
      case "finished":
        return Colors.green;
      case "canceled":
        return Colors.red;
        case"working":
        return Colors.blue;
      default:
        return Colors.blueGrey;
    }
  }
}
