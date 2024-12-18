import 'package:daiv/module/book_screen/presentation/screen/arguments/about_book_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class BookListWidget extends StatefulWidget {
  final String bookName;
  final String title;
  final String author;
  final String image;

  const BookListWidget({
    super.key,
    required this.title,
    required this.author,
    required this.image,
    required this.bookName,
  });
  @override
  BookListWidgetState createState() => BookListWidgetState();
}

class BookListWidgetState extends State<BookListWidget> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push(Routes.aboutBookScreen,
            extra: AboutBookScreenArgs(
              bookName: widget.bookName,
              author: widget.author,
            ));
      },
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.4,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                widget.image,
                width: 160.w,
                height: 200.h,
                fit: BoxFit.cover,
              ),
            ),
            8.hGap,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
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
      ),
    );
  }
}
