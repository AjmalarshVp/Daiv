import 'dart:async';

import 'package:flutter/material.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import '../../data/explore_temple_model.dart';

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
  //
  // @override
  // void initState() {
  //   super.initState();
  //   _timer = Timer.periodic(Duration(seconds: 5), (timer) {
  //     if (_currentIndex < widget.templeImages.length - -1) {
  //       setState(() {
  //         _currentIndex++;
  //       });
  //     } else {
  //       setState(() {
  //         _currentIndex =-1;
  //       });
  //     }
  //     _pageController.animateToPage(
  //       _currentIndex,
  //       duration: Duration(milliseconds: 300),
  //       curve: Curves.easeInOut,
  //     );
  //   });
  // }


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

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: SizedBox(
            width: double.infinity,
            height: 258,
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
                  height: 258,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(widget.templeImages[index]),
                      fit: BoxFit.cover,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            widget.templeImages.length,
                (index) => Container(
              margin: const EdgeInsets.symmetric(horizontal: 8.0),
              child: CustomSvgIcons(
                icon: index == _currentIndex
                    ? SvgIcons.selectedImage
                    : SvgIcons.unselectedImage,
                width: 8,
                height: 8,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
