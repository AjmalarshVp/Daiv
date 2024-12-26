import 'package:daiv/module/account_settings/presentation/screens/account_settings_screen.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/constants/routes_name.dart';
import '../../data/video_model.dart';

class VideosItemWidget extends StatefulWidget {
  final List<VideoItem> videoItems;

  const VideosItemWidget({
    Key? key,
    required this.videoItems,
  }) : super(key: key);

  @override
  State<VideosItemWidget> createState() => _VideosItemWidgetState();
}

class _VideosItemWidgetState extends State<VideosItemWidget> {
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
                'Videos',
                style: TextStyle(
                  fontSize: 16,
                  fontFamily: 'font/Family/Headings',
                  fontWeight: FontWeight.w700,
                ),
              ),
              GestureDetector(
                onTap: () {
                  context.push(Routes.videoShowmore);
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
            children: widget.videoItems.map((video) {
              return Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 193,
                      height: 120,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: DecorationImage(
                          image: AssetImage(video.imageUrl),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Align(
                        alignment: Alignment.bottomRight,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            height: 26,
                            width: 54,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4),
                              color: Colors.black,
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            child: Text(
                              video.title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    8.hGap,
                    Row(
                      children: [
                        Column(
                          children: [
                            SizedBox(
                              height: 36.h,
                              width: 126.w,
                              child: Text(
                                video.videoName,
                                textAlign:  TextAlign.left,
                                overflow: TextOverflow.ellipsis,
                                maxLines: 2,
                                style: const TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        25.wGap,
                        CustomSvgIcons(
                          icon: SvgIcons.menuThreeDot,
                        ),
                      ],
                    ),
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