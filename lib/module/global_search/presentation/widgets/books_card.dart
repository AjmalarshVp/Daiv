import 'package:daiv/module/account_settings/presentation/screens/account_settings_screen.dart';
import 'package:daiv/module/global_search/data/search_book_model.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:daiv/module/book_screen/data/book_preview_model.dart'
    as book_path;
import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/common_border.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';
import '../../../../utils/constants/assets_path.dart';

class BooksCard extends StatelessWidget {
  const BooksCard({super.key, required this.booksResponse});
  final List<BookSearch> booksResponse;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextWidget(
              textContent: 'Book',
              tStyle: style.bold16!,
            ),
            // TextWidget(
            //   textContent: 'See More',
            //   tStyle: style.medium14!.copyWith(
            //     color: const Color(0xff8C5E26),
            //     decoration: TextDecoration.underline,
            //     decorationColor: const Color(0xff8C5E26),
            //   ),
            // ),
          ],
        ),
        10.wGap,
        SizedBox(
          height: 100.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: booksResponse.isNotEmpty
                ? booksResponse[0].booksResponses?.length
                : 0,
            itemBuilder: (context, index) {
              final book = booksResponse[0].booksResponses?[index];
              return GestureDetector(
                onTap: () {
                  final obj =
                      book_path.BooksResponse.fromJson(book?.toJson() ?? {});
                  context.push(
                    Routes.aboutBookScreen,
                    extra: obj,
                  );
                },
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8), // Add spacing between items
                    child: CustomPaint(
                      painter: GradientBorderPainter(),
                      child: Container(
                        width: 251.w,
                        height: 126.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.white,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Image.network(
                                book?.thumbnailUrl ?? '',
                                width: 120.w,
                                height: 120.h,
                                fit: BoxFit.contain,
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.all(18.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        book?.bookName ?? '',
                                        maxLines: 1,
                                        style: style.bold16,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    4.wGap,
                                    Expanded(
                                      child: Text(
                                        book?.authorName ?? '',
                                        maxLines: 1,
                                        style: style.bold16,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
