import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/media/presentation/screens/videos/domain/video_repo_impl.dart';
import 'package:daiv/module/media/presentation/screens/videos/model/video_by_category_model.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/arguments/category_video_argu.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/arguments/video_argu.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/bloc/video_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';



class VideoCategory extends StatelessWidget {
  const VideoCategory(
      {super.key,
      required this.categoryName,
      this.showMore = false,
      required this.id,
      required this.onPressedThreeDot,
      required this.onPop});
  final Function(VideoContent index, BuildContext blocContext, int categoryId)
      onPressedThreeDot;
  final VoidCallback onPop;

  final String categoryName;
  final bool showMore;
  final int id;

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
    final appLocalization = AppLocalizations.of(context)!;

    final style = theme.extension<TextStyleThemeExtension>()!;
    return Padding(
      padding: EdgeInsets.only(left: 15.w),
      child: BlocProvider(
        create: (context) => VideoBloc(VideoRepoImpl())
          ..add(GetCategoryVideo(id: id.toString())),
        child: BlocBuilder<VideoBloc, VideoState>(
          builder: (context, state) {
            if (state is CategoryVideos) {
              if (state.model.isEmpty) {
                return const SizedBox.shrink();
              }
              return Column(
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
                        ),
                      ),
                      const Spacer(),
                      if (showMore)
                        GestureDetector(
                          onTap: () => context
                              .push(
                                Routes.categoryVideo,
                                extra: CategoryVideoArgument(id: id, name: categoryName),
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
                    height: 185.h,
                    width: MediaQuery.sizeOf(context).width,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: state.model.length,
                      itemBuilder: (_, index) {
                        return GestureDetector(
                          onTap: () {
                            context
                                .push(
                                  Routes.videoPlayerScreen,
                                  extra: VideoArguments(
                                    url: state.model[index].videoUrl,
                                    title: state.model[index].title,
                                    isFav: state.model[index].favourite,
                                    id: state.model[index].id,
                                    desc: state.model[index].description,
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
                                      state.model[index].thumbNailUrl,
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
                                    textContent: formatSecondsToTime(
                                        state.model[index].durationInSecs),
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
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    SizedBox(
                                      height: 37.h,
                                      width: 157.w,
                                      child: TextWidget(
                                        tAlign: TextAlign.left,
                                        overFlow: TextOverflow.ellipsis,
                                        maxLines: 2,
                                        textContent: state.model[index].title,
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
                                      onTap: () => onPressedThreeDot(
                                          state.model[index], context, id),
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
              );
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }
}
