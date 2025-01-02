import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/constants/routes_name.dart';
import '../../data/music_model.dart';

class MusicItemWidget extends StatefulWidget {
  final List<MusicItem> musicItems;

  const MusicItemWidget({super.key, required this.musicItems});

  @override
  State<MusicItemWidget> createState() => _MusicItemWidgetState();
}

class _MusicItemWidgetState extends State<MusicItemWidget> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Music",
              style: style.bold16!,
            ),
            GestureDetector(
              onTap: () {
                context.push(Routes.musicShowmore);
              },
              child: Container(
                padding: const EdgeInsets.all(4.0),
                child: Text(
                  style: style.medium14!.copyWith(
                    color: const Color(0xFF8C5E26),
                    decoration: TextDecoration.underline,
                    decorationColor: const Color(0xFF8C5E26),
                  ),
                  "Show More",
                ),
              ),
            ),
          ],
        ),
        16.hGap,
        ListView.builder(
          shrinkWrap: true,
          itemCount: widget.musicItems.length,
          itemBuilder: (context, index) {
            final musicItem = widget.musicItems[index];
            return Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: Row(
                children: [
                  Container(
                    width: 51,
                    height: 51,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      image: DecorationImage(
                        image: AssetImage(musicItem.imageUrl),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          musicItem.title,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Text/font family/body',
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          musicItem.artistName,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF4C4C4C),
                          ),
                        ),
                      ],
                    ),
                  ),
                  CustomSvgIcons(
                    icon: SvgIcons.favoriteheart,
                    width: 16,
                    height: 15,
                  ),
                  15.wGap,
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
