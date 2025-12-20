import 'package:flutter/material.dart';
import 'package:fruits_app/core/ui/home/taps/cart/chekout_screens/widget/radio_widget.dart';
import 'package:fruits_app/widgets/custom_filledButton_button.dart';

class FillteredButton extends StatefulWidget {
  const FillteredButton({super.key});

  @override
  State<FillteredButton> createState() => _FillteredButtonState();
}

class _FillteredButtonState extends State<FillteredButton> {
  String selectedArea = 'All Areas';
  String selectedFilter = 'Offer';
  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Text(
                'Filter by',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Color(0xff204F38),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Delivered To Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Delivered To',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff204F38),
                  ),
                ),
                const Icon(Icons.delivery_dining, color: Color(0xff204F38)),
              ],
            ),

            const SizedBox(height: 12),

            // Dropdown
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade400),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedArea,
                  isExpanded: true,
                  items: const [
                    DropdownMenuItem(
                      value: 'All Areas',
                      child: Text('All Areas'),
                    ),
                    DropdownMenuItem(
                      value: 'Downtown',
                      child: Text('Downtown'),
                    ),
                    DropdownMenuItem(value: 'Uptown', child: Text('Uptown')),
                  ],
                  onChanged: (value) {
                    setState(() {
                      selectedArea = value!;
                    });
                  },
                ),
              ),
            ),

            const SizedBox(height: 16),
            RadioWidget(
              title: 'Offers',
              value: 'Offer',
              groupValue: selectedFilter,
              onChanged: (value) {
                setState(() {
                  selectedFilter = value ?? "";
                });
              },
            ),
            RadioWidget(
              title: 'Free Delivery',
              value: 'Free Delivery',
              groupValue: selectedFilter,
              onChanged: (value) {
                setState(() {
                  selectedFilter = value ?? "";
                });
              },
            ),
            const SizedBox(height: 16),

            // Apply Filter Button
            SizedBox(
              width: double.infinity,
              child: CustomFilledButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text(
                  'Apply Filter',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 8),
            // Close Button
            Center(
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'Close',
                  style: TextStyle(color: Colors.black87),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
