import 'package:daiv/module/favourites/data/temple_model.dart';
import 'package:daiv/utils/common_widgets/common_border.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../seva/data/models/explore_temple_model.dart';

class TempleItemWidget extends StatefulWidget {
  final List<FavTemple> templeItem;
  final Function(int id) onLike;

  const TempleItemWidget({
    super.key,
    required this.templeItem,
    required this.onLike,
  });

  @override
  State<TempleItemWidget> createState() => _TempleItemWidgetState();
}

class _TempleItemWidgetState extends State<TempleItemWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Temples',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Manrope',
                ),
              ),
              // GestureDetector(
              //   onTap: () {
              //     context.push(
              //       Routes.templeShowMore,
              //       extra: widget.templeItem,
              //     );
              //   },
              //   child: Container(
              //     padding: const EdgeInsets.all(4.0),
              //     child: const Text(
              //       "Show More",
              //       style: TextStyle(
              //         color: Color(0xFF8C5E26),
              //         fontFamily: 'var(--fontFamilyHeadings)',
              //         fontSize: 16,
              //         fontWeight: FontWeight.w500,
              //         decoration: TextDecoration.underline,
              //         decorationStyle: TextDecorationStyle.solid,
              //         decorationColor: Color(0xFF8C5E26),
              //       ),
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
        16.hGap,
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: widget.templeItem.map((templeItem) {
              return Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: CustomPaint(
                  painter: GradientBorderPainter(),
                  child: GestureDetector(
                    onTap: () {
                      context.push(
                        Routes.singleExploreTempleScreen,
                        extra: SevaContent(
                            templeId: templeItem.id,
                            templeName: templeItem.templeName,
                            mainDeityName: templeItem.templeName,
                            address: templeItem.templeName,
                            state: templeItem.city,
                            city: templeItem.city,
                            templeHistory: '',
                            rating: null,
                            templeThumbnailUrl: templeItem.templeThumbnail,
                            favourite: true),
                      );
                    },
                    child: Container(
                      width: 282,
                      height: 298,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        // border: Border.all(color: Colors.grey,width: 1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.network(
                                    templeItem.templeThumbnail,
                                    width: double.infinity,
                                    height: 190,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Positioned(
                                  right: 4,
                                  top: 4,
                                  child: IconButton(
                                    icon: CustomSvgIcons(
                                        icon: SvgIcons.favoriteheart),
                                    onPressed: () =>
                                        widget.onLike.call(templeItem.id),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              templeItem.templeName,
                              style: const TextStyle(
                                fontFamily: 'Manrope',
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Text(
                                  templeItem.mainDeityName,
                                  style: const TextStyle(
                                    fontFamily: 'Manrope',
                                    fontSize: 12,
                                    color: Color(0xff020101),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Icon(
                                  Icons.star,
                                  color: Color(0xffFFAD0D),
                                  size: 16,
                                ),
                                const SizedBox(width: 4),
                                const Text(
                                  "${4.7} Ratings",
                                  style: TextStyle(
                                      fontFamily: 'Manrope',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xff8D8E9F)),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    CustomSvgIcons(
                                      icon: SvgIcons.location,
                                      width: 16,
                                      height: 16,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      templeItem.city,
                                      style: const TextStyle(
                                        fontFamily: 'Manrope',
                                        fontSize: 12,
                                        color: Color(0xff020101),
                                      ),
                                    ),
                                  ],
                                ),
                                CustomSvgIcons(
                                  icon: SvgIcons.forward_arow,
                                  width: 16,
                                  height: 16,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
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
