import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/constants/routes_name.dart';
import '../../data/music_model.dart';

class MusicItemWidget extends StatefulWidget {
  final List<MusicItem> musicItems;

  const MusicItemWidget({Key? key,
    required this.musicItems}) : super(key: key);

  @override
  State<MusicItemWidget> createState() => _MusicItemWidgetState();
}

class _MusicItemWidgetState extends State<MusicItemWidget> {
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
                "Music",
                style: TextStyle(
                  fontSize: 16,
                  fontFamily: 'font/Family/Headings',
                  fontWeight: FontWeight.w700,
                ),
              ),
              GestureDetector(
                onTap: () {
                  context.push(Routes.musicShowmore);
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
        ListView.builder(
          shrinkWrap: true,
          itemCount: widget.musicItems.length,
          itemBuilder: (context, index) {
            final musicItem = widget.musicItems[index];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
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
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
