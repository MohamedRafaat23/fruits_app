import 'package:flutter/material.dart';

class OrderSteper extends StatelessWidget {
  final int currentStep;
  const OrderSteper({super.key, required this.currentStep});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(_steps.length, (index) {
        final isActive = index <= currentStep;
        final isCurrent = index == currentStep;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ======== Left side (line + circles) ========
            Column(
              children: [
                // Top line
                if (index != 0)
                  Container(
                    width: 2,
                    height: 40,
                    color: isActive ? Colors.green : Colors.grey.shade300,
                  ),

                // Circle
                Container(
                  padding: EdgeInsets.all(isCurrent ? 3 : 0),
                  decoration: isCurrent
                      ? BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.green, width: 3),
                        )
                      : null,
                  child: Container(
                    width: isCurrent ? 18 : 20,
                    height: isCurrent ? 18 : 20,
                    decoration: BoxDecoration(
                      color: isActive ? Colors.green : Colors.grey.shade300,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),

                // Bottom line
                if (index != _steps.length - 1)
                  Container(
                    width: 2,
                    height: 40,
                    color: isActive && index < currentStep
                        ? Colors.green
                        : Colors.grey.shade300,
                  ),
              ],
            ),

            const SizedBox(width: 16),

            // ======== Right side (text) ========
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _steps[index]["title"]!,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: isActive ? Colors.black : Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _steps[index]["subtitle"]!,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}

// Steps Data
final List<Map<String, String>> _steps = [
  {"title": "Delivered", "subtitle": "Estimated for 10 September, 2021"},
  {"title": "Out for delivery", "subtitle": "Estimated for 10 September, 2021"},
  {"title": "Order shipped", "subtitle": "Estimated for 10 September, 2021"},
  {"title": "Confirmed", "subtitle": "Your order has been confirmed"},
  {"title": "Order Placed", "subtitle": "We have received your order"},
];
