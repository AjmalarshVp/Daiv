import 'package:shimmer/shimmer.dart';

import '../../common_import.dart';

class MyOrderCardShimmer extends StatelessWidget {
  const MyOrderCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(13),
        child: Row(
          children: [
            // Left side
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _shimmerBox(width: 100, height: 14),
                  const SizedBox(height: 8),
                  _shimmerBox(width: 240, height: 10),
                  const SizedBox(height: 8),
                  _shimmerBox(width: 280, height: 10),
                  const SizedBox(height: 8),
                  _shimmerBox(width: 260, height: 10),
                ],
              ),
            ),
            const SizedBox(width: 16),
            // Right side
            // Column(
            //   crossAxisAlignment: CrossAxisAlignment.end,
            //   children: [
            //     _shimmerBox(width: 80, height: 20),
            //     const SizedBox(height: 20),
            //     _shimmerBox(width: 35, height: 35, isCircle: true),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }



  Widget _shimmerBox({double width = 80, double height = 20, bool isCircle = false}) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: isCircle ? null : BorderRadius.circular(6),
          shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
        ),
      ),
    );
  }
}
