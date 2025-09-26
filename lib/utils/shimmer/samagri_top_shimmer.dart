import 'package:daiv/utils/shimmer/custom_shimmer_widget.dart';
import 'package:flutter/material.dart';

class SamagriTopShimmer extends StatelessWidget {
  final int itemCount;
  const SamagriTopShimmer({super.key, this.itemCount = 9});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: itemCount,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Container(
              width: 100,
              height: 90,
              decoration: BoxDecoration(
                color: Colors.grey.shade200, // static background
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ShimmerBodyWidget(
                    shimmerWidget: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade400,
                        shape: BoxShape.rectangle,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  ShimmerBodyWidget(
                    shimmerWidget: Container(
                      width: 30,
                      height: 10,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade400,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
