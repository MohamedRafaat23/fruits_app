import 'package:flutter/material.dart';
import 'package:fruits_app/core/authentication/auth_screen.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class ExportApp extends StatefulWidget {
  const ExportApp({super.key});
  static const String routeName = "export";
  @override
  State<ExportApp> createState() => _ExportAppState();
}

int currentIndex = 0;
final PageController _pageController = PageController();
class _ExportAppState extends State<ExportApp> {
  @override
  Widget build(BuildContext context) {
    final pages = [
      {
        "image": "assets/Group 2805.png",
        "title": "E Shopping",
        "description": "Explore op organic fruits & grab them",
      },
      {
        "image": "assets/Group 2805.png",
        "title": "Delivery Arrived",
        "description": "Order is arrived at your Place",
      },
      {
        "image": "assets/Group 2805.png",
        "title": "Delivery Arrived",
        "description": "Order is arrived at your Place",
      },
    ];
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: PageView.builder(
          controller: _pageController,
          itemCount: pages.length,
          onPageChanged: (index) {
            setState(() {
              currentIndex = index;
            });
          },
          itemBuilder: (context, index) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
            Image.asset(pages[index]['image']!),
                const SizedBox(height: 20),
                Text(
                  pages[index]['title']!,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: height * 0.02),
                Text(
                  pages[index]['description']!,
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
                SizedBox(height: height * 0.02),
                SmoothPageIndicator(
                  controller: _pageController,
                  count: pages.length,
                  effect: WormEffect(
                    dotHeight: 12,
                    dotWidth: 12,
                    activeDotColor: Colors.green,
                  ),
                ),
                SizedBox(height: height * 0.02),
                FilledButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xff204F38),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(16),
                    ),
                    minimumSize: Size(150, 50),
                  ),
                  onPressed: () {
                    if(currentIndex < pages.length - 1){
                      _pageController.nextPage(duration: Duration(milliseconds: 300), curve: Curves.easeIn);
                    } else {
                      Navigator.pushNamed(context , AuthScreen.routeName);
                    }
                  },
                  child: Text(currentIndex==pages.length-1?"Get Started":"Next"),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
