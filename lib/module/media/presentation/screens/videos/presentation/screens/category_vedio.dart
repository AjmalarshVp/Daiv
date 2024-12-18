import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_colors.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/media/presentation/screens/videos/domain/video_repo_impl.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/arguments/category_video_argu.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/arguments/video_argu.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/bloc/video_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_bottom_sheet.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CategoryVideo extends StatefulWidget {
  const CategoryVideo({super.key, required this.argument});
  final CategoryVideoArgument argument;

  @override
  State<CategoryVideo> createState() => _CategoryVideoState();
}

class _CategoryVideoState extends State<CategoryVideo> {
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
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        onBackPressed: () {
          context.pop();
        },
        title: widget.argument.name,
        action: [
          CustomSvgIcons(
            icon: SvgIcons.searchIcon,
            onTap: () => context.push(Routes.globalSearchScreen),
          ),
          25.wGap,
          CustomSvgIcons(
            icon: SvgIcons.notificationIcon,
          ),
          25.wGap,
          CustomSvgIcons(
            icon: SvgIcons.heartIcon,
            color: const Color(0xff67687C),
          ),
          15.wGap,
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            children: [
              10.hGap,
              SizedBox(
                height: 690.h,
                child: ListView.separated(
                  separatorBuilder: (context, i) {
                    return 12.hGap;
                  },
                  itemCount: widget.argument.model.length,
                  itemBuilder: (_, index) {
                    return GestureDetector(
                      onTap: () {
                        context.push(
                          Routes.videoPlayerScreen,
                          extra: VideoArguments(
                            url: widget.argument.model[index].videoUrl,
                            title: widget.argument.model[index].title,
                            isFav: false,
                            id: widget.argument.model[index].id,
                            desc: widget.argument.model[index].description,
                          ),
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.only(right: 10.w),
                        height: 120.h,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              height: 120.h,
                              width: 164.w,
                              padding: EdgeInsets.only(
                                  top: 82.h,
                                  bottom: 12.h,
                                  right: 12.w,
                                  left: 98),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                image: DecorationImage(
                                  image: NetworkImage(
                                    widget.argument.model[index].thumbNailUrl,
                                  ),
                                  fit: BoxFit.fill,
                                ),
                              ),
                              child: Container(
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: Colors.black,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: TextWidget(
                                  textContent: formatSecondsToTime(widget
                                      .argument.model[index].durationInSecs),
                                  tStyle: style.medium14!.copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            Column(
                              children: [
                                2.hGap,
                                SizedBox(
                                  height: 36.h,
                                  width: 126.w,
                                  child: TextWidget(
                                    textContent:
                                        widget.argument.model[index].title,
                                    tAlign: TextAlign.left,
                                    overFlow: TextOverflow.ellipsis,
                                    maxLines: 2,
                                    tStyle: style.semiBold12!.copyWith(
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                                5.hGap,
                                SizedBox(
                                  width: 126.w,
                                  child: TextWidget(
                                    textContent: widget
                                        .argument.model[index].description,
                                    tAlign: TextAlign.left,
                                    overFlow: TextOverflow.ellipsis,
                                    maxLines: 4,
                                    tStyle: style.regular11!.copyWith(
                                      color: const Color(0xff67687C),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            CustomSvgIcons(
                              onTap: () => _showCustomBottomSheet(context,
                                  false, widget.argument.model[index].id),
                              icon: SvgIcons.menuThreeDot,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showCustomBottomSheet(
    BuildContext ctx,
    bool isFav,
    int id,
  ) {
    final theme = Theme.of(context);

    showModalBottomSheet(
      backgroundColor: theme.cardColor,
      elevation: 0,
      context: ctx,
      isScrollControlled: true,
      builder: (BuildContext context) {
        final VideoBloc _videoBloc = VideoBloc(VideoRepoImpl());
        return CustomBottomSheetContent(
          outerPadding: EdgeInsets.zero,
          height: 120.h,
          widget: SizedBox(
            width: MediaQuery.of(context).size.width,
            child: Column(
              children: [
                GestureDetector(
                  onTap: () => _videoBloc.add(DoFavEvent(id: id.toString())),
                  child: Row(
                    children: [
                      BlocProvider(
                        create: (context) => _videoBloc,
                        child: BlocBuilder<VideoBloc, VideoState>(
                          buildWhen: (pre, cur) {
                            return (cur is FavState);
                          },
                          builder: (context, state) {
                            if (state is FavState) {
                              print(
                                  '|-------------------------------------------------------|');
                              print(
                                  '|-------------            ${state.result}           ------------------|');
                              print(
                                  '|-------------------------------------------------------|');
                              return CustomSvgIcons(
                                icon: state.result
                                    ? SvgIcons.favIcon
                                    : SvgIcons.heartIcon,
                                color: theme
                                    .extension<CustomColors>()!
                                    .grayColors
                                    .secondColor,
                              );
                            } else {
                              return CustomSvgIcons(
                                icon: isFav
                                    ? SvgIcons.favIcon
                                    : SvgIcons.heartIcon,
                                color: theme
                                    .extension<CustomColors>()!
                                    .grayColors
                                    .secondColor,
                              );
                            }
                          },
                        ),
                      ),
                      10.wGap,
                      TextWidget(
                        textContent: 'Add to favourites',
                        tStyle: theme
                            .extension<TextStyleThemeExtension>()!
                            .bold16!
                            .copyWith(
                              color: const Color(0xff2C2C39),
                            ),
                      )
                    ],
                  ),
                ),
                15.hGap,
                Row(
                  children: [
                    CustomSvgIcons(
                      icon: SvgIcons.shareIcon,
                      color: theme
                          .extension<CustomColors>()!
                          .grayColors
                          .secondColor,
                    ),
                    10.wGap,
                    TextWidget(
                      textContent: 'Share',
                      tStyle: theme
                          .extension<TextStyleThemeExtension>()!
                          .bold16!
                          .copyWith(
                            color: const Color(0xff2C2C39),
                          ),
                    )
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
