import 'dart:async';

import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:flutter/material.dart';

class TempleImage extends StatefulWidget {
  final List<String> templeImages;

  const TempleImage({
    super.key,
    required this.templeImages,
  });

  @override
  State<TempleImage> createState() => _TempleImageState();
}

class _TempleImageState extends State<TempleImage> {
  int _currentIndex = 0;
  final PageController _pageController = PageController(initialPage: 0);
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(seconds: 5), (timer) {
      if (widget.templeImages.isEmpty) return;

      setState(() {
        _currentIndex = (_currentIndex + 1) % widget.templeImages.length;
      });

      _pageController.animateToPage(
        _currentIndex,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  // Function to get visible dot indices based on current position
  List<int> _getVisibleDotIndices() {
    final totalImages = widget.templeImages.length;
    if (totalImages <= 5) {
      // If 5 or fewer images, show all dots
      return List.generate(totalImages, (index) => index);
    }

    // For more than 5 images, show dynamic dots like Instagram
    if (_currentIndex <= 2) {
      // At beginning: show first 5 dots (0,1,2,3,4)
      return [0, 1, 2, 3, 4];
    } else if (_currentIndex >= totalImages - 3) {
      // At end: show last 5 dots
      return [
        totalImages - 5,
        totalImages - 4,
        totalImages - 3,
        totalImages - 2,
        totalImages - 1
      ];
    } else {
      // In middle: show 7 dots (current-3 to current+3)
      return [
        _currentIndex - 3,
        _currentIndex - 2,
        _currentIndex - 1,
        _currentIndex,
        _currentIndex + 1,
        _currentIndex + 2,
        _currentIndex + 3
      ];
    }
  }

  // Function to get dot width based on distance from current index
  double _getDotWidth(int dotIndex) {
    final distance = (dotIndex - _currentIndex).abs();

    if (distance == 0) {
      return 8.0; // Active dot
    } else if (distance == 1) {
      return 8.0; // Immediate neighbors
    } else if (distance == 2) {
      return 6.0; // Next dots
    } else {
      return 4.0; // Distant dots
    }
  }

  // Function to get dot height based on distance from current index
  double _getDotHeight(int dotIndex) {
    final distance = (dotIndex - _currentIndex).abs();

    if (distance == 0) {
      return 7.0; // Active dot
    } else if (distance == 1) {
      return 7.0; // Immediate neighbors
    } else if (distance == 2) {
      return 5.0; // Next dots
    } else {
      return 3.0; // Distant dots
    }
  }

  @override
  Widget build(BuildContext context) {
    final visibleDotIndices = _getVisibleDotIndices();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: SizedBox(
            width: double.infinity,
            height: 208,
            child: PageView.builder(
              controller: _pageController,
              itemCount: widget.templeImages.length,
              onPageChanged: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              itemBuilder: (context, index) {
                return Container(
                  width: double.infinity,
                  height: 208,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(widget.templeImages[index]),
                      fit: BoxFit.cover,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                );
              },
            ),
          ),
        ),

        const SizedBox(height: 7), // Fixed this line

        // Dynamic dots like Instagram
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: visibleDotIndices.map((dotIndex) {
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 4.0),
              child: CustomSvgIcons(
                // Fixed typo: was CustomSystems
                icon: dotIndex == _currentIndex
                    ? SvgIcons.selectedImage // Fixed typo: was Systems
                    : SvgIcons.unselectedImage, // Fixed typo: was Systems
                width: _getDotWidth(dotIndex), // Fixed typo: was _getBotWidth
                height:
                    _getDotHeight(dotIndex), // Fixed typo: was _getBotWeight
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
