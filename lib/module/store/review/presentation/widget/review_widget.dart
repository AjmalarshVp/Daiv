import 'package:daiv/utils/constants/assets_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../utils/common_widgets/custom_svg_icons.dart';

class ReviewWidget extends StatefulWidget {
  final int rating;
  final String reviewerName;
  final String reviewDate;
  final String reviewText;
  final String? profilePic;

  const ReviewWidget({
    super.key,
    required this.reviewerName,
    required this.reviewDate,
    required this.reviewText,
    required this.rating,
    required this.profilePic,
  });

  @override
  ReviewWidgetState createState() => ReviewWidgetState();
}

class ReviewWidgetState extends State<ReviewWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.profilePic == null)
            Image.asset(width: 40, height: 40, AssetsPath.user)
          else
            CircleAvatar(
              radius: 24,
              child: ClipOval(
                child: Image.network(
                  width: 40,
                  height: 40,
                  widget.profilePic!,
                  errorBuilder: (context, _, __) {
                    return Image.asset(width: 40, height: 40, AssetsPath.user);
                  },
                  loadingBuilder: (context, child, __) {
                    return SizedBox(
                      child: child,
                    );
                  },
                ),
              ),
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
