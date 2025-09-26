import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class PujariLandingShimmer extends StatelessWidget {
  const PujariLandingShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        itemCount: 3, // Show 3 shimmer categories
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(left: 5.w),
            child: Column(
              children: [
                5.hGap,
                // Category header shimmer
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Category title shimmer
                    Container(
                      height: 25.h,
                      width: 160.w,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    // See more shimmer
                    Container(
                      height: 16.h,
                      width: 60.w,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ],
                ),
                10.hGap,
                // Horizontal list shimmer
                SizedBox(
                  height: 230.h,
                  width: double.infinity,
                  child: ListView.separated(
                    itemCount: 4,
                    // Show 4 shimmer cards
                    scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    itemBuilder: (context, indexJ) {
                      return Shimmer.fromColors(
                        baseColor: Colors.grey.shade300,
                        highlightColor: Colors.grey.shade100,
                        child: Container(
                          width: 160.w,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Image placeholder
                              Container(
                                height: 140.h,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Colors.grey[300],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              SizedBox(height: 10.h),
                              // Title placeholder
                              Container(
                                height: 16.h,
                                width: 100.w,
                                color: Colors.grey[300],
                              ),
                              SizedBox(height: 6.h),
                              // Subtitle placeholder
                              Container(
                                height: 14.h,
                                width: 80.w,
                                color: Colors.grey[300],
                              ),
                              SizedBox(height: 10.h),
                              // Button placeholder
                              Container(
                                height: 30.h,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Colors.grey[300],
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (BuildContext context, int index) {
                      return 10.wGap;
                    },
                  ),
                ),
                20.hGap,
              ],
            ),
          );
        },
      ),
    );
  }
}
