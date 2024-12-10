import 'package:flutter/material.dart';

class SongItemWidget extends StatelessWidget {
  final String imageUrl;
  final String songName;
  final String artistName;

  const SongItemWidget({
    Key? key,
    required this.imageUrl,
    required this.songName,
    required this.artistName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: Colors.grey[200], // Background color for the container
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween, // Space between image and text
        children: [
          // Image
          Image.asset(
            imageUrl,
            width: 50,
            height: 50,
            fit: BoxFit.cover,
          ),

          // Song and Artist Name
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    songName,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis, // To handle long song names
                  ),
                  const SizedBox(height: 4),
                  Text(
                    artistName,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                    overflow: TextOverflow.ellipsis, // To handle long artist names
                  ),
                ],
              ),
            ),
          ),

          // Three dot icon
          IconButton(
            onPressed: () {

            },
            icon: const Icon(Icons.more_vert),
          ),
        ],
      ),
    );
  }
}
