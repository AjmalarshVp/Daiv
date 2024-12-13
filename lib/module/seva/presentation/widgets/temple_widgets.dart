import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:flutter/material.dart';

import '../../data/explore_temple.dart';


class TempleImage extends StatefulWidget {
  final List<ExploreTemple> temples;

  const TempleImage({
    super.key,
    required this.temples,
  });

  @override
  State<TempleImage> createState() => _TempleImageState();
}

class _TempleImageState extends State<TempleImage> {
  int _currentIndex = 0;

  void _onCircleTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Container(
            width: double.infinity,
            height: 258,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(widget.temples[_currentIndex].image),
                fit: BoxFit.cover,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            widget.temples.length,
                (index) => GestureDetector(
              onTap: () => _onCircleTapped(index),
              child: Container(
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
        ),
      ],
    );
  }
}
