import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class SingleTempleShimmer extends StatelessWidget {
  const SingleTempleShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Temple Image Carousel Shimmer
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                width: double.infinity,
                height: 208,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            // Dot indicators shimmer
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                  9,
                  (index) => Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4.0),
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Colors.grey,
                          shape: BoxShape.circle,
                        ),
                      )),
            ),

            const SizedBox(height: 10),

            // Temple details shimmer
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Temple name shimmer
                  Container(
                    width: 230,
                    height: 22,
                    color: Colors.grey[300],
                  ),
                  const SizedBox(height: 10),

                  // Join community button row shimmer
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 160,
                        height: 26,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      Container(
                        width: 26,
                        height: 26,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Location row shimmer
                  Row(
                    children: [
                      Container(
                        width: 15,
                        height: 15,
                        color: Colors.grey[300],
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: double.infinity,
                              height: 16,
                              color: Colors.grey[300],
                            ),
                            const SizedBox(height: 4),
                            Container(
                              width: 150,
                              height: 14,
                              color: Colors.grey[300],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Temple history shimmer
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        height: 14,
                        color: Colors.grey[300],
                      ),
                      const SizedBox(height: 4),
                      // Container(
                      //   width: double.infinity,
                      //   height: 14,
                      //   color: Colors.grey[300],
                      // ),
                      // const SizedBox(height: 4),
                      // Container(
                      //   width: 100,
                      //   height: 14,
                      //   color: Colors.grey[300],
                      // ),
                    ],
                  ),

                  const SizedBox(height: 8),
                ],
              ),
            ),

            // Tab bar shimmer
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 8),

            // Seva/Donation items shimmer
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: List.generate(
                    3,
                    (index) => Padding(
                          padding: const EdgeInsets.all(6.0),
                          child: Container(
                            height: 120,
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        )),
              ),
            ),

            // Bottom navigation bar shimmer
            Container(
              height: 80,
              padding: const EdgeInsets.all(16.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
