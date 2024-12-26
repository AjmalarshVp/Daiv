import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../data/book_model.dart';

class BookShowmoreWidget extends StatelessWidget {
  final BookItem bookItem;

  const BookShowmoreWidget({
    Key? key,
    required this.bookItem,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  Column(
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
              const SizedBox(width: 20),
              CustomSvgIcons(icon: SvgIcons.favoriteheart),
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
      );

  }
}
