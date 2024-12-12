import 'package:daiv/module/book_screen/presentation/screen/arguments/book_read_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../utils/common_widgets/custom_scaffold.dart';

class BookReadScreen extends StatefulWidget {
  const BookReadScreen({super.key, required this.args});
  final BookReadScreenArgs args;
  @override
  State<BookReadScreen> createState() => _BookReadScreenState();
}

class _BookReadScreenState extends State<BookReadScreen> {
  ValueNotifier<int> _fontSize = ValueNotifier<int>(15);

  void _showOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 2.0,
              width: 50.0,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(5.0),
              ),
              margin: const EdgeInsets.only(bottom: 16.0),
            ),
            ListTile(
              title: const Text('Choose your desired text size'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16.0),
              child: Divider(
                color: Colors.grey,
                thickness: 1.0,
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8.0),
              child: Align(
                alignment: Alignment.centerLeft, // Align text to the start
                child: Text(
                  'Font Size:',
                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: () {
                    _fontSize.value = _fontSize.value - 2; // Decrease font size
                  },
                  child: Column(
                    children: [
                      SvgPicture.asset(
                        SvgIcons.boxalphabet,
                        width: 40,
                        height: 40,
                      ),
                      const SizedBox(height: 8.0),
                      const Text(
                        'Small',
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    _fontSize.value = 15;
                  },
                  child: Column(
                    children: [
                      SvgPicture.asset(
                        SvgIcons.boxalphabet,
                        width: 40,
                        height: 40,
                      ),
                      const SizedBox(height: 8.0),
                      const Text(
                        'Medium',
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    _fontSize.value = _fontSize.value + 2; // Decrease font size
                  },
                  child: Column(
                    children: [
                      SvgPicture.asset(
                        SvgIcons.boxalphabet,
                        width: 40,
                        height: 40,
                      ),
                      const SizedBox(height: 8.0),
                      const Text(
                        'Large',
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          widget.args.bookName,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: GestureDetector(
              onTap: () => _showOptions(context), // Show options on tap
              child: SvgPicture.asset(
                SvgIcons.calender,
                height: 24,
                width: 24,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: GestureDetector(
              onTap: () => _showOptions(context), // Show options on tap
              child: SvgPicture.asset(
                SvgIcons.alphabet,
                height: 24,
                width: 24,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: ValueListenableBuilder<int>(
            valueListenable: _fontSize,
            builder: (context, fontSize, child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  Text(
                    widget.args.chapterName,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.brown,
                      fontSize: 20,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'The Bhagavad Gita, often referred to simply as the Gita, is one of the most revered texts in Hindu philosophy. It is a 700-verse conversation between Prince Arjuna and Lord Krishna, found within the Indian epic, the Mahabharata. The Gita provides timeless wisdom on the nature of life, duty, and the path to spiritual enlightenment, making it a profound spiritual guide for millions across the globe. Krishna presents various paths to liberation, starting with Karma Yoga (selfless action), which emphasizes performing one’s duties without attachment to outcomes. He also introduces Bhakti Yoga (devotion) and Jnana Yoga (knowledge) as paths to spiritual liberation.',
                    textAlign: TextAlign.justify,
                    style:
                        TextStyle(fontSize: fontSize.toDouble(), height: 1.5),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
