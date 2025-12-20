import 'package:flutter/material.dart';

class OnboardingPage extends StatelessWidget {
  final String image;
  final String title;
  final String description;

  const OnboardingPage({
    super.key,
    required this.image,
    required this.title,
    required this.description,
  });
  

  @override
  Widget build(BuildContext context) {
        var height = MediaQuery.of(context).size.height;

    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Image.asset(image),
        SizedBox(height: height * 0.02),
        Text(title),
        SizedBox(height: height * 0.02),
        Text(description),
      ],
    );
  }
}
