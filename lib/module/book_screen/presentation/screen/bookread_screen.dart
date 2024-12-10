import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'arguments/book_read_screen_args.dart';

class Bookread extends StatefulWidget {
  const Bookread({required this.args, super.key});

  final BookReadScreenArgs args;

  @override
  State<Bookread> createState() => _BookreadState();
}

class _BookreadState extends State<Bookread> {
  bool hasStartedReading = false;

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(
        title: widget.args.bookName,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Share SVG icon on the right side above the image
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(
                      width: 60), // Adjust this to give space to the left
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
                  onPressed: () {},
                  label: 'Continue',
                  isDisable: false,
                ),
                // CommonElevatedButton(
                //   // // label: hasStartedReading ? 'Resume Reading' : 'Start Reading',
                //   // onPressed: () {
                //   //   Navigator.push(
                //   //     context,
                //   //     MaterialPageRoute(builder: (context) => const bookindex()),
                //   //   ).then((_) {
                //   //     setState(() {
                //   //       hasStartedReading = true;
                //   //     });
                //   //   });
                //   // },
                //   label: 'Start',
                // ),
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
      ),
    );
  }
}
