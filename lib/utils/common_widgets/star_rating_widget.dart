import 'package:flutter/material.dart';

import 'custom_svg_icons.dart';

class StarRating extends StatelessWidget {
  final int rating;
  final int maxRating;
  final void Function(int)? onRatingChanged;
  final double size;

  const StarRating({
    super.key,
    this.rating = 0,
    this.maxRating = 5,
    this.onRatingChanged,
    this.size = 35,
  });

  Widget _buildStar(BuildContext context, int index) {
    Widget widget;

    widget = CustomSvgIcons(
      icon: index < rating ? SvgIcons.starIcon : SvgIcons.starIcon,
      height: size,
      color: index < rating ? Theme.of(context).primaryColor : null,
    );

    return widget;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        maxRating,
        (index) => _buildStar(context, index),
      ),
    );
  }
}
