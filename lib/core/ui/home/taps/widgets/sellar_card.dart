import 'package:flutter/material.dart';
import 'package:fruits_app/core/ui/home/taps/home/home_tap/seller_content.dart';

class SellerCard extends StatelessWidget {
  final bool isOpen;
  final String name;
  final String category;
  final String distance;
  final String delivery;
  final VoidCallback? onTap;// ⬅️ عشان تقدر تحدد السلوك لما تدوس عليه
  final String? image;
  const SellerCard({
    super.key,
    required this.isOpen,
    required this.name,
    required this.category,
    required this.distance,
    required this.delivery,
    this.onTap,
    this.image,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap ??
          () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const SellerContent(),
              ),
            );
          },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 1,
        margin: const EdgeInsets.symmetric(vertical: 6),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.yellow[700],
            child: image != null
                ? ClipOval(
                    child: Image.asset(
                      image!,
                      fit: BoxFit.cover,
                    ),
                  )
                : const Icon(Icons.store, color: Colors.white),
          ),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
              Row(
                children: const [
                  Icon(Icons.star, color: Colors.orange, size: 16),
                  SizedBox(width: 4),
                  Text("4.5"),
                ],
              ),
            ],
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Delivery Charges: $delivery"),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    isOpen ? "Open" : "Close",
                    style: TextStyle(
                      color: isOpen ? Colors.green : Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(category, style: const TextStyle(color: Colors.teal)),
                  const Spacer(),
                  const Icon(Icons.location_on_outlined,
                      color: Colors.green, size: 16),
                  const SizedBox(width: 4),
                  Text(distance),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
