import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/book_screen/presentation/screen/arguments/chapter_list_screen_args.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/constants/routes_name.dart';
import '../../data/book_model.dart';

class BookItemWidget extends StatelessWidget {
  final List<FavouriteBook> bookItem;
  final Function(int id) onLike;
  final VoidCallback onBack;

  const BookItemWidget({
    super.key,
    required this.bookItem,
    required this.onLike,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appLocalization = AppLocalizations.of(context)!;

    final style = theme.extension<TextStyleThemeExtension>()!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              appLocalization.books,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                fontFamily: 'Manrope',
              ),
            ),
            GestureDetector(
              onTap: () {
                context
                    .push(
                      Routes.bookShowMore,
                    )
                    .whenComplete(() => onBack.call());
              },
              child: Container(
                padding: const EdgeInsets.all(4.0),
                child: Text(
                  appLocalization.showMore,
                  style: style.medium14!.copyWith(
                    color: const Color(0xFF8C5E26),
                    decoration: TextDecoration.underline,
                    decorationColor: const Color(0xFF8C5E26),
                  ),
                ),
              ),
            ),
          ],
        ),
        16.hGap,
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: bookItem.map((bookItem) {
              return GestureDetector(
                onTap: () {
                  context.push(
                    Routes.chapterListScreen,
                    extra: ChapterScreenArgs(
                      bookId: bookItem.bookId.toString(),
                      bookName: bookItem.bookName,
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.only(right: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: SizedBox(
                          width: 160,
                          height: 200,
                          child: Container(
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: NetworkImage(bookItem.thumbnailUrl),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Column(
                            children: [
                              SizedBox(
                                height: 17,
                                width: 112,
                                child: Text(
                                  bookItem.bookName,
                                  textAlign: TextAlign.left,
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 2,
                                  style: const TextStyle(
                                    fontFamily: 'font/Family/Headings',
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          20.wGap,
                          CustomSvgIcons(
                              onTap: () => onLike.call(bookItem.bookId),
                              icon: SvgIcons.favoriteheart)
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        bookItem.authorName,
                        style: const TextStyle(
                          fontFamily: 'Manrope',
                          fontSize: 11,
                          color: Color(0xff67687C),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
