import 'package:flutter/material.dart';

import '../../../../utils/constants/assets_path.dart';

// Assuming AssetsPath.sacred is the correct path for your image
class MusicList extends StatelessWidget {
  // Sample data for the music list
  final List<Map<String, String>> musicList = List.generate(
    10,
        (index) => {
      'musicName': 'Shiva Parvathi Bhajan', // Simplified music name without index
      'artistName': 'Ashvika Singh',
          'image':'assets/png/music.png'// Simplified artist name
      // No need for imageUrl here, we will use Image.asset directly
    },
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Set the background color to white
      body: ListView.builder(
        itemCount: musicList.length,
        itemBuilder: (context, index) {
          final music = musicList[index];
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 0.1, horizontal: 16.0), // Reduced spacing
            child: ListTile(
              contentPadding: EdgeInsets.all(8),
              leading: Container(
                width: 50, // Square shape width
                height: 50, // Square shape height
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8), // Curved edges
                ),
                // Replace image with Image.asset using AssetsPath.sacred
                child: Image.asset(
                  AssetsPath.music, // Your image path here
                  width: 50, // Adjust the width of the image
                  height: 50, // Adjust the height of the image
                  fit: BoxFit.cover, // Ensure image covers the container
                ),
              ),
              title: Text(
                music['musicName']!,
                style: TextStyle(
                  fontWeight: FontWeight.bold, // Bold music name
                  fontSize: 16,
                ),
              ),
              subtitle: Text(
                music['artistName']!,
                style: TextStyle(
                  fontSize: 14,
                ),
              ),
              trailing: IconButton(
                icon: Icon(Icons.more_vert),
                onPressed: () {
                  _showOptions(context);
                },
              ),
            ),
          );
        },
      ),
    );
  }

  void _showOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.queue_music),
              title: Text('Add to Queue'),
              onTap: () {
                Navigator.pop(context); // Close bottom sheet
                // Add music to the queue logic here
              },
            ),
            ListTile(
              leading: Icon(Icons.favorite_border),
              title: Text('Add to Favourites'),
              onTap: () {
                Navigator.pop(context); // Close bottom sheet
                // Add to favorites logic here
              },
            ),
            ListTile(
              leading: Icon(Icons.share),
              title: Text('Share'),
              onTap: () {
                Navigator.pop(context); // Close bottom sheet
                // Share functionality here
              },
            ),
          ],
        ),
      ),
    );
  }
}
