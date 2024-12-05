import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:flutter/material.dart';

class CommunityInfoScreen extends StatelessWidget {
  const CommunityInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar:CustomAppBar(title: "Community Info"),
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
            Center(child: CommonElevatedButton(label: "Leave Channel")),
          ],
        ),
      ),
    );
  }
}
