import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/constants/routes_name.dart';
import '../../data/book_model.dart';

class BookItemWidget extends StatelessWidget {
  final List<BookItem> bookItem;

  const BookItemWidget({
    Key? key,
    required this.bookItem,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Books',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Manrope',
                ),
              ),
              GestureDetector(
                onTap: () {
                  context.push(Routes.bookShowmore);
                  },
                child: Container(
                  padding: const EdgeInsets.all(4.0),
                  child: const Text(
                    "Show More",
                    style: TextStyle(
                      color: Color(0xFF8C5E26),
                      fontFamily: 'var(--fontFamilyHeadings)',
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      decoration: TextDecoration.underline,
                      decorationStyle: TextDecorationStyle.solid,
                      decorationColor: Color(0xFF8C5E26),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: bookItem.map((bookItem) {
              return Padding(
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
                              image: AssetImage(bookItem.imageUrl),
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
                                textAlign:  TextAlign.left,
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
                            icon: SvgIcons.favoriteheart)
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      bookItem.artistName,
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
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
