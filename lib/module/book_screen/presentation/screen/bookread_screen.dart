import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../utils/common_widgets/custom_button.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/constants/assets_path.dart';
import 'book_index.dart';

class bookread extends StatefulWidget {
  const bookread({super.key});

  @override
  State<bookread> createState() => _bookreadState();
}

class _bookreadState extends State<bookread> {
  bool hasStartedReading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Bhagavad Gita',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Share SVG icon on the right side above the image
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(width: 60), // Adjust this to give space to the left
                SvgPicture.asset(
                  SvgIcons.shareIcon,
                ),
              ],
            ),
            // Image
            Image.asset(
              AssetsPath.bhagavadgita,
              width: 160,
              height: 200,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 16), // Space between elements

            const Text(
              'Bhagavad Gita',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),

            const Text(
              'Ved Vyasa',
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 16),
          Container(
            width: 342,
            height: 55,
            child: CommonElevatedButton(
              // // label: hasStartedReading ? 'Resume Reading' : 'Start Reading',
              // onPressed: () {
              //   Navigator.push(
              //     context,
              //     MaterialPageRoute(builder: (context) => const bookindex()),
              //   ).then((_) {
              //     setState(() {
              //       hasStartedReading = true;
              //     });
              //   });
              // },
              label: 'Start',
            ),
          ),
          const SizedBox(height: 16),
            const Row(
              children: [
                Text(
                  'About the Book: ',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              'The Bhagavad Gita, often referred to simply as the Gita, is one of the most revered texts in Hindu philosophy. It is a 700-verse conversation between Prince Arjuna and Lord Krishna, found within the Indian epic, the Mahabharata. The Gita provides timeless wisdom on the nature of life, duty, and the path to spiritual enlightenment, making it a profound spiritual guide for millions across the globe.',
              textAlign: TextAlign.justify,
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
