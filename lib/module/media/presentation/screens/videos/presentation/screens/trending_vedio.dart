import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_colors.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/module/media/presentation/screens/videos/domain/video_repo_impl.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/arguments/category_video_argu.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/arguments/trending_argu.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/arguments/video_argu.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/bloc/video_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_bottom_sheet.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class TrendingVideo extends StatefulWidget {
  const TrendingVideo({super.key, required this.argument});

  final TrendingVideoArgument argument;

  @override
  State<TrendingVideo> createState() => _TrendingVidState();
}

class _TrendingVidState extends State<TrendingVideo> {
  late VideoBloc _bloc;

  String formatSecondsToTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;

    String formattedMinutes = minutes.toString().padLeft(2, '0');
    String formattedSeconds = remainingSeconds.toString().padLeft(2, '0');

    return "$formattedMinutes:$formattedSeconds";
  }

  bool canShare = true;

  List<bool> favList = [];

  @override
  void initState() {
    _bloc = VideoBloc(VideoRepoImpl())..add(GetAllTrendingVideo());
    super.initState();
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
        searchIcon: false,
        notificationIcon: true,
        favIcon: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: BlocProvider(
            create: (context) => _bloc,
            child: BlocBuilder<VideoBloc, VideoState>(
              buildWhen: (pre, cur) {
                return (cur is TrendingVideosState);
              },
              builder: (context, state) {
                if (state is TrendingVideosState) {
                  if (state.model.isEmpty) {
                    return const SizedBox.shrink();
                  }
                  return Column(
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
                            favList.addAll(widget.argument.model.map(
                              (e) => e.favourite,
                            ));

                            return GestureDetector(
                              onTap: () {
                                context.push(
                                  Routes.videoPlayerScreen,
                                  extra: VideoArguments(
                                    url: widget.argument.model[index].videoUrl,
                                    title: widget.argument.model[index].title,
                                    isFav:
                                        widget.argument.model[index].favourite,
                                    id: widget.argument.model[index].id,
                                    desc: widget
                                        .argument.model[index].description,
                                  ),
                                );
                              },
                              child: Container(
                                padding: EdgeInsets.only(right: 10.w),
                                height: 120.h,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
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
                                            widget.argument.model[index]
                                                .thumbNailUrl,
                                          ),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      child: Container(
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color: Colors.black,
                                          borderRadius:
                                              BorderRadius.circular(4),
                                        ),
                                        child: TextWidget(
                                          textContent: formatSecondsToTime(
                                              widget.argument.model[index]
                                                  .durationInSecs),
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
                                            textContent: widget
                                                .argument.model[index].title,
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
                                            textContent: widget.argument
                                                .model[index].description,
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
                                      expandTouchable: true,
                                      touchableHeight: 40.h,
                                      touchableWidth: 30.w,
                                      onTap: () => _showCustomBottomSheet(
                                          context,
                                          favList[index],
                                          // widget
                                          //     .argument.model[index].favourite,
                                          widget.argument.model[index].id,
                                          index),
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
                  );
                } else {
                  return const SizedBox.shrink();
                }
              },
            ),
          ),
        ),
      ),
    );
  }

  // void videoBottomSheet(
  //   BuildContext ctx,
  //   BuildContext blocCtx,
  //   bool isFav,
  //   int id, {
  //   bool isTrending = false,
  //   bool isRecentlyPlayed = false,
  //   bool isAll = false,
  //   int categoryId = -1,
  //   required int index,
  // }) {
  //   final theme = Theme.of(context);
  //
  //   showModalBottomSheet(
  //     backgroundColor: theme.cardColor,
  //     elevation: 0,
  //     context: ctx,
  //     isScrollControlled: true,
  //     builder: (BuildContext context) {
  //       final appLocalizations = AppLocalizations.of(context)!;
  //
  //       return BlocProvider.value(
  //         value: _bloc,
  //         child: BlocListener<VideoBloc, VideoState>(
  //           listener: (context, state) {
  //             if (state is FavState) {
  //               if (state.result) {
  //                 favList[index] = true;
  //                 CustomSnackBar(
  //                         context: context,
  //                         message: appLocalizations.addedToFavorites)
  //                     .showSuccess();
  //               } else {
  //                 CustomSnackBar(
  //                         context: context,
  //                         message: appLocalizations.removedFromFavorites)
  //                     .showSuccess();
  //               }
  //               if (isAll) {
  //                 BlocProvider.of<VideoBloc>(blocCtx)
  //                     .add(GetCategoryVideo(id: categoryId.toString()));
  //                 _bloc.add(GetAllCategory());
  //               }
  //               if (isRecentlyPlayed) {
  //                 _bloc.add(GetAllRecentVideo());
  //               }
  //               if (isTrending) {
  //                 _bloc.add(GetAllTrendingVideo());
  //               }
  //             } else {
  //               // context.pop();
  //             }
  //           },
  //           child: CustomBottomSheetContent(
  //             outerPadding: EdgeInsets.zero,
  //             height: 120.h,
  //             widget: SizedBox(
  //               width: MediaQuery.of(context).size.width,
  //               child: Column(
  //                 children: [
  //                   GestureDetector(
  //                     onTap: () {
  //                       _bloc.add(DoFavEvent(id: id.toString()));
  //                     },
  //                     child: Row(
  //                       children: [
  //                         CustomSvgIcons(
  //                           icon: isFav
  //                               ? SvgIcons.favFilledIcon
  //                               : SvgIcons.favIcon,
  //                         ),
  //                         10.wGap,
  //                         TextWidget(
  //                           textContent: isFav
  //                               ? appLocalizations.removedFromFavorites
  //                               : appLocalizations.addedToFavorites,
  //                           tStyle: theme
  //                               .extension<TextStyleThemeExtension>()!
  //                               .bold16!
  //                               .copyWith(
  //                                 color: const Color(0xff2C2C39),
  //                               ),
  //                         )
  //                       ],
  //                     ),
  //                   ),
  //                   15.hGap,
  //                   GestureDetector(
  //                     onTap: () async {
  //                       ShareResult result;
  //                       if (canShare) {
  //                         canShare = false;
  //
  //                         result = await Share.share(
  //                             appLocalizations.videoShareTemplates);
  //
  //                         if (result.status == ShareResultStatus.dismissed ||
  //                             result.status == ShareResultStatus.success) {
  //                           canShare = true;
  //                         }
  //                       }
  //                     },
  //                     child: Row(
  //                       children: [
  //                         CustomSvgIcons(
  //                           icon: SvgIcons.shareIcon,
  //                           color: theme
  //                               .extension<CustomColors>()!
  //                               .grayColors
  //                               .secondColor,
  //                         ),
  //                         10.wGap,
  //                         TextWidget(
  //                           textContent: appLocalizations.share,
  //                           tStyle: theme
  //                               .extension<TextStyleThemeExtension>()!
  //                               .bold16!
  //                               .copyWith(
  //                                 color: const Color(0xff2C2C39),
  //                               ),
  //                         )
  //                       ],
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }

  void _showCustomBottomSheet(
    BuildContext ctx,
    bool isFav,
    int id,
    int index,
  ) {
    final theme = Theme.of(context);

    showModalBottomSheet(
      backgroundColor: theme.cardColor,
      elevation: 0,
      context: ctx,
      isScrollControlled: true,
      builder: (BuildContext context) {
        final appLocalizations = AppLocalizations.of(context)!;

        final VideoBloc _videoBloc = VideoBloc(VideoRepoImpl());
        return CustomBottomSheetContent(
          outerPadding: EdgeInsets.zero,
          height: 120.h,
          widget: SizedBox(
            width: MediaQuery.of(context).size.width,
            child: Column(
              children: [
                GestureDetector(
                  onTap: () => !AuthService.isLoggedIn
                      ? showLoginPromptDialog(context)
                      : _videoBloc.add(DoFavEvent(id: id.toString())),
                  child: Row(
                    children: [
                      BlocProvider(
                        create: (context) => _videoBloc,
                        child: BlocConsumer<VideoBloc, VideoState>(
                          listenWhen: (pre, cur) {
                            return (cur is FavState);
                          },
                          listener: (context, state) {
                            if (state is FavState) {
                              context.pop();

                              if (state.result) {
                                favList[index] = true;
                                CustomSnackBar(
                                        context: context,
                                        message:
                                            appLocalizations.addedToFavorites)
                                    .showSuccess();
                              } else {
                                favList[index] = false;
                                CustomSnackBar(
                                        context: context,
                                        message: appLocalizations
                                            .removedFromFavorites)
                                    .showSuccess();
                              }
                              _bloc.add(GetAllTrendingVideo());
                            }
                          },
                          buildWhen: (pre, cur) {
                            return (cur is FavState);
                          },
                          builder: (context, state) {
                            if (state is FavState) {
                              return CustomSvgIcons(
                                icon: favList[index]
                                    ? SvgIcons.favIcon
                                    : SvgIcons.heartIcon,
                                color: theme
                                    .extension<CustomColors>()!
                                    .grayColors
                                    .secondColor,
                              );
                            }
                            return CustomSvgIcons(
                              icon: isFav
                                  ? SvgIcons.favFilledIcon
                                  : SvgIcons.favIcon,
                              color: theme
                                  .extension<CustomColors>()!
                                  .grayColors
                                  .secondColor,
                            );
                          },
                        ),
                      ),
                      10.wGap,
                      TextWidget(
                        textContent: isFav
                            ? appLocalizations.removeFromFav
                            : appLocalizations.addToFav,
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
                      onTap: () async {
                        ShareResult result;
                        if (canShare) {
                          canShare = false;

                          result = await Share.share(
                              appLocalizations.videoShareTemplates);

                          if (result.status == ShareResultStatus.dismissed ||
                              result.status == ShareResultStatus.success) {
                            canShare = true;
                          }
                        }
                      },
                      icon: SvgIcons.shareIcon,
                      color: theme
                          .extension<CustomColors>()!
                          .grayColors
                          .secondColor,
                    ),
                    10.wGap,
                    TextWidget(
                      textContent: appLocalizations.share,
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
