import 'dart:ui';

import 'package:daiv/utils/constants/assets_path.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<Map<String, String>> onboardingData = [
    {
      "image": AssetsPath.onBoardingImage,
      // Add your images here
      "title": "Receive spiritual bliss, simple rituals, and prasadam.",
    },
    {
      "image": AssetsPath.onBoardingImage2,
      "title": "Puja items and priests, ready to serve your divine needs.",
    },
    {
      "image": AssetsPath.onBoardingImage3,
      "title": "Create your temple and seek blessings from your deity.",
    },
    {
      "image": AssetsPath.onBoardingImage4,
      "title": "Learn through games and get a chance to win rewards.",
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
        curve: Curves.easeInOut,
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
                          topLeft: Radius.circular(20), // Top left rounded
                          bottomLeft:
                              Radius.circular(20), // Bottom left rounded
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
              filter: new ImageFilter.blur(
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
                      bottom: BorderSide.none, // No border on bottom
                    ) // Rounded corners
                    ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                // Inner padding
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 10),
                    Text(
                      onboardingData[_currentIndex]["title"]!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        shadows: [
                          Shadow(
                            offset: Offset(0, 1),
                            blurRadius: 6.0,
                            color: Colors.black45,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 60),
                    if (_currentIndex != onboardingData.length - 1)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Left Arrow Button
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
                                    // White border on top
                                    left: BorderSide(
                                        color: Colors.white, width: 0.5),
                                    // White border on left
                                    bottom:
                                        BorderSide.none, // No border on bottom
                                  ),
                                  shape: BoxShape.circle // Rounded corners
                                  ),
                              child: const Icon(
                                Icons.arrow_back_ios,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                          ),
                          // Page Indicator Dots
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
                          // Right Arrow Button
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
                                    // White border on top
                                    left: BorderSide(
                                        color: Colors.white, width: 0.5),
                                    // White border on left
                                    bottom:
                                        BorderSide.none, // No border on bottom
                                  ),
                                  shape: BoxShape.circle // Rounded corners
                                  ),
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
                        width: double.infinity,
                        // Ensures the button takes up full width
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.orange, Colors.yellow],
                            // Set gradient colors
                            begin: Alignment.topLeft,
                            // Gradient direction
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(
                              8), // Optional: for rounded corners
                        ),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 120, vertical: 17),
                            // foregroundColor: Colors.transparent, // Make the button's background transparent to show gradient
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                  8), // Ensuring rounded corners for the button itself
                            ),
                          ),
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => NextScreen(),
                              ),
                            );
                          },
                          child: const Text(
                            "Get started",
                            style: TextStyle(
                                fontSize: 18,
                                color: Colors.white), // Text color
                          ),
                        ),
                      )

                    // Container(
                    //   width: double.infinity,
                    //   // Ensure button takes full width
                    //   decoration: BoxDecoration(
                    //     gradient: LinearGradient(
                    //       colors: [Colors.orange, Colors.yellow],
                    //       // Set gradient colors
                    //       begin: Alignment.topLeft,
                    //       // Gradient direction
                    //       end: Alignment.bottomRight,
                    //     ),
                    //     borderRadius: BorderRadius.circular(
                    //         8), // Optional: for rounded corners
                    //   ),
                    //   child: ElevatedButton(
                    //     style: ElevatedButton.styleFrom(
                    //       padding: const EdgeInsets.symmetric(
                    //           horizontal: 120, vertical: 17),
                    //       foregroundColor: Colors.red,
                    //       // Makes the button's background transparent to show the gradient
                    //       shape: RoundedRectangleBorder(
                    //         borderRadius: BorderRadius.circular(8),
                    //       ),
                    //     ),
                    //     onPressed: () {
                    //       Navigator.pushReplacement(
                    //         context,
                    //         MaterialPageRoute(
                    //           builder: (context) => NextScreen(),
                    //         ),
                    //       );
                    //     },
                    //     child: const Text(
                    //       "Get started",
                    //       style: TextStyle(fontSize: 18, color: Colors.white),
                    //     ),
                    //   ),
                    // ),

                    // Container(
                    //   child: ElevatedButton(
                    //     style: ElevatedButton.styleFrom(
                    //       padding: const EdgeInsets.symmetric(
                    //           horizontal: 120, vertical: 17),
                    //       shape: RoundedRectangleBorder(
                    //         borderRadius: BorderRadius.circular(0),
                    //       ),
                    //     ),
                    //     onPressed: () {
                    //       Navigator.pushReplacement(
                    //         context,
                    //         MaterialPageRoute(
                    //           builder: (context) => NextScreen(),
                    //         ),
                    //       );
                    //     },
                    //     child: const Text(
                    //       "Get started",
                    //       style: TextStyle(fontSize: 18),
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              ),
            )),
          ),
        ],
      ),
    );
  }
}

class OnboardingPage extends StatelessWidget {
  final String image;
  final String title;

  const OnboardingPage({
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
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text("Welcome to the next screen!")),
    );
  }
}
