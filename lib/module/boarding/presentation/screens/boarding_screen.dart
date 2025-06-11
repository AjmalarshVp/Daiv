import 'dart:ui';

import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  OnboardingScreenState createState() => OnboardingScreenState();
}

class OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  void _onPageChanged(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _navigateToNextPage() {
    if (_currentIndex < 3) {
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
    final localization = AppLocalizations.of(context)!;
    final List<Map<String, String>> onboardingData = [
      {
        "image": AssetsPath.onBoardingImage,
        "headtext": localization.exploreTempleSeva,
        "title": '${localization.experienceArchanaPooja}',
      },
      {
        "image": "assets/images/onBoardingImage_2.png",
        "headtext": localization.findPurohit,
        "title": '${localization.shareDetailsPurohit}',
      },
      {
        "image": AssetsPath.onBoardingImage3,
        "headtext": localization.createYourDaivMandir,
        "title": '${localization.craftDevotionSpace}',
      },
      {
        "image": AssetsPath.onBoardingImage4,
        "headtext": localization.getPujaSamagri,
        "title": '${localization.findPoojaNeeds}',
      },
    ];

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return Scaffold(
      body: Stack(
        children: [
          Stack(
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
                top: 90.h,
                right: 0,
                child: AnimatedSwitcher(
                  switchInCurve: Curves.easeInBack,
                  switchOutCurve: Curves.easeInBack,
                  duration: const Duration(milliseconds: 300),
                  child: _currentIndex == onboardingData.length - 1
                      ? Container()
                      : GestureDetector(
                          onTap: () {
                            _pageController
                                .jumpToPage(onboardingData.length - 1);
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: const Color(0xff86421E).withOpacity(0.3),
                              border: const Border(
                                top: BorderSide.none,
                                right:
                                    BorderSide(color: Colors.white, width: 1),
                                bottom:
                                    BorderSide(color: Colors.white, width: 1),
                              ),
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(20),
                                bottomLeft: Radius.circular(20),
                              ),
                            ),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            child: Text(
                              localization.skip,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 20, right: 10, left: 10),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: ClipRRect(
                  child: BackdropFilter(
                filter: ImageFilter.blur(
                    sigmaX: 10.0, sigmaY: 10.0, tileMode: TileMode.mirror),
                child: Container(
                  height: 275.h,
                  decoration: BoxDecoration(
                      image: const DecorationImage(
                          image: AssetImage(
                              "assets/images/Continue_reading-2.png"),
                          fit: BoxFit.fitWidth),
                      color: Colors.grey.withOpacity(0.2),
                      borderRadius: const BorderRadius.all(Radius.circular(20)),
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
                      4.hGap,
                      Text(
                        onboardingData[_currentIndex]["headtext"]!,
                        style: style.bold24?.copyWith(
                          color: const Color(0xFFF2CF66),
                          fontSize: 21.w,
                          fontFamily: "CabinetGrotesk",
                        ),
                      ),
                      13.hGap,
                      SizedBox(
                        // color: Colors.red,
                        // // width: 343.w,
                        height: 100.h,
                        child: Text(
                          onboardingData[_currentIndex]["title"]!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 19.w,
                            fontWeight: FontWeight.bold,
                            fontFamily: "CabinetGrotesk",
                            shadows: [
                              Shadow(
                                offset: Offset(0, 1),
                                blurRadius: 6.0,
                                color: Colors.black45,
                              ),
                            ],
                          ),
                        ),
                      ),
                      10.hGap,
                      if (_currentIndex != onboardingData.length - 1)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Left Arrow Button
                            _currentIndex == 0
                                ? SizedBox(
                                    width: 60.w,
                                    height: 60.h,
                                  )
                                : GestureDetector(
                                    onTap: _currentIndex == 0
                                        ? () {}
                                        : _navigateToPreviousPage,
                                    child: Container(
                                      width: 60.w,
                                      height: 60.h,
                                      decoration: const BoxDecoration(
                                          color: Colors.transparent,
                                          // _currentIndex == 0
                                          //     ? Colors.transparent
                                          //     : const Color(0xffBB3900)
                                          //         .withOpacity(0.5),
                                          border: Border(
                                            top: BorderSide(
                                                color: Colors.white,
                                                width: 0.5),
                                            // White border on top
                                            left: BorderSide(
                                                color: Colors.white,
                                                width: 0.5),
                                            // White border on left
                                            bottom: BorderSide.none,
                                          ),
                                          shape:
                                              BoxShape.circle // Rounded corners
                                          ),
                                      child: Icon(
                                        Icons.arrow_back_ios,
                                        color: _currentIndex == 0
                                            ? Colors.grey
                                            : Colors.white,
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
                                  width: 8.w,
                                  height: 8.h,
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
                                width: 60.w,
                                height: 60.h,
                                decoration: BoxDecoration(
                                    color: const Color(0xffBB3900)
                                        .withOpacity(0.5),
                                    border: const Border(
                                      top: BorderSide(
                                          color: Colors.white, width: 0.5),
                                      left: BorderSide(
                                          color: Colors.white, width: 0.5),
                                      bottom: BorderSide
                                          .none, // No border on bottom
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
                            // height: 54.0,
                            width: MediaQuery.of(context).size.width - 50,
                            decoration: const BoxDecoration(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(15)),
                                gradient: LinearGradient(colors: [
                                  Color(0xffCCCCCC),
                                  Color(0xff1E1E1E)
                                ])),
                            child: CommonElevatedButton(
                                onPressed: () {
                                  // context.go(Routes.mainTab);
                                  context.go(Routes.splashLanguageScreen);
                                },
                                label: localization.getStarted)

                            // ElevatedButton(
                            //   onPressed: () {
                            //     context.go(Routes.splashLanguageScreen);
                            //   },
                            //   style: ElevatedButton.styleFrom(
                            //     backgroundColor: Colors.transparent,
                            //     shadowColor: Colors.transparent,
                            //     padding: const EdgeInsets.symmetric(
                            //         horizontal: 70, vertical: 17),
                            //   ),
                            //   child: Text(
                            //     localization.getStarted,
                            //     style: const TextStyle(
                            //         color: Colors.white, fontSize: 16),
                            //   ),
                            // ),
                            )
                    ],
                  ),
                ),
              )),
            ),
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
          fit: BoxFit.fill,
          width: double.infinity,
          height: double.infinity,
        ),
      ],
    );
  }
}
