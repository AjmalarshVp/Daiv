import 'dart:ui';

import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  OnboardingScreenState createState() => OnboardingScreenState();
}

class OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<Map<String, dynamic>> onboardingData = [
    {
      "image": AssetsPath.onBoardingImage,
      "title": const TextSpan(
        text: "Receive spiritual  ",
        style: TextStyle(
            color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
        children: [
          TextSpan(
            text: "bliss, ",
            style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold),
          ),
          TextSpan(
            text: "simple",
            style: TextStyle(color: Colors.white),
          ),
          TextSpan(
            text: " rituals, ",
            style: TextStyle(color: Colors.amber),
          ),
          TextSpan(
            text: "and ",
            style: TextStyle(color: Colors.white),
          ),
          TextSpan(
            text: "prasadam",
            style: TextStyle(color: Colors.amber),
          ),
          TextSpan(
            text: ".",
            style: TextStyle(color: Colors.white),
          ),
        ],
      ),
    },
    {
      "image": AssetsPath.onBoardingImage2,
      "title": const TextSpan(
        text: "",
        style: TextStyle(
            color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
        children: [
          TextSpan(
            text: "Puja items ",
            style: TextStyle(color: Colors.amber),
          ),
          TextSpan(
            text: "and , ",
            style: TextStyle(color: Colors.white),
          ),
          TextSpan(
            text: "priests, ",
            style: TextStyle(color: Colors.amber),
          ),
          TextSpan(
            text: "ready to serve your",
            style: TextStyle(color: Colors.white),
          ),
          TextSpan(
            text: " divine needs",
            style: TextStyle(color: Colors.amber),
          ),
          TextSpan(
            text: ".",
            style: TextStyle(color: Colors.white),
          ),
        ],
      ),
    },
    {
      "image": AssetsPath.onBoardingImage3,
      "title": const TextSpan(
        text: "Create your ",
        style: TextStyle(
            color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
        children: [
          TextSpan(
            text: "temple ",
            style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold),
          ),
          TextSpan(
            text: "and seek  ",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          TextSpan(
            text: "blessings ",
            style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold),
          ),
          TextSpan(
            text: "from your",
            style: TextStyle(color: Colors.white),
          ),
          TextSpan(
            text: " deity.",
            style: TextStyle(color: Colors.amber),
          ),
          TextSpan(
            text: ".",
            style: TextStyle(color: Colors.white),
          ),
        ],
      ),
    },
    {
      "image": AssetsPath.onBoardingImage4,
      "title": const TextSpan(
        text: "Learn through ",
        style: TextStyle(
            color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
        children: [
          TextSpan(
            text: "games ",
            style: TextStyle(color: Colors.amber),
          ),
          TextSpan(
            text: "and get a chance to",
            style: TextStyle(color: Colors.white),
          ),
          TextSpan(
            text: " win rewards",
            style: TextStyle(color: Colors.amber),
          ),
          TextSpan(
            text: ".",
            style: TextStyle(color: Colors.white),
          ),
        ],
      ),
    },
  ];

  void _onPageChanged(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _navigateToNextPage() {
    if (_currentIndex < onboardingData.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    }
  }

  void _navigateToPreviousPage() {
    if (_currentIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: onboardingData.length,
            onPageChanged: _onPageChanged,
            itemBuilder: (context, index) {
              return OnboardingPage(
                image: onboardingData[index]['image']!,
                title: onboardingData[index]['title']!,
              );
            },
          ),
          Positioned(
            top: 90,
            right: 0,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _currentIndex == onboardingData.length - 1
                  ? Container()
                  : Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        border: const Border(
                          top: BorderSide.none,
                          right: BorderSide(color: Colors.white, width: 1),
                          bottom: BorderSide(color: Colors.white, width: 1),
                        ),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(20),
                          bottomLeft: Radius.circular(20),
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      child: GestureDetector(
                        onTap: () {
                          _pageController.jumpToPage(onboardingData.length - 1);
                        },
                        child: const Text(
                          "Skip",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: ClipRRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(
                    sigmaX: 10.0, sigmaY: 10.0, tileMode: TileMode.mirror),
                child: Container(
                  height: 250,
                  decoration: BoxDecoration(
                      color: Colors.grey.withOpacity(0.2),
                      borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(20),
                          topLeft: Radius.circular(20)),
                      border: const Border(
                        top: BorderSide(color: Colors.white, width: 1.5),
                        bottom: BorderSide.none,
                      )),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 10),
                      RichText(
                        textAlign: TextAlign.center,
                        text: onboardingData[_currentIndex]["title"]
                            as InlineSpan,
                      ),
                      const Spacer(),
                      if (_currentIndex != onboardingData.length - 1)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: _navigateToPreviousPage,
                              child: Container(
                                width: 60,
                                height: 60,
                                decoration: const BoxDecoration(
                                    color: Colors.black12,
                                    border: Border(
                                      top: BorderSide(
                                          color: Colors.white, width: 0.5),
                                      left: BorderSide(
                                          color: Colors.white, width: 0.5),
                                      bottom: BorderSide.none,
                                    ),
                                    shape: BoxShape.circle),
                                child: const Icon(
                                  Icons.arrow_back_ios,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                            Row(
                              children:
                                  List.generate(onboardingData.length, (index) {
                                return Container(
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 4),
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: _currentIndex == index
                                        ? Colors.white
                                        : Colors.grey.withOpacity(0.6),
                                  ),
                                );
                              }),
                            ),
                            GestureDetector(
                              onTap: _navigateToNextPage,
                              child: Container(
                                width: 60,
                                height: 60,
                                decoration: const BoxDecoration(
                                    color: Colors.black12,
                                    border: Border(
                                      top: BorderSide(
                                          color: Colors.white, width: 0.5),
                                      left: BorderSide(
                                          color: Colors.white, width: 0.5),
                                      bottom: BorderSide.none,
                                    ),
                                    shape: BoxShape.circle),
                                child: const Icon(
                                  Icons.arrow_forward_ios,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                          ],
                        ),
                      if (_currentIndex == onboardingData.length - 1)
                        Container(
                          height: 54.0,
                          width: MediaQuery.of(context).size.width - 50,
                          decoration: const BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(6)),
                              gradient: LinearGradient(colors: [
                                Color(0xffCCCCCC),
                                Color(0xff1E1E1E)
                              ])),
                          child: ElevatedButton(
                            onPressed: () {
                              context.go(Routes.splashLanguageScreen);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 120, vertical: 17),
                            ),
                            child: const Text(
                              'Get Started',
                              style:
                                  TextStyle(color: Colors.white, fontSize: 16),
                            ),
                          ),
                        )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class OnboardingPage extends StatelessWidget {
  final String image;
  final InlineSpan title;

  const OnboardingPage({
    super.key,
    required this.image,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(
          image,
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
        ),
      ],
    );
  }
}

class NextScreen extends StatelessWidget {
  const NextScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text("Welcome to the next screen!")),
    );
  }
}
