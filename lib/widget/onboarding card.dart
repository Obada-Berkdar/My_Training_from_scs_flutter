import 'package:_6_on_boarding_scroll/model/model.dart';
import 'package:flutter/material.dart';

class OnboardingContent extends StatelessWidget {
  final OnboardingPage page;
  const OnboardingContent({super.key, required this.page});

  @override
  Widget build(BuildContext context) {
    return Column(
      // mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        SizedBox(
          height: 50,
        ),
        Image.asset(page.imagePath),
        SizedBox(
          height: 50,
        ),
        Image.asset(page.imagePath2),
        SizedBox(
          height: 40,
        ),
        Text(
          page.Title,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xff262626),
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(
          height: 20,
        ),
        Text(
          page.Subtitle,
          style: const TextStyle(
            fontSize: 16,
            color: Color(0xffA6A6A6),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
