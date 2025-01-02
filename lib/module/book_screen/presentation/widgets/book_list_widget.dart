import 'package:daiv/module/book_screen/data/book_preview_model.dart';
import 'package:daiv/module/book_screen/presentation/screen/arguments/about_book_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

// class BookListWidget extends StatefulWidget {
//   final BooksResponse book;
//
//   const BookListWidget({
//     super.key,
//     required this.book,
//   });
//   @override
//   BookListWidgetState createState() => BookListWidgetState();
// }
//
// class BookListWidgetState extends State<BookListWidget> {
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         context.push(
//           Routes.aboutBookScreen,
//           extra: widget.book,
//         );
//       },
//       child: SizedBox(
//         width: MediaQuery.of(context).size.width * 0.4,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             ClipRRect(
//               borderRadius: BorderRadius.circular(12),
//               child: Image.network(
//                 widget.book.thumbnailUrl ?? '',
//                 width: 160.w,
//                 height: 200.h,
//                 fit: BoxFit.cover,
//               ),
//             ),
//             8.hGap,
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   widget.book.bookName ?? '',
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 SvgPicture.asset(
//                   SvgIcons.favIcon,
//                   width: 20,
//                   height: 20,
//                 ),
//               ],
//             ),
//             Text(
//               widget.book.authorName ?? '',
//               style: const TextStyle(
//                 fontSize: 16,
//                 color: Colors.grey,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }





class BookListWidget extends StatefulWidget {
  final BooksResponse book;

  const BookListWidget({
    super.key,
    required this.book,
  });

  @override
  BookListWidgetState createState() => BookListWidgetState();
}

class BookListWidgetState extends State<BookListWidget> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Navigate to the About Book Screen
        context.push(
          Routes.aboutBookScreen,
          extra: widget.book,
        );
      },
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.4,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                widget.book.thumbnailUrl ?? '',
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
                  widget.book.bookName ?? '',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      // Toggle the favorite state
                      isFavorite = !isFavorite;
                    });
                    // Perform your desired action here
                    print(isFavorite
                        ? "Added to favorites: ${widget.book.bookId}"
                        : "Removed from favorites: ${widget.book.bookId}");
                  },
                  child: SvgPicture.asset(
                    isFavorite ? SvgIcons.favFilledIcon : SvgIcons.favIcon,
                    width: 20,
                    height: 20,
                  ),
                ),
              ],
            ),
            Text(
              widget.book.authorName ?? '',
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
