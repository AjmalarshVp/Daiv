import 'package:flutter/material.dart';

import '../../../../utils/common_widgets/custom_button.dart';

class LeaveChannelBottomSheet extends StatelessWidget {
  const LeaveChannelBottomSheet({Key? key}) : super(key: key);

  void _showLeaveBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Allows custom height for bottom sheet
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return FractionallySizedBox(
          heightFactor: 0.35, // 30% of the screen height
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Gray Rectangle at the top center with rounded corners
                Container(
                  width: 60, // Width of the rectangle
                  height: 5,  // Height of the rectangle
                  decoration: BoxDecoration(
                    color: Colors.grey, // Gray color
                    borderRadius: BorderRadius.circular(5), // Add radius here
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  "Are you sure you want to leave this community channel?",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.7), // Shadow color
                          spreadRadius: 3, // Spread of the shadow
                          blurRadius: 12, // How blurry the shadow is
                          offset: const Offset(5, 0), // Position of the shadow (right side only)
                        ),
                      ],
                    ),
                    child: CommonElevatedButton(
                      label: "Leave",
                      bgColor: Colors.transparent, // No need for a background color here
                      onPressed: () {
                        Navigator.pop(context); // Close the bottom sheet
                        // Add your logic here for leaving the channel
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.7), // Shadow color
                          spreadRadius: 8, // Spread of the shadow
                          blurRadius: 15, // How blurry the shadow is
                          offset: const Offset(0, 6), // Position of the shadow (x, y)
                        ),
                      ],
                    ),
                    child: CommonElevatedButton(
                      label: "Cancel",
                      bgColor: Colors.white,
                      // textColor: Colors.black,
                      onPressed: () {
                        Navigator.pop(context); // Close the bottom sheet
                      },
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end, // Align button at the bottom
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              child: CommonElevatedButton(
                label: "Leave Channel",
                bgColor: Colors.white,
                onPressed: () {
                  _showLeaveBottomSheet(context);
                },
              ),
            ),
          ),
          const SizedBox(height: 16), // Spacing from bottom
        ],
      ),
    );
  }
}


