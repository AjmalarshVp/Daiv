import 'package:daiv/module/book_screen/data/book_preview_model.dart';
import 'package:daiv/module/book_screen/domain/book_repository_impl.dart';
import 'package:daiv/module/book_screen/presentation/bloc/books_bloc.dart';
import 'package:daiv/module/book_screen/presentation/screen/arguments/about_book_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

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
  bool isLiked = false;

  @override
  void initState() {
    super.initState();
    isLiked = widget.book.favourite ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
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
            BlocProvider(
              create: (context) => BooksBloc(BookRepositoryImpl()),
              child: BlocConsumer<BooksBloc, BooksState>(
                listener: (context, state) {},
                builder: (context, state) {
                  return GestureDetector(
                    onTap: () {
                      if (isLiked) {
                        context.read<BooksBloc>().add(
                              RemoveBookFromFavoritesEvent(
                                widget.book.bookId.toString(),
                              ),
                            );
                        isLiked = false;
                      } else {
                        context.read<BooksBloc>().add(
                              AddBookToFavoriteEvent(
                                widget.book.bookId.toString(),
                              ),
                            );
                        isLiked = true;
                      }
                      setState(() {});
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          widget.book.bookName ?? '',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        CustomSvgIcons(
                          icon: isLiked ? SvgIcons.filledFav : SvgIcons.favIcon,
                          color: Theme.of(context).primaryColor,
                          onTap: () {
                            String bottomSheetText = isLiked ? "Removed from Favorites" : "Added to Favorites";


                            showModalBottomSheet(
                              context: context,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                              ),
                              builder: (context) {
                                Future.delayed(Duration(seconds: 3), () {
                                  Navigator.of(context).pop();
                                });
                                return Container(
                                  height: 127,
                                  alignment: Alignment.center,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      // CustomSvgIcons(
                                      //   icon: SvgIcons.searchIcon,
                                      //   height: 15.h,
                                      // ),
                                      SizedBox(width: 8),
                                      Text(
                                        bottomSheetText,
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                );

                              },
                            );
                            setState(() {
                              isLiked = !isLiked;
                            });
                          },
                        ),

                      ],
                    ),
                  );
                },
              ),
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
