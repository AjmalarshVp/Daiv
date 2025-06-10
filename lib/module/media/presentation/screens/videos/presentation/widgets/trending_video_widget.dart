import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/module/media/presentation/screens/videos/model/video_by_category_model.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/arguments/category_video_argu.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/arguments/trending_argu.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/arguments/video_argu.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:daiv/utils/extensions/sec_to_time.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class TrendingVideoWidget extends StatelessWidget {
  const TrendingVideoWidget(
      {super.key,
      required this.categoryName,
      this.showMore = false,
      required this.data,
      this.padding,
      required this.onPressedThreeDot,
      required this.onPop,
      this.onPlay,
      this.isFromLanding = true});

  final String categoryName;
  final bool showMore;
  final bool isFromLanding;
  final List<VideoContent> data;
  final Function(VideoContent index) onPressedThreeDot;
  final EdgeInsets? padding;
  final VoidCallback onPop;
  final Function(VideoArguments videoArguments)? onPlay;

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return Padding(
      padding: padding ?? EdgeInsets.only(left: 15.w),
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
              if (showMore)
                GestureDetector(
                  onTap: () => context
                      .push(
                        Routes.trendingVideo,
                        extra: TrendingVideoArgument(
                            model: data, name: categoryName),
                      )
                      .whenComplete(onPop),
                  child: Container(
                    decoration: const BoxDecoration(
                        border: Border(
                            bottom: BorderSide(
                      color: Color(0xff8C5E26),
                      width: 1.2,
                    ))),
                    child: TextWidget(
                      textContent: appLocalization.showMore,
                      tStyle: style.medium14!.copyWith(
                        height: 1.2,
                        color: const Color(0xff8C5E26),
                      ),
                    ),
                  ),
                ),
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
                return GestureDetector(
                  onTap: () {
                    if (!isFromLanding) {
                      onPlay?.call(
                        VideoArguments(
                          url: data[index].videoUrl,
                          title: data[index].title,
                          isFav: data[index].favourite,
                          id: data[index].id,
                          desc: data[index].description,
                        ),
                      );
                    } else {
                      context
                          .push(
                            Routes.videoPlayerScreen,
                            extra: VideoArguments(
                              url: data[index].videoUrl,
                              title: data[index].title,
                              isFav: data[index].favourite,
                              id: data[index].id,
                              desc: data[index].description,
                            ),
                          )
                          .whenComplete(onPop);
                    }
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
                              data[index].thumbNailUrl,
                            ),
                            fit: BoxFit.contain,
                          ),
                        ),
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: TextWidget(
                            textContent: SecToTime.formatSecondsToTime(
                                data[index].durationInSecs),
                            tStyle: style.medium14!.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ),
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
                              onTap: () => !AuthService.isLoggedIn
                                  ? showLoginPromptDialog(context)
                                  : onPressedThreeDot(data[index]),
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
}
