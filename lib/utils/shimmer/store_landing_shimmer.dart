import 'package:daiv/utils/shimmer/custom_shimmer_widget.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class StoreLandingShimmer extends StatelessWidget {
  final int itemCount;
  const StoreLandingShimmer({super.key, this.itemCount=9});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SizedBox(
      height: 230,
      child: ListView.builder(
        itemCount: 10,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ShimmerBodyWidget(
            shimmerWidget:
            Container(
              width: 175,
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ShimmerBodyWidget(shimmerWidget:
                     Container(
                      height: 150,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      // Shimmer.fromColors(
                      //   baseColor: Colors.grey.shade300,
                      //   highlightColor: Colors.grey.shade100,
                      //   child: Container(
                      //     height: 32,
                      //     width: 32,
                      //     decoration: const BoxDecoration(
                      //       color: Colors.grey,
                      //       shape: BoxShape.circle,
                      //     ),
                      //   ),
                      // ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ShimmerBodyWidget(shimmerWidget:
                             Container(
                              height: 12,
                              width: size.width / 5,
                              color: Colors.grey.shade300,
                            ),
                          ),
                          const SizedBox(height: 6),
                          ShimmerBodyWidget(shimmerWidget:
                          Container(
                              height: 10,
                              width: size.width / 4,
                              color: Colors.grey.shade300,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
