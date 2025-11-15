import 'package:flutter/material.dart';
import 'package:fruits_app/core/ui/home/taps/widgets/sellar_card.dart';

class HomeTap extends StatefulWidget {
  const HomeTap({super.key});

  @override
  State<HomeTap> createState() => _HomeTapState();
}

class _HomeTapState extends State<HomeTap> {
  @override
  Widget build(BuildContext context) {
    String selectedArea = 'All Areas';
  bool offers = false;
  bool freeDelivery = true;

  void showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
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
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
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
                            value: 'All Areas', child: Text('All Areas')),
                        DropdownMenuItem(
                            value: 'Downtown', child: Text('Downtown')),
                        DropdownMenuItem(
                            value: 'Uptown', child: Text('Uptown')),
                      ],
                      onChanged: (value) {
                        setState(() {
                          selectedArea = value!;
                        });
                        Navigator.pop(context);
                        showFilterDialog(); // إعادة فتح الدايلوج بالتحديث
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Offers
                Row(
                  children: [
                    Radio<bool>(
                      value: true,
                      groupValue: offers,
                      onChanged: (val) {
                        setState(() {
                          offers = true;
                          freeDelivery = false;
                        });
                        Navigator.pop(context);
                        showFilterDialog();
                      },
                      activeColor: const Color(0xff204F38),
                    ),
                    const Text('Offers'),
                  ],
                ),

                // Free Delivery
                Row(
                  children: [
                    Radio<bool>(
                      value: true,
                      groupValue: freeDelivery,
                      onChanged: (val) {
                        setState(() {
                          freeDelivery = true;
                          offers = false;
                        });
                        Navigator.pop(context);
                        showFilterDialog();
                      },
                      activeColor: const Color(0xff204F38),
                    ),
                    const Text('Free Delivery'),
                  ],
                ),

                const SizedBox(height: 16),

                // Apply Filter Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff204F38),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text(
                      'Apply Filter',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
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
      },
    );
  }
    return Scaffold(
       appBar: AppBar(
        leading: const SizedBox(),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xff204F38)),
            onPressed: () {},
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: showFilterDialog,
            child: Padding(
              padding: const EdgeInsets.only(right: 12.0),
              child: Image.asset(
                "assets/filter_icon.png",
                width: 24,
                height: 24,
              ),
            ),
          ),
        ],
        title: const Text(
          "Fruits Market",
          style: TextStyle(
            color: Color(0xff204F38),
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        children: [
          const SizedBox(height: 12),

          // Banner
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Container(
              height: 120,
              color: Colors.teal[100],
              child: Image.asset(
                "assets/Frame 2863.png",
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Sellers title
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Sellers",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  "Show all",
                  style: TextStyle(color: Colors.teal),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Example seller cards
          SellerCard(
            isOpen: true,
            name: "Fresh Fruits",
            category: "Beverages",
            distance: "2.5 KM",
            delivery: "0.5 KD",
         image: "assets/Frame 25.png",
          ),
          SellerCard(
            isOpen: false,
            name: "Pizza King",
            category: "Pizza",
            distance: "3.2 KM",
            delivery: "0.8 KD",
            image: "assets/Frame 24.png",
          ),
          SellerCard(
            isOpen: true,
            name: "Chicken Hub",
            category: "Fried Chicken",
            distance: "2.5 KM",
            delivery: "Free",
          ),
        ],
      ),
    );
  }
}
