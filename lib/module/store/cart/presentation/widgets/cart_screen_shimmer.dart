import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class CartShimmer extends StatelessWidget {
  const CartShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Cart items shimmer (3 items)
          ListView.builder(
            itemCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Shimmer.fromColors(
                  baseColor: Colors.grey.shade300,
                  highlightColor: Colors.grey.shade100,
                  child: Container(
                    padding: const EdgeInsets.all(15),
                    child: Row(
                      children: [
                        // Product image placeholder
                        Container(
                          width: 90.w,
                          height: 90.w,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Product name
                              Container(
                                height: 16.h,
                                width: 150.w,
                                color: Colors.grey[300],
                              ),
                              SizedBox(height: 8.h),
                              // Price row
                              Row(
                                children: [
                                  Container(
                                    height: 14.h,
                                    width: 60.w,
                                    color: Colors.grey[300],
                                  ),
                                  SizedBox(width: 8.w),
                                  Container(
                                    height: 12.h,
                                    width: 40.w,
                                    color: Colors.grey[300],
                                  ),
                                  SizedBox(width: 8.w),
                                  Container(
                                    height: 12.h,
                                    width: 50.w,
                                    color: Colors.grey[300],
                                  ),
                                ],
                              ),
                              SizedBox(height: 8.h),
                              // Delivery text
                              Container(
                                height: 12.h,
                                width: 140.w,
                                color: Colors.grey[300],
                              ),
                              SizedBox(height: 12.h),
                              // Quantity selector
                              Row(
                                children: [
                                  Container(
                                    width: 29.w,
                                    height: 29.w,
                                    decoration: BoxDecoration(
                                      color: Colors.grey[300],
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  SizedBox(width: 8.w),
                                  Container(
                                    width: 29.w,
                                    height: 29.w,
                                    color: Colors.grey[300],
                                  ),
                                  SizedBox(width: 8.w),
                                  Container(
                                    width: 29.w,
                                    height: 29.w,
                                    decoration: BoxDecoration(
                                      color: Colors.grey[300],
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          20.hGap,

          // Shipping Address Section Shimmer
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            child: Shimmer.fromColors(
              baseColor: Colors.grey.shade300,
              highlightColor: Colors.grey.shade100,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Section title
                  Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Container(
                      height: 18.h,
                      width: 150.w,
                      color: Colors.grey[300],
                      margin: const EdgeInsets.only(left: 4, bottom: 8),
                    ),
                  ),
                  // Address card
                  Padding(
                    padding: const EdgeInsets.only(
                        left: 24.0, right: 24.0, bottom: 24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Address type + select button row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              height: 16.h,
                              width: 80.w,
                              color: Colors.grey[300],
                            ),
                            Container(
                              height: 24.h,
                              width: 70.w,
                              decoration: BoxDecoration(
                                color: Colors.grey[300],
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 8.h),
                        // Address line 1
                        Container(
                          height: 14.h,
                          width: 200.w,
                          color: Colors.grey[300],
                        ),
                        SizedBox(height: 4.h),
                        // Address line 2
                        Container(
                          height: 14.h,
                          width: 180.w,
                          color: Colors.grey[300],
                        ),
                        SizedBox(height: 4.h),
                        // City, State, Pincode
                        Container(
                          height: 14.h,
                          width: 150.w,
                          color: Colors.grey[300],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          40.hGap,

          // Mudra Coin Redemption Shimmer
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Shimmer.fromColors(
              baseColor: Colors.grey.shade300,
              highlightColor: Colors.grey.shade100,
              child: Container(
                height: 60.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFAE6F29),
                      Color(0xFFF2CF66),
                      Color(0xFFFFEAAE),
                      Color(0xFFCD9738),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Container(
                  margin: const EdgeInsets.all(1.5),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          // Mudra icon
                          Container(
                            width: 20.w,
                            height: 20.h,
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          // Text
                          Container(
                            height: 16.h,
                            width: 150.w,
                            color: Colors.grey[300],
                          ),
                        ],
                      ),
                      // Checkbox
                      Container(
                        width: 24.w,
                        height: 24.h,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          30.hGap,

          // Bill Summary Shimmer
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Shimmer.fromColors(
              baseColor: Colors.grey.shade300,
              highlightColor: Colors.grey.shade100,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Bill Summary title
                  Container(
                    height: 20.h,
                    width: 120.w,
                    color: Colors.grey[300],
                    margin: const EdgeInsets.only(bottom: 12),
                  ),

                  // Bill items
                  _buildBillItem(),
                  SizedBox(height: 10.h),
                  _buildBillItem(width: 0.8),
                  SizedBox(height: 10.h),
                  _buildBillItem(width: 0.9),
                  SizedBox(height: 10.h),
                  _buildBillItem(width: 0.7),
                  SizedBox(height: 16.h),

                  // Total amount
                  Container(
                    height: 1.h,
                    width: double.infinity,
                    color: Colors.grey[300],
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        height: 18.h,
                        width: 100.w,
                        color: Colors.grey[300],
                      ),
                      Container(
                        height: 20.h,
                        width: 80.w,
                        color: Colors.grey[300],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          130.hGap,
        ],
      ),
    );
  }

  Widget _buildBillItem({double width = 1.0}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          height: 14.h,
          width: 120.w * width,
          color: Colors.grey[300],
        ),
        Container(
          height: 14.h,
          width: 60.w,
          color: Colors.grey[300],
        ),
      ],
    );
  }
}
