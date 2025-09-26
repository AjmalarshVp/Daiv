import 'package:daiv/utils/shimmer/custom_shimmer_widget.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class BannerShimmer extends StatelessWidget {
  final double? width;
  final double? height;

  const BannerShimmer({
    super.key,
    this.width,
    this.height,
  });
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return ShimmerBodyWidget(shimmerWidget:
     Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5),
        child: Container(
          width: width ?? screenWidth,
          height: height ?? screenHeight * 0.2,
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }
}
