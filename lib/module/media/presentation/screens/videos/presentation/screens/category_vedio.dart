import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_colors.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/module/media/presentation/screens/videos/domain/video_repo_impl.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/arguments/category_video_argu.dart';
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
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CategoryVideo extends StatefulWidget {
  const CategoryVideo({super.key, required this.argument});

  final CategoryVideoArgument argument;

  @override
  State<CategoryVideo> createState() => _CategoryVideoState();
}

class _CategoryVideoState extends State<CategoryVideo> {
  late VideoBloc _bloc;
  bool canShare = true;

  @override
  void initState() {
    _bloc = VideoBloc(VideoRepoImpl())
      ..add(GetCategoryVideo(id: widget.argument.id.toString()));
    super.initState();
  }

  String formatSecondsToTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;

    String formattedMinutes = minutes.toString().padLeft(2, '0');
    String formattedSeconds = remainingSeconds.toString().padLeft(2, '0');

    return "$formattedMinutes:$formattedSeconds";
  }

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        onBackPressed: () {
          context.pop();
        },
        title: widget.argument.name,
        titleStyle: style.bold16?.copyWith(
          fontFamily: "CabinetGrotesk",
          fontWeight: FontWeight.w500,
        ),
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
              builder: (context, state) {
                if (state is CategoryVideos) {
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
                          itemCount: state.model.length,
                          itemBuilder: (_, index) {
                            return GestureDetector(
                              onTap: () {
                                context.push(
                                  Routes.videoPlayerScreen,
                                  extra: VideoArguments(
                                    url: state.model[index].videoUrl,
                                    title: state.model[index].title,
                                    isFav: state.model[index].favourite,
                                    id: state.model[index].id,
                                    desc: state.model[index].description,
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
                                            state.model[index].thumbNailUrl,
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
                                          textContent: formatSecondsToTime(state
                                              .model[index].durationInSecs),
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
                                                state.model[index].title,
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
                                            textContent:
                                                state.model[index].description,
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
                                          state.model[index].favourite,
                                          state.model[index].id),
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
                                CustomSnackBar(
                                        context: context,
                                        message:
                                            appLocalizations.addedToFavorites)
                                    .showSuccess();
                              } else {
                                CustomSnackBar(
                                        context: context,
                                        message: appLocalizations
                                            .removedFromFavorites)
                                    .showSuccess();
                              }
                              _bloc.add(GetCategoryVideo(
                                  id: widget.argument.id.toString()));
                            }
                          },
                          buildWhen: (pre, cur) {
                            return (cur is FavState);
                          },
                          builder: (context, state) {
                            if (state is FavState) {
                              return CustomSvgIcons(
                                icon: state.result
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
