import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/constants/assets_path.dart';

class ReviewWidget extends StatefulWidget {
  final int rating;
  final String reviewerName;
  final String reviewDate;
  final String reviewText;
  final String revieweimage;

  const ReviewWidget({
    Key? key,
    required this.reviewerName,
    required this.reviewDate,
    required this.reviewText,
    required this.rating,
    required this.revieweimage,
  }) : super(key: key);

  @override
  _ReviewWidgetState createState() => _ReviewWidgetState();
}

class _ReviewWidgetState extends State<ReviewWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CircleAvatar(
            radius: 24.0,
            backgroundImage: AssetImage(AssetsPath.kit),
          ),
          const SizedBox(width: 16.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.reviewerName,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16.0,
                      ),
                    ),
                    Text(
                      widget.reviewDate,
                      style: const TextStyle(
                        fontSize: 12.0,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                // Star Rating
                Row(
                  children: List.generate(5, (index) {
                    return SvgPicture.asset(
                      index < widget.rating
                          ? SvgIcons.starIcon
                          : SvgIcons.vector,
                      height: 12,
                      width: 13,
                    );
                  }),
                ),
                const SizedBox(height: 8.0),
                // Review Text
                Text(
                  widget.reviewText,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
