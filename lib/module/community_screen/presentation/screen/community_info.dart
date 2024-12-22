import 'package:daiv/module/community_screen/data/community_temple_model.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:flutter/material.dart';

class CommunityInfoScreen extends StatefulWidget {
  const CommunityInfoScreen({super.key, required this.community});
  final Content community;

  @override
  State<CommunityInfoScreen> createState() => _CommunityInfoScreenState();
}

class _CommunityInfoScreenState extends State<CommunityInfoScreen> {
  List<String> templeImages = [];

  @override
  void initState() {
    super.initState();
    _getTempleImages();
  }

  void _getTempleImages() {
    for (var i in widget.community.deityPhoto) {
      templeImages.add(i.filePath ?? '');
    }
    for (var i in widget.community.interiorPhoto) {
      templeImages.add(i.filePath ?? '');
    }
    for (var i in widget.community.exteriorPhoto) {
      templeImages.add(i.filePath ?? '');
    }
    for (var i in widget.community.eventsPhoto) {
      templeImages.add(i.filePath ?? '');
    }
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
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: NetworkImage(
                      widget.community.templeThumbnail?.filePath ?? '',
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.community.templeName ?? '',
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${widget.community.followerCount} Members',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Description Section
            Visibility(
              visible: widget.community.mythology?.isNotEmpty ?? false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Description',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.community.mythology ?? '',
                    style: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
            // History Section
            Visibility(
              visible: widget.community.templeHistory?.isNotEmpty ?? false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'History of the temple',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${widget.community.templeHistory}',
                    style: TextStyle(fontSize: 16, height: 1.5),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),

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
              itemCount: templeImages.length,
              // Number of images
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image: DecorationImage(
                      image: NetworkImage(
                        templeImages[index],
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            // Mute Notification Toggle
            Visibility(
              visible: widget.community.join ?? false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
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
            Visibility(
              child: CommonElevatedButton(
                label: 'Join',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
