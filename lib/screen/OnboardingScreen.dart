import 'package:_6_on_boarding_scroll/model/model.dart';
import 'package:_6_on_boarding_scroll/widget/doti%20indicator.dart';
import 'package:_6_on_boarding_scroll/widget/onboarding%20card.dart';
import 'package:flutter/material.dart';

class Onboardingscreen extends StatelessWidget {
  Onboardingscreen({super.key});
  final PageController _controller = PageController();
  final ValueNotifier<int> _currentPage = ValueNotifier(0);
  final List<OnboardingPage> pages = const [
    OnboardingPage(
        imagePath: "assets/image/text.png",
        imagePath2: "assets/image/Work From Home.png",
        Title: "Access AnyWhere",
        Subtitle:
            "The video call feature can be accessed\nfrom anywhere in your house to help you."),
    OnboardingPage(
        imagePath: "assets/image/text.png",
        imagePath2: "assets/image/Work From Home.png",
        Title: "You are my two ",
        Subtitle:
            "The video call feature can be accessed\nfrom anywhere in your house to help you."),
    OnboardingPage(
        imagePath: "assets/image/text.png",
        imagePath2: "assets/image/Work From Home.png",
        Title: "You Are My Three",
        Subtitle:
            "The video call feature can be accessed\nfrom anywhere in your house to help you."),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Column(
        children: [
          Expanded(
              child: PageView.builder(
            controller: _controller,
            itemCount: pages.length,
            onPageChanged: (index) => _currentPage.value = index,
            itemBuilder: (context, index) =>
                OnboardingContent(page: pages[index]),
          )),
          ValueListenableBuilder(
            valueListenable: _currentPage,
            builder: (context, value, _) {
              return Padding(
                padding: const EdgeInsets.fromLTRB(0, 0, 0, 30),
                child: Row(
                  // crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    pages.length,
                    (index) => DotIndicator(isActive: index == value),
                  ),
                ),
              );
            },
          ),
          ValueListenableBuilder(
            valueListenable: _currentPage,
            builder: (context, value, _) {
              return Padding(
                padding: const EdgeInsets.fromLTRB(80, 0, 80, 80),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                      backgroundColor: Colors.orange,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12))),
                  onPressed: () {
                    if (value < pages.length - 1) {
                      _controller.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut);
                    } else {
                      debugPrint("Onboarding finished!");
                    }
                  },
                  child: Text(
                    value == pages.length - 1 ? "get started" : "next ",
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              );
            },
          )
        ],
      )),
    );
  }
}
