import 'dart:math';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
//
class InfiniteAvatarCarousel extends StatefulWidget {
  const InfiniteAvatarCarousel({super.key});

  @override
  State<InfiniteAvatarCarousel> createState() => _InfiniteAvatarCarouselState();
}

class _InfiniteAvatarCarouselState extends State<InfiniteAvatarCarousel> {
  final PageController _pageController = PageController(initialPage: 0);
  final List<String> avatarImages = [
    AssetsPath.god1,
    AssetsPath.god2,
    AssetsPath.god3,
    AssetsPath.godlakshmi,
    AssetsPath.ganesha1,
  ];

  final double avatarSpacing = 60.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PreferredSize(
        preferredSize: const Size.fromHeight(90),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final screenWidth = constraints.maxWidth;
            return Material(
              elevation: 0,
              color: Colors.transparent,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  AnimatedBuilder(
                    animation: _pageController,
                    builder: (context, child) {
                      double currentPage = _pageController.hasClients &&
                          _pageController.page != null
                          ? _pageController.page!
                          : _pageController.initialPage.toDouble();
                      int centerIndex = currentPage.round();
                      int total = avatarImages.length;

                      return Stack(
                        children: List.generate(5, (i) {
                          int offsetFromCenter = i - 2; // [-2, -1, 0, 1, 2]
                          int actualIndex =
                              (centerIndex + offsetFromCenter + total) % total;

                          double dx = offsetFromCenter * avatarSpacing;
                          double scale = 1 -
                              (0.2 * offsetFromCenter.abs()).clamp(0.0, 0.2);
                          double opacity = 1 -
                              (0.5 * offsetFromCenter.abs()).clamp(0.0, 0.5);

                          return Positioned(
                            top: 50,
                            left: screenWidth / 2 - 40 + dx,
                            child: Opacity(
                              opacity: opacity,
                              child: Transform.scale(
                                scale: scale,
                                child: _buildAvatar(actualIndex, centerIndex == actualIndex),
                              ),
                            ),
                          );
                        }),
                      );
                    },
                  ),
                  Positioned.fill(
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: avatarImages.length,
                      onPageChanged: (int index) {
                        HapticFeedback.selectionClick();
                      },
                      itemBuilder: (context, index) => const SizedBox(),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildAvatar(int index, bool isCenter) {
    return GestureDetector(
      onTap: () {
        _pageController.animateToPage(
          index,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
        HapticFeedback.selectionClick();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.all(isCenter ? 3 : 1),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: isCenter ? Border.all(color: Colors.amber, width: 3) : null,
          boxShadow: isCenter
              ? [
            BoxShadow(
              color: Colors.amber.withOpacity(0.6),
              blurRadius: 10,
              spreadRadius: 2,
            )
          ]
              : [],
        ),
        child: CircleAvatar(
          radius: isCenter ? 35 : 40,
          backgroundImage: AssetImage(avatarImages[index]),
        ),
      ),
    );
  }
}




class AvatarCarousel2 extends StatefulWidget {
  const AvatarCarousel2({super.key});

  @override
  State<AvatarCarousel2> createState() => _AvatarCarousel2State();
}

class _AvatarCarousel2State extends State<AvatarCarousel2> {

  final List<String> avatarImages = [
    AssetsPath.god1,
    AssetsPath.god2,
    AssetsPath.god3,
    AssetsPath.godlakshmi,
    AssetsPath.ganesha1,

  ];

  final PageController _pageController = PageController(viewportFraction: 1);
  int _currentPage = 0;

  static const double avatarSpacing = 50;

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      if (_pageController.page != null) {
        setState(() {
          _currentPage = _pageController.page!.round();
        });
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(120),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final screenWidth = constraints.maxWidth;
          final total = avatarImages.length;
          final double currentPage =
          _pageController.hasClients && _pageController.page != null
              ? _pageController.page!
              : _currentPage.toDouble();

          int centerIndex = currentPage.round();

          List<Widget> avatarWidgets = [];

          for (int i = 0; i < 5; i++) {
            int offsetFromCenter = i - 2; // -2, -1, 0, 1, 2
            int actualIndex =
                (centerIndex + offsetFromCenter + total) % total;

            double dx = offsetFromCenter * avatarSpacing;
            double scale = 1 - (0.2 * offsetFromCenter.abs()).clamp(0.0, 0.2);
            double opacity =
                1 - (0.5 * offsetFromCenter.abs()).clamp(0.0, 0.5);

            Widget avatar = Positioned(
              top: 50,
              left: screenWidth / 2 - 40 + dx,
              child: Opacity(
                opacity: opacity,
                child: Transform.scale(
                  scale: scale,
                  child: _buildAvatar(actualIndex, offsetFromCenter == 0),
                ),
              ),
            );

            if (offsetFromCenter == 0) {
              avatarWidgets.add(avatar); // center on top
            } else {
              avatarWidgets.insert(0, avatar); // behind
            }
          }

          return Stack(
            clipBehavior: Clip.none,
            children: [
              Stack(children: avatarWidgets),
              Positioned.fill(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: avatarImages.length,
                  onPageChanged: (int index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemBuilder: (context, index) => const SizedBox(),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildAvatar(int index, bool isCenter) {
    return GestureDetector(
      onTap: () {
        _pageController.animateToPage(
          index,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
        HapticFeedback.selectionClick();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.all(isCenter ? 3 : 1),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: isCenter ? Border.all(color: Colors.amber, width: 3) : null,
          boxShadow: isCenter
              ? [
            BoxShadow(
              color: Colors.amber.withOpacity(0.6),
              blurRadius: 10,
              spreadRadius: 2,
            )
          ]
              : [],
        ),
        child: CircleAvatar(
          radius: isCenter ? 35 : 40,
          backgroundImage: AssetImage(avatarImages[index]),
        ),
      ),
    );
  }
}



//
// class InfiniteAvatarCarousel extends StatefulWidget {
//   const InfiniteAvatarCarousel({Key? key}) : super(key: key);
//
//   @override
//   State<InfiniteAvatarCarousel> createState() => _InfiniteAvatarCarouselState();
// }
//
// class _InfiniteAvatarCarouselState extends State<InfiniteAvatarCarousel> {
//   final List<String> avatarImages = [
//     AssetsPath.god1,
//     AssetsPath.god2,
//     AssetsPath.god3,
//     AssetsPath.godlakshmi,
//     AssetsPath.ganesha1,
//
//   ];
//   final double avatarSpacing = 70;
//   late final int initialPage;
//   late final PageController _pageController;
//
//   @override
//   void initState() {
//     super.initState();
//     initialPage = 1000; // large number for infinite scroll illusion
//     _pageController = PageController(initialPage: initialPage, viewportFraction: 1);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 120,
//       child: LayoutBuilder(
//         builder: (context, constraints) {
//           final screenWidth = constraints.maxWidth;
//
//           return Stack(
//             clipBehavior: Clip.none,
//             children: [
//               AnimatedBuilder(
//                 animation: _pageController,
//                 builder: (context, child) {
//                   double currentPage = _pageController.hasClients && _pageController.page != null
//                       ? _pageController.page!
//                       : initialPage.toDouble();
//
//                   // Calculate indices sorted by closeness to center for correct layering
//                   List<int> indices = List.generate(5, (i) => i - 2); // from -2 to +2
//                   indices.sort((a, b) => (a - currentPage).abs().compareTo((b - currentPage).abs()));
//
//                   return Stack(
//                     children: indices.map((offset) {
//                       int index = ((currentPage.round() + offset) % avatarImages.length + avatarImages.length) % avatarImages.length;
//
//                       double dx = offset * avatarSpacing;
//                       double scale = 1 - (0.2 * offset.abs()).clamp(0.0, 0.2);
//                       double opacity = 1 - (0.5 * offset.abs()).clamp(0.0, 0.5);
//
//                       // Position avatars so that center is at screenWidth/2
//                       return Positioned(
//                         top: 40,
//                         left: screenWidth / 2 - 40 + dx,
//                         child: Opacity(
//                           opacity: opacity,
//                           child: Transform.scale(
//                             scale: scale,
//                             child: _buildAvatar(index, offset == 0),
//                           ),
//                         ),
//                       );
//                     }).toList(),
//                   );
//                 },
//               ),
//               // Transparent PageView to handle swipes
//               Positioned.fill(
//                 child: PageView.builder(
//                   controller: _pageController,
//                   itemBuilder: (_, index) => const SizedBox(),
//                 ),
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildAvatar(int index, bool isCenter) {
//     final double radius = isCenter ? 34 : 28;
//     return GestureDetector(
//       onTap: () {
//         int pageIndex = _pageController.page?.round() ?? initialPage;
//         int targetPage = pageIndex - (pageIndex % avatarImages.length) + index;
//         _pageController.animateToPage(
//           targetPage,
//           duration: const Duration(milliseconds: 300),
//           curve: Curves.easeInOut,
//         );
//         HapticFeedback.selectionClick();
//         print('Tapped avatar index: $index');
//       },
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         padding: EdgeInsets.all(isCenter ? 3 : 1),
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           border: isCenter ? Border.all(color: Colors.amber, width: 3) : null,
//           boxShadow: isCenter
//               ? [
//             BoxShadow(
//               color: Colors.amber.withOpacity(0.6),
//               blurRadius: 10,
//               spreadRadius: 2,
//             )
//           ]
//               : [],
//         ),
//         child: CircleAvatar(
//           radius: radius,
//           backgroundImage: AssetImage(avatarImages[index]),
//           backgroundColor: Colors.grey[200],
//         ),
//       ),
//     );
//   }
// }




class AvatarCarouse extends StatefulWidget {
  const AvatarCarouse({Key? key}) : super(key: key);

  @override
  State<AvatarCarouse> createState() => _AvatarCarouseState();
}

class _AvatarCarouseState extends State<AvatarCarouse> {
  final List<String> avatarImages = [
    AssetsPath.god1,
    AssetsPath.god2,
    AssetsPath.god3,
    AssetsPath.godlakshmi,
    AssetsPath.ganesha1,

  ];

  final double avatarSpacing = 50;

  late final PageController _pageController;
  final int initialPage = 1000; // Large number for infinite effect

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: initialPage);
  }

  int _getAvatarIndex(int position) {
    // Wrap around avatarImages length safely
    final int len = avatarImages.length;
    return (position % len + len) % len;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final screenWidth = constraints.maxWidth;

          return Stack(
            clipBehavior: Clip.none,
            children: [
              AnimatedBuilder(
                animation: _pageController,
                builder: (context, _) {
                  double currentPage = _pageController.hasClients && _pageController.page != null
                      ? _pageController.page!
                      : initialPage.toDouble();

                  // Sort the 5 avatars by distance from center to get layering right
                  List<int> offsets = List.generate(5, (i) => i - 2); // [-2, -1, 0, 1, 2]
                  offsets.sort((a, b) => (a - currentPage).abs().compareTo((b - currentPage).abs()));

                  return Stack(
                    children: offsets.map((offset) {
                      final int index = _getAvatarIndex(currentPage.round() + offset);

                      final double dx = offset * avatarSpacing;
                      final double scale = 1 - (0.2 * offset.abs()).clamp(0.0, 0.2);
                      final double opacity = 1 - (0.5 * offset.abs()).clamp(0.0, 0.5);

                      return Positioned(
                        top: 40,
                        left: screenWidth / 2 - 40 + dx,
                        child: Opacity(
                          opacity: opacity,
                          child: Transform.scale(
                            scale: scale,
                            child: _buildAvatar(index, offset == 0),
                          ),
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
              Positioned.fill(
                child: PageView.builder(
                  controller: _pageController,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) => const SizedBox.shrink(),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildAvatar(int index, bool isCenter) {
    return GestureDetector(
      onTap: () {
        final page = _pageController.page?.round() ?? initialPage;
        final targetPage = page - (page % avatarImages.length) + index;
        _pageController.animateToPage(
          targetPage,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
        HapticFeedback.selectionClick();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.all(isCenter ? 3 : 1),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: isCenter ? Border.all(color: Colors.amber, width: 3) : null,
          boxShadow: isCenter
              ? [
            BoxShadow(
              color: Colors.amber.withOpacity(0.6),
              blurRadius: 10,
              spreadRadius: 2,
            )
          ]
              : [],
        ),
        child: CircleAvatar(
          radius: isCenter ? 35 : 30,
          backgroundImage: AssetImage(avatarImages[index]),
          backgroundColor: Colors.grey[200],
        ),
      ),
    );
  }
}
