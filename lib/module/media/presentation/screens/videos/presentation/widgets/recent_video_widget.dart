import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/media/presentation/screens/videos/model/recently_played_model.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/arguments/video_argu.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:daiv/utils/extensions/sec_to_time.dart';
import 'package:go_router/go_router.dart';

class RecentVideoWidget extends StatelessWidget {
  const RecentVideoWidget(
      {super.key,
      required this.categoryName,
      this.showMore = false,
      required this.data,
      required this.onPressedThreeDot,
      required this.onPop});

  final String categoryName;
  final bool showMore;
  final List<RecentlyPlayedContent> data;
  final Function(RecentlyPlayedContent index) onPressedThreeDot;
  final VoidCallback onPop;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return Padding(
      padding: EdgeInsets.only(left: 15.w),
      child: Column(
        children: [
          Row(
            children: [
              CustomSvgIcons(
                icon: SvgIcons.categoryIcon,
              ),
              TextWidget(
                textContent: categoryName,
                tStyle: style.bold16!.copyWith(
                  color: Colors.black,
                  fontFamily: "CabinetGrotesk",
                  fontWeight:FontWeight.w700,
                ),
              ),
              const Spacer(),
              15.wGap,
            ],
          ),
          12.hGap,
          SizedBox(
            height: 168.h,
            width: MediaQuery.sizeOf(context).width,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: data.length,
              itemBuilder: (_, index) {
                // print("imageUrl:"+data[index].s3ThumbPath.toString());
                // print("imageUrl:1 "+cleanImageUrl(data[index].s3VideoPath));
                return GestureDetector(
                  onTap: () {
                    context
                        .push(
                          Routes.videoPlayerScreen,
                          extra: VideoArguments(
                            url: data[index].s3VideoPath,
                            // url: cleanImageUrl(data[index].s3VideoPath),
                            title: data[index].title,
                            isFav: data[index].favourite,
                            id: data[index].videoId,
                            desc: data[index].title,
                          ),
                        )
                        .whenComplete(onPop);
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 120.h,
                        width: 193.w,
                        padding: EdgeInsets.only(
                          top: 82.h,
                          left: 127.w,
                          bottom: 12.h,
                          right: 12.w,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          image: DecorationImage(
                            image: NetworkImage(
                              // cleanImageUrl(data[index].s3ThumbPath),
                                data[index].s3ThumbPath
                            ),
                            fit: BoxFit.fill,
                          ),
                        ),
                        // child: Container(
                        //   alignment: Alignment.center,
                        //   decoration: BoxDecoration(
                        //     color: Colors.black,
                        //     borderRadius: BorderRadius.circular(4),
                        //   ),
                        //   child: TextWidget(
                        //     textContent: SecToTime.formatSecondsToTime(
                        //         data[index].playedDurationInSecs),
                        //     tStyle: style.medium14!.copyWith(
                        //       color: Colors.white,
                        //     ),
                        //   ),
                        // ),
                      ),
                      10.hGap,
                      SizedBox(
                        width: 193.w,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              height: 37.h,
                              width: 157.w,
                              child: TextWidget(
                                tAlign: TextAlign.left,
                                overFlow: TextOverflow.ellipsis,
                                maxLines: 2,
                                textContent: data[index].title,
                                tStyle: style.semiBold12!.copyWith(
                                  color: Colors.black,
                                ),
                              ),
                            ),
                            CustomSvgIcons(
                              height: 20.h,
                              expandTouchable: true,
                              touchableHeight: 22.h,
                              touchableWidth: 20.w,
                              icon: SvgIcons.menuThreeDot,
                              onTap: () => onPressedThreeDot(data[index]),
                            ),
                            0.wGap,
                          ],
                        ),
                      )
                    ],
                  ),
                );
              },
              separatorBuilder: (context, i) {
                return 8.wGap;
              },
            ),
          )
        ],
      ),
    );
  }
  String cleanImageUrl(String url) {
    try {
      // Parse URL safely
      final uri = Uri.parse(url);

      // Extract path parts
      final segments = uri.pathSegments;

      // Remove Unwnted segments are
      if (segments.length >= 2 &&
          segments[segments.length - 1] == segments[segments.length - 2]) {
        // Remove the duplicate
        final cleanedSegments = List<String>.from(segments)..removeLast();
        final cleanedUri = uri.replace(pathSegments: cleanedSegments);
        return cleanedUri.toString();
      }

      // Otherwise return original
      return uri.toString();
    } catch (e) {
      debugPrint('Invalid URL: $e');
      return url;
    }
  }
}
