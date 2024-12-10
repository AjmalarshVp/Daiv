import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:flutter/material.dart';

import 'music_bottom_sheet.dart';

class MusicList extends StatelessWidget {
  final String categoryName;
  final List<Map<String, String>> musicData;

  const MusicList({
    Key? key,
    required this.categoryName,
    required this.musicData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: musicData.length,
      itemBuilder: (context, index) {
        final music = musicData[index];
        return Container(
          width: 343,
          height: 67,
          padding: const EdgeInsets.all(8.0),
          margin: const EdgeInsets.symmetric(vertical: 6.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            // color: Colors.grey[200], // You can change the color as per your design
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  music['image']!,
                  // Assuming the image URL is provided in the 'image' field of the JSON data
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 10), // Space between image and text

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      music['title']!,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Artist: ${music['artist']}',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {
                  print(".....ee....");
                  showOptions(context);
                  print(".........");
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CustomSvgIcons(icon: SvgIcons.horizontalThreeDots),
                ),
                // PopupMenuButton<String>(
                //   onSelected: (String value) {
                //     showOptions(context);
                //   },
                //   itemBuilder: (BuildContext context) {
                //     return [];
                //   },
                // ),
              ),
            ],
          ),
        );
      },
    );
  }
}
