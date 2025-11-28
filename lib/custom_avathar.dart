// // import 'package:flutter/material.dart';
// // import 'package:flutter/services.dart';
// // import 'dart:math';
// //
// // import 'package:lottie/lottie.dart';
// //
// // class AvatarCarousel extends StatefulWidget {
// //   @override
// //   _AvatarCarouselState createState() => _AvatarCarouselState();
// // }
// //
// // class _AvatarCarouselState extends State<AvatarCarousel> {
// //   late PageController _pageController;
// //   double currentPage = 2.0;
// //
// //   final List<String> avatarImages = [
// //     AssetsPath.god1,
// //     AssetsPath.god2,
// //     AssetsPath.god3,
// //     AssetsPath.god1,
// //     AssetsPath.god2
// //   ];
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     _pageController = PageController(
// //       initialPage: currentPage.toInt(),
// //       viewportFraction: 0.35, // Show some of left/right
// //     );
// //     _pageController.addListener(() {
// //       setState(() {
// //         currentPage = _pageController.page ?? currentPage;
// //       });
// //     });
// //   }
// //
// //   @override
// //   void dispose() {
// //     _pageController.dispose();
// //     super.dispose();
// //   }
// //
// //   Widget _buildAvatar(int index) {
// //     final double diff = index - currentPage;
// //     final bool isCenter = diff.abs() < 0.5;
// //     final double scale = 1.0 - min(diff.abs() * 0.3, 0.3);
// //     final double translateY = min(diff.abs() * 15, 20);
// //     final double radius = 30;
// //
// //     return Transform.translate(
// //       offset: Offset(0, translateY),
// //       child: Transform.scale(
// //         scale: scale,
// //         child: GestureDetector(
// //           onTap: () {
// //             HapticFeedback.selectionClick();
// //             print('Tapped $index');
// //           },
// //           child: AnimatedContainer(
// //             duration: const Duration(milliseconds: 200),
// //             padding: EdgeInsets.all(isCenter ? 3 : 1),
// //             decoration: BoxDecoration(
// //               shape: BoxShape.circle,
// //               border:
// //                   isCenter ? Border.all(color: Colors.amber, width: 3) : null,
// //               boxShadow: isCenter
// //                   ? [
// //                       BoxShadow(
// //                         color: Colors.amber.withOpacity(0.6),
// //                         blurRadius: 10,
// //                         spreadRadius: 2,
// //                       )
// //                     ]
// //                   : [],
// //             ),
// //             child: CircleAvatar(
// //               radius: isCenter ? 30 : 40,
// //               backgroundImage: AssetImage(avatarImages[index]),
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final screenWidth = MediaQuery.of(context).size.width;
// //     final avatarSpacing = 40.0;
// //
// //     // Sorted drawing so center is last = on top
// //     List<int> sortedIndices = List.generate(avatarImages.length, (i) => i);
// //     sortedIndices.sort((a, b) {
// //       double da = (a - currentPage).abs();
// //       double db = (b - currentPage).abs();
// //       return db.compareTo(da); // center drawn last
// //     });
// //
// //     return Scaffold(
// //       backgroundColor: Colors.black,
// //       body: Column(
// //         children: [
// //           const SizedBox(height: 40),
// //           const Text(
// //             'Carousal_menu',
// //             style: TextStyle(color: Colors.white, fontSize: 20),
// //           ),
// //           const SizedBox(height: 20),
// //           Container(
// //             height: 100,
// //             child: Stack(
// //               alignment: Alignment.center,
// //               clipBehavior: Clip.none,
// //               children: [
// //                 ...sortedIndices.map((index) {
// //                   double dx = (index - currentPage) * avatarSpacing;
// //                   return Positioned(
// //                     left: screenWidth / 2 - 40 + dx,
// //                     child: _buildAvatar(index),
// //                   );
// //                 }),
// //                 // Invisible PageView for scrolling
// //                 Positioned.fill(
// //                   child: PageView.builder(
// //                     controller: _pageController,
// //                     itemCount: avatarImages.length,
// //                     itemBuilder: (context, index) => const SizedBox(),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
// //
// import 'package:lottie/lottie.dart';
//
// import 'common_import.dart';
// import 'package:daiv/utils/constants/assets_path.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'dart:math';
//
// class CheckLottie extends StatefulWidget {
//   const CheckLottie({super.key});
//
//   @override
//   State<CheckLottie> createState() => _CheckLottieState();
// }
//
// class _CheckLottieState extends State<CheckLottie> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: Center(child: Lottie.asset("assets/lottie/Aarti thaal.json")),
//     );
//   }
// }
//
//
// class AvatarCarousel extends StatefulWidget {
//   @override
//   _AvatarCarouselState createState() => _AvatarCarouselState();
// }
//
// class _AvatarCarouselState extends State<AvatarCarousel> {
//   late PageController _pageController;
//   double currentPage = 2.0;
//
//   final List<String> avatarImages = [
//     AssetsPath.god1,
//     AssetsPath.god2,
//     AssetsPath.god3,
//     AssetsPath.god1,
//     AssetsPath.god2,
//   ];
//
//   @override
//   void initState() {
//     super.initState();
//     _pageController = PageController(
//       initialPage: currentPage.toInt(),
//       viewportFraction: 0.35, // Show some of left/right
//     );
//     _pageController.addListener(() {
//       setState(() {
//         currentPage = _pageController.page ?? currentPage;
//       });
//     });
//   }
//
//   @override
//   void dispose() {
//     _pageController.dispose();
//     super.dispose();
//   }
//
//   Widget _buildAvatar(int index) {
//     final double diff = index - currentPage;
//     final bool isCenter = diff.abs() < 0.5;
//     final double scale = 1.0 - min(diff.abs() * 0.3, 0.3);
//     final double radius = isCenter ? 34 : 46;
//
//     return Transform.scale(
//       scale: scale,
//       child: GestureDetector(
//         onTap: () {
//           HapticFeedback.selectionClick();
//           print('Tapped $index');
//         },
//         child: AnimatedContainer(
//           duration: Duration(milliseconds: 200),
//           padding: EdgeInsets.all(isCenter ? 3 : 1),
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             border: isCenter ? Border.all(color: Colors.amber, width: 3) : null,
//             boxShadow: isCenter
//                 ? [
//                     BoxShadow(
//                       color: Colors.amber.withOpacity(0.6),
//                       blurRadius: 10,
//                       spreadRadius: 2,
//                     )
//                   ]
//                 : [],
//           ),
//           child: CircleAvatar(
//             radius: isCenter ? 35 : 40,
//             backgroundImage: AssetImage(avatarImages[index]),
//           ),
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final avatarSpacing = 40.0;
//
//     List<int> sortedIndices = List.generate(avatarImages.length, (i) => i);
//     sortedIndices.sort((a, b) {
//       double da = (a - currentPage).abs();
//       double db = (b - currentPage).abs();
//       return db.compareTo(da);
//     });
//
//     return SizedBox(
//       height: 120,
//       child: Stack(
//         alignment: Alignment.center,
//         clipBehavior: Clip.none,
//         children: [
//           // ...sortedIndices.map((index) {
//           //   double dx = ((index - currentPage) * avatarSpacing).clamp(-screenWidth, screenWidth);
//           //   return AnimatedPositioned(
//           //     duration: Duration(milliseconds: 200),
//           //     curve: Curves.easeOut,
//           //     top: 0,
//           //     left: screenWidth / 2 - 40 + dx,
//           //     child: _buildAvatar(index),
//           //   );
//           // }),
//
//           ...sortedIndices.map((index) {
//             double dx = (index - currentPage) * avatarSpacing;
//             return Positioned(
//               top: 0,
//               left: screenWidth / 2 - 40 + dx,
//               child: _buildAvatar(index),
//             );
//           }),
//           Positioned.fill(
//             child: PageView.builder(
//               controller: _pageController,
//               itemCount: avatarImages.length,
//               itemBuilder: (context, index) => const SizedBox(),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // import 'package:flutter/material.dart';
// // import 'package:flutter/services.dart';
// // import 'dart:math';
// //
// // class AvatarCarousel extends StatefulWidget {
// //   @override
// //   _AvatarCarouselState createState() => _AvatarCarouselState();
// // }
// //
// // class _AvatarCarouselState extends State<AvatarCarousel> {
// //   late PageController _pageController;
// //   double currentPage = 2.0;
// //
// //   final List<String> avatarImages = [
// //     'assets/god1.png',
// //     'assets/god2.png',
// //     'assets/god3.png',
// //     'assets/god4.png',
// //     'assets/god5.png',
// //   ];
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     _pageController = PageController(
// //       initialPage: currentPage.toInt(),
// //       viewportFraction: 0.35,
// //     );
// //     _pageController.addListener(() {
// //       setState(() {
// //         currentPage = _pageController.page ?? currentPage;
// //       });
// //     });
// //   }
// //
// //   @override
// //   void dispose() {
// //     _pageController.dispose();
// //     super.dispose();
// //   }
// //
// //   Widget _buildAvatar(int index) {
// //     final double diff = index - currentPage;
// //     final bool isCenter = diff.abs() < 0.5;
// //     final double scale = 1.0 - min(diff.abs() * 0.3, 0.3);
// //     final double radius = isCenter ? 34 : 44;
// //
// //     return Transform.scale(
// //       scale: scale,
// //       child: GestureDetector(
// //         onTap: () {
// //           HapticFeedback.selectionClick();
// //           print('Tapped $index');
// //           _pageController.animateToPage(index,
// //               duration: Duration(milliseconds: 300), curve: Curves.easeOut);
// //         },
// //         child: Container(
// //           padding: EdgeInsets.all(isCenter ? 3 : 1),
// //           decoration: BoxDecoration(
// //             shape: BoxShape.circle,
// //             border: isCenter ? Border.all(color: Colors.amber, width: 3) : null,
// //             boxShadow: isCenter
// //                 ? [
// //               BoxShadow(
// //                 color: Colors.amber.withOpacity(0.6),
// //                 blurRadius: 10,
// //                 spreadRadius: 2,
// //               )
// //             ]
// //                 : [],
// //           ),
// //           child: CircleAvatar(
// //             radius: radius,
// //             backgroundImage: AssetImage(avatarImages[index]),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final screenWidth = MediaQuery.of(context).size.width;
// //     final avatarSpacing = 68.0;
// //
// //     // Calculate indices to show (center +/- 2)
// //     int centerIndex = currentPage.round();
// //     int startIndex = max(centerIndex - 2, 0);
// //     int endIndex = min(centerIndex + 2, avatarImages.length - 1);
// //
// //     List<int> visibleIndices =
// //     List.generate(endIndex - startIndex + 1, (i) => startIndex + i);
// //
// //     // Sort by distance descending so farther ones are drawn first (behind)
// //     visibleIndices.sort((a, b) =>
// //         (b - currentPage).abs().compareTo((a - currentPage).abs()));
// //
// //     return Scaffold(
// //       backgroundColor: Colors.black,
// //       body: Column(
// //         children: [
// //           const SizedBox(height: 40),
// //           const Text(
// //             'Carousel_menu',
// //             style: TextStyle(color: Colors.white, fontSize: 20),
// //           ),
// //           const SizedBox(height: 20),
// //           SizedBox(
// //             height: 120,
// //             child: Stack(
// //               alignment: Alignment.center,
// //               clipBehavior: Clip.none,
// //               children: [
// //                 // Avatars positioned and layered
// //                 ...visibleIndices.map((index) {
// //                   double dx = (index - currentPage) * avatarSpacing;
// //                   return Positioned(
// //                     top: 0,
// //                     left: screenWidth / 2 - 40 + dx,
// //                     child: _buildAvatar(index),
// //                   );
// //                 }),
// //                 // Invisible PageView for scrolling gestures
// //                 Positioned.fill(
// //                   child: PageView.builder(
// //                     controller: _pageController,
// //                     itemCount: avatarImages.length,
// //                     itemBuilder: (_, __) => const SizedBox(),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
//
// //
// // class HorizontalPageView extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: PageView.builder(
// //         scrollDirection: Axis.horizontal,
// //         itemCount: 3,
// //         itemBuilder: (context, horizontalIndex) {
// //           return VerticalPageView(horizontalIndex: horizontalIndex);
// //         },
// //       ),
// //     );
// //   }
// // }
// //
// // class VerticalPageView extends StatelessWidget {
// //   final int horizontalIndex;
// //
// //   const VerticalPageView({required this.horizontalIndex});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return PageView.builder(
// //       scrollDirection: Axis.vertical,
// //       itemCount: 5,
// //       itemBuilder: (context, verticalIndex) {
// //         return Container(
// //           color: Colors.primaries[(horizontalIndex + verticalIndex) % Colors.primaries.length],
// //           child: Center(
// //             child: Text(
// //               'H: $horizontalIndex\nV: $verticalIndex',
// //               style: TextStyle(fontSize: 32, color: Colors.white),
// //               textAlign: TextAlign.center,
// //             ),
// //           ),
// //         );
// //       },
// //     );
// //   }
// // }
//
// class HorizontalPageView extends StatelessWidget {
//   final List<List<String>> verticalDataPerHorizontal = [
//     ['H0 - V0', 'H0 - V1', 'H0 - V2'],
//     ['H1 - V0', 'H1 - V1'],
//     ['H2 - V0', 'H2 - V1', 'H2 - V2', 'H2 - V3'],
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: PageView.builder(
//         scrollDirection: Axis.horizontal,
//         itemCount: verticalDataPerHorizontal.length,
//         itemBuilder: (context, horizontalIndex) {
//           final verticalData = verticalDataPerHorizontal[horizontalIndex];
//           return VerticalPageView(
//             horizontalIndex: horizontalIndex,
//             verticalItems: verticalData,
//           );
//         },
//       ),
//     );
//   }
// }
//
// class VerticalPageView extends StatelessWidget {
//   final int horizontalIndex;
//   final List<String> verticalItems;
//
//   const VerticalPageView({
//     required this.horizontalIndex,
//     required this.verticalItems,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return PageView.builder(
//       scrollDirection: Axis.vertical,
//       itemCount: verticalItems.length,
//       itemBuilder: (context, verticalIndex) {
//         return Container(
//           color: Colors.primaries[
//               (horizontalIndex + verticalIndex) % Colors.primaries.length],
//           child: Center(
//             child: Text(
//               verticalItems[verticalIndex],
//               style: TextStyle(fontSize: 32, color: Colors.white),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
