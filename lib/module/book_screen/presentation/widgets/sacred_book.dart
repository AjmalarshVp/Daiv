import 'package:flutter/material.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../screen/sacred_screen.dart';

class sacredbook extends StatefulWidget {
  @override
  _sacredbookState createState() => _sacredbookState();
}

class _sacredbookState extends State<sacredbook> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  // Image widget
                  Image.asset(
                    AssetsPath.Group3,
                    height: 30,
                    width: 30, // Adjust width as needed
                    fit: BoxFit.cover, // Ensures the image fits well
                  ),
                  const SizedBox(width: 5), // Space between text and image

                  const Text(
                    'Sacred Books',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => sacredscreen()),
                  );
                },
                child: const Text(
                  'Show All',
                  style: TextStyle(
                    decoration: TextDecoration.underline,
                    color: Colors.brown,
                  ),
                ),
              )
            ],
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 16.0),
                  child: Container(
                    padding: const EdgeInsets.all(8.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 3,
                          offset: Offset(0, 2),
                        ),
                      ],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8.0),
                          child: Image.asset(
                            AssetsPath.sacred,
                            height: 80,
                            width: 80,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start, // Align text to the start
                          children: [
                            const Text(
                              'Bhagavad Gita',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Maharishi Vedha Vyasa',
                              style: TextStyle(fontSize: 12, color: Colors.grey),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                SvgPicture.asset(
                                  SvgIcons.starIcon, // Path to your SVG icon
                                ),
                                  SizedBox(width: 4),
                                const Text(
                                  '4.9', // Rating value
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold, // Bold text for rating
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),


                Padding(
                  padding: const EdgeInsets.only(right: 16.0), // Adjust right padding
                  child: Container(
                    padding: const EdgeInsets.all(8.0), // Padding inside the container for spacing
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 3,
                          offset: Offset(0, 2),
                        ),
                      ],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8.0),
                          child: Image.asset(
                            AssetsPath.sacred2,
                            height: 80,
                            width: 80,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 8), // Adds space between image and text
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start, // Align text to the start
                          children: [
                            const Text(
                              'Bhagavad Gita',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Maharishi Vedha Vyasa',
                              style: TextStyle(fontSize: 12, color: Colors.grey),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                SvgPicture.asset(
                                  SvgIcons.starIcon,
                                ),                                const SizedBox(width: 4),
                                const Text(
                                  '4.9', // Rating value
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold, // Bold text for rating
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}