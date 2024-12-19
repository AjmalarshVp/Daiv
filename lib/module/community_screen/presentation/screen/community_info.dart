import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:flutter/material.dart';

class CommunityInfoScreen extends StatelessWidget {
  const CommunityInfoScreen({super.key});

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
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Gray Rectangle at the top center with rounded corners
                Container(
                  width: 60, // Width of the rectangle
                  height: 5, // Height of the rectangle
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
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.7), // Shadow color
                          spreadRadius: 3, // Spread of the shadow
                          blurRadius: 12, // How blurry the shadow is
                          offset: const Offset(
                              5, 0), // Position of the shadow (right side only)
                        ),
                      ],
                    ),
                    child: CommonElevatedButton(
                      label: "Leave",
                      bgColor: Colors.transparent,
                      // No need for a background color here
                      onPressed: () {
                        Navigator.pop(context); // Close the bottom sheet
                        // Add your logic here for leaving the channel
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 10),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.7), // Shadow color
                          spreadRadius: 8, // Spread of the shadow
                          blurRadius: 15, // How blurry the shadow is
                          offset: const Offset(
                              0, 6), // Position of the shadow (x, y)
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
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: "Community Info"),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Section
            const Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: NetworkImage(
                      'https://media.istockphoto.com/id/516984446/photo/varanasi-burning-grounds-at-night.jpg?s=1024x1024&w=is&k=20&c=ZM0r_bfED-_NSK8aWXFpD5S4na2CPrzFghdTwN1hW58=',
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Isha Foundation',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '12,325 Members',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Description Section
            const Text(
              'Description',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Isha Foundation is a nonprofit organization founded by Sadhguru Jaggi Vasudev. It focuses on spiritual growth, environmental initiatives, and community service...',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 16),

            // History Section
            const Text(
              'History of the temple',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Isha Foundation, founded in 1992 by Sadhguru Jaggi Vasudev in Coimbatore, India, began as an organization promoting yoga, meditation, and inner well-being...',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 16),

            // Media Section
            const Text(
              'Media',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: 9,
              // Number of images
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image: const DecorationImage(
                      image: NetworkImage(
                        'https://t3.ftcdn.net/jpg/06/18/51/68/360_F_618516899_5MTPaCA96bARDcFysmB2XZYfzuOiJrtx.jpg', // Replace with actual URL
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),

            // Mute Notification Toggle
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Mute Notification',
                  style: TextStyle(fontSize: 16),
                ),
                Switch(
                  activeTrackColor: const Color(0xff8C5E26),
                  activeColor: Colors.white,
                  value: true,
                  onChanged: (value) {
                    // Handle toggle
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Leave Button
            Center(
                child: CommonElevatedButton(
              label: "Leave Channel",
              onPressed: () {
                _showLeaveBottomSheet(context);
              },
            )),
          ],
        ),
      ),
    );
  }
}
