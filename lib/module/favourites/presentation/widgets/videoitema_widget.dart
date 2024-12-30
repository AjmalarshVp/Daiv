import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/arguments/video_argu.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/constants/routes_name.dart';
import '../../data/video_model.dart';

class VideosItemWidget extends StatefulWidget {
  final List<FavVideo> videoItems;

  const VideosItemWidget({
    super.key,
    required this.videoItems,
  });

  @override
  State<VideosItemWidget> createState() => _VideosItemWidgetState();
}

class _VideosItemWidgetState extends State<VideosItemWidget> {
  String formatSecondsToTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;

    String formattedMinutes = minutes.toString().padLeft(2, '0');
    String formattedSeconds = remainingSeconds.toString().padLeft(2, '0');

    return "$formattedMinutes:$formattedSeconds";
  }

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
              'Videos',
              style: style.bold16!,
            ),
            GestureDetector(
              onTap: () {
                context.push(
                  Routes.videoShowMore,
                  extra: widget.videoItems,
                );
              },
              child: Text(
                "Show More",
                style: style.medium14!.copyWith(
                  color: const Color(0xFF8C5E26),
                  decoration: TextDecoration.underline,
                  decorationColor: const Color(0xFF8C5E26),
                ),
              ),
            ),
          ],
        ),
        16.hGap,
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: widget.videoItems.map((video) {
              return GestureDetector(
                onTap: () {
                  context.push(
                    Routes.videoPlayerScreen,
                    extra: VideoArguments(
                      url: video.videoUrl,
                      title: video.title,
                      desc: video.description,
                      isFav: video.favourite,
                      id: video.id,
                    ),
                  );
                },
                child: Padding(
                  padding: EdgeInsets.only(right: 16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 193.w,
                        height: 120.h,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(8),
                          image: DecorationImage(
                            image: NetworkImage(video.thumbNailUrl),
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
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              child: Text(
                                formatSecondsToTime(video.durationInSecs),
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
                      SizedBox(
                        width: 190.w,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              height: 40.h,
                              width: 130.w,
                              child: Text(
                                video.title,
                                textAlign: TextAlign.left,
                                overflow: TextOverflow.ellipsis,
                                maxLines: 2,
                                style: const TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const Spacer(),
                            CustomSvgIcons(
                              icon: SvgIcons.menuThreeDot,
                            ),
                            10.wGap,
                          ],
                        ),
                      ),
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
