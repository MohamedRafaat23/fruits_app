import 'package:flutter/material.dart';
import 'package:fruits_app/core/ui/home/taps/more/profile/profile.dart';
import 'package:fruits_app/core/ui/home/taps/more/support/support.dart';
import 'package:fruits_app/core/ui/home/taps/more/termspage/termspage.dart';

class MoretabContent extends StatelessWidget {
  const MoretabContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 30),
        // Profile Avatar
        CircleAvatar(
          radius: 50,
          backgroundColor: Colors.grey[300],
          child: Icon(
            Icons.person_outline,
            size: 50,
            color: Colors.grey[600],
          ),
        ),
        SizedBox(height: 16),
        // Welcome Text
        Text(
          "Welcome, Fruit Market",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 24),
        // Login Button
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                // Navigate to login
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xff204F38),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              child: Text(
                "Login",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 24),
        // Menu Items
        _buildMenuItem(
          icon: Icons.person_outline,
          title: "Profile", //
          onTap: () {
              Navigator.pushNamed(context, Profile.routeName);
          },
        ),
        _buildMenuItem(
          icon: Icons.receipt_long_outlined,
          title: "My Orders",
          onTap: () {},
        ),
        _buildMenuItem(
          icon: Icons.favorite_border,
          title: "Favorite",
          onTap: () {},
        ),
       _buildMenuItem(
  icon: Icons.language,
  title: "Language",
  onTap: () {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Select Language',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 20),
                
                // English Option
                InkWell(
                  onTap: () {
                    // هنا هيكون اللوجيك بتاع تغيير اللغة للإنجليزي
                    Navigator.of(context).pop();
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 16,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            shape: BoxShape.circle,
                          ),
                          child: const Center(
                            child: Text(
                              '🇬🇧',
                              style: TextStyle(fontSize: 24),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          'English',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 12),
                
                // Arabic Option
                InkWell(
                  onTap: () {
                    // هنا هيكون اللوجيك بتاع تغيير اللغة للعربي
                    Navigator.of(context).pop();
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 16,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.green.shade50,
                            shape: BoxShape.circle,
                          ),
                          child: const Center(
                            child: Text(
                              '🇪🇬',
                              style: TextStyle(fontSize: 24),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          'العربية',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Cancel Button
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Cancel'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  },
),
        _buildMenuItem(
          icon: Icons.headset_mic_outlined,
          title: "Support",
          onTap: () {
             Navigator.pushNamed(context, Support.routeName);
          },
        ),
        _buildMenuItem(
          icon: Icons.description_outlined,
          title: "Terms & Conditions",
          onTap: () {
            Navigator.pushNamed(context, Termspage.routeName);
          },
        ),
        _buildMenuItem(
          icon: Icons.info_outline,
          title: "About Us",
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Row(
          children: [
            Icon(
              icon,
              color: Color(0xff204F38),
              size: 24,
            ),
            SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: Colors.grey[400],
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}