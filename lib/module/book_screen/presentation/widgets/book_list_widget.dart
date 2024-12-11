import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/constants/routes_name.dart';
import '../screen/arguments/book_read_screen_args.dart';

class BookListWidget extends StatefulWidget {
  final String bookName;
  final String title;
  final String author;
  final String image;

  const BookListWidget({
    Key? key,
    required this.title,
    required this.author,
    required this.image,
    required this.bookName,
  }) : super(key: key);
  @override
  _BookListWidgetState createState() => _BookListWidgetState();
}

class _BookListWidgetState extends State<BookListWidget> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: () {
                    context.push(Routes.bookReadScreen,
                        extra: BookReadScreenArgs(
                          bookName: 'Bahagvad Gita',
                          chapterName: 'Ch:01 - The Meloncholy of Arjuna',
                        ));
                  },
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          widget.image,
                          width: 160,
                          height: 180,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                widget.title,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(width: 8),
                              SvgPicture.asset(
                                SvgIcons.favIcon,
                                width: 20,
                                height: 20,
                              ),
                            ],
                          ),
                          Text(
                            widget.author,
                            style: TextStyle(
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    context.push(Routes.BookReadScreen,
                        extra: BookReadScreenArgs(
                            bookName: 'Ramayana',
                            chapterName: 'Ch:01 - The Meloncholy of Arjuna'));
                  },
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          widget.image,
                          width: 160,
                          height: 180,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                widget.title,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(width: 8),
                              SvgPicture.asset(
                                SvgIcons.favIcon,
                                width: 20,
                                height: 20,
                              ),
                            ],
                          ),
                          Text(
                            widget.author,
                            style: const TextStyle(
                              fontSize: 16,
                            ),
                          ),
                        ],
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
}
