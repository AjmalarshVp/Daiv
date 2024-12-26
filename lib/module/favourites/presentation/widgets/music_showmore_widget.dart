import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../data/music_model.dart';

class MusicShowmoreWidget extends StatefulWidget {
  final List<MusicItem> musicItems;

  const MusicShowmoreWidget({Key? key, required this.musicItems}) : super(key: key);

  @override
  State<MusicShowmoreWidget> createState() => _MusicShowmoreWidgetState();
}

class _MusicShowmoreWidgetState extends State<MusicShowmoreWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
