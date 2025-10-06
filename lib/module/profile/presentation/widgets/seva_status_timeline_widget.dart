import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

import '../screens/arguments/pujari_order_details_args.dart';

class SevaStatusTimelineWidget extends StatelessWidget {
  final SevaStatus sevaStatus;

  const SevaStatusTimelineWidget({
    super.key,
    required this.sevaStatus,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildTimelineItem(
          sevaStatus.sevaBooked.title,
          sevaStatus.sevaBooked.date,
          sevaStatus.sevaBooked.isCompleted,
          isFirst: true,
        ),
        _buildTimelineItem(
          sevaStatus.preparationDone.title,
          sevaStatus.preparationDone.date,
          sevaStatus.preparationDone.isCompleted,
        ),
        _buildTimelineItem(
          sevaStatus.performed.title,
          sevaStatus.performed.date,
          sevaStatus.performed.isCompleted,
          // hasVideo: sevaStatus.performed.hasVideo,
          isLast: true,
        ),
      ],
    );
  }

  // Build individual timeline item
  Widget _buildTimelineItem(
    String title,
    String? date,
    bool isCompleted, {
    bool hasVideo = false,
    bool isFirst = false,
    bool isLast = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Timeline indicator column
        Column(
          children: [
            // Top line (invisible for first item)
            if (!isFirst)
              Container(
                width: 2,
                height: 20,
                color: isCompleted ? Colors.green : Colors.grey.shade300,
              ),
            // Circle indicator
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isCompleted ? Colors.green : Colors.grey.shade300,
                border: Border.all(
                  color: isCompleted ? Colors.green : Colors.grey.shade300,
                  width: 2,
                ),
              ),
              child: isCompleted
                  ? const Icon(Icons.check, size: 16, color: Colors.white)
                  : null,
            ),
            // Bottom line (invisible for last item)
            if (!isLast)
              Container(
                width: 2,
                height: 30,
                color: isCompleted ? Colors.green : Colors.grey.shade300,
              ),
          ],
        ),
        12.wGap,
        // Content column
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(bottom: isLast ? 0 : 10.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    fontFamily: "Manrope",
                    color: isCompleted ? Colors.black : Colors.grey,
                  ),
                ),
                if (date != null) ...[
                  4.hGap,
                  Text(
                    date,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      fontFamily: "Manrope",
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
                if (hasVideo && isCompleted) ...[
                  4.hGap,
                  GestureDetector(
                    onTap: () {
                      // Handle watch video action
                    },
                    child: const Text(
                      'Watch Video',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        fontFamily: "Manrope",
                        color: Color(0xFFFF6B35),
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
