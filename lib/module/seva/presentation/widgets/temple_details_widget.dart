import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../utils/constants/routes_name.dart';
import '../../data/temple_details.dart';

class TempleDetailsWidget extends StatelessWidget {
  final TempleDetails templeDetails;
  final VoidCallback onJoinPressed;

  const TempleDetailsWidget({
    super.key,
    required this.templeDetails,
    required this.onJoinPressed,
  });

  List<Widget> _buildRatingStars(double rating) {
    List<Widget> stars = [];
    int fullStars = rating.toInt();
    double partialStar = rating - fullStars;

    for (int i = 0; i < fullStars; i++) {
      stars.add(Icon(Icons.star, color: Colors.amber, size: 20));
    }

    if (partialStar > 0) {
      stars.add(Icon(Icons.star_half, color: Colors.amber, size: 20));
    }

    for (int i = fullStars + (partialStar > 0 ? 1 : 0); i < 5; i++) {
      stars.add(Icon(Icons.star_border, color: Colors.amber, size: 20));
    }

    return stars;
  }

  String formatReviewCount(int count) {
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}k Reviews';
    } else {
      return '$count Reviews';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  templeDetails.templeName,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(width: 10),
              // ElevatedButton(
              //   onPressed: onJoinPressed,
              //   child: Text('Join'),
              // ),
              // CommonElevatedButton(label: 'Join',
              // color: Colors.black,
              //   bgColor: Color(0xFFFFFFFF),
              //   width: 81,
              //   height: 32,
              //  shadow:true
              //
              // )
              CustomButton(
                  label: 'Join',
                  textColor: Colors.black,
                  bgColor: Colors.white,
                  onPressed: () {})
            ],
          ),
          SizedBox(height: 8),
          Text(
            templeDetails.title,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 3),
          Text(
            templeDetails.description,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 2),
          GestureDetector(
            onTap: () {
              context.push(Routes.sevaSeeMoreScreen);
            },
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                'Show More',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF8C5E26),
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ),
          SizedBox(height: 8),
          Row(
            children: [
              ..._buildRatingStars(templeDetails.rating),
              SizedBox(width: 8),
              Text(
                '${templeDetails.rating}',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                formatReviewCount(templeDetails.reviewCount),
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black54,
                ),
              ),
              GestureDetector(
                onTap: () {},
                child: CustomSvgIcons(
                  icon: SvgIcons.shareIcon,
                  height: 15,
                  width: 15,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CustomButton extends StatelessWidget {
  final String label;
  final Color textColor;
  final Color bgColor;
  final double width;
  final double height;
  final bool shadow;
  final VoidCallback onPressed;

  const CustomButton({
    Key? key,
    required this.label,
    required this.textColor,
    required this.bgColor,
    this.width = 100,
    this.height = 40,
    this.shadow = true,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: width,
        height: height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: shadow
              ? [
                  BoxShadow(
                      color: Colors.grey.withOpacity(0.4),
                      blurRadius: 16,
                      offset: Offset(0, 6),
                      spreadRadius: -2),
                ]
              : [],
        ),
        child: Text(
          label,
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}
