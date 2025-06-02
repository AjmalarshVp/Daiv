import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_colors.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/module/media/presentation/screens/videos/domain/video_repo_impl.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/bloc/video_bloc.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/widgets/recent_video_widget.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/widgets/trending_video_widget.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/widgets/vedio_category.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_bottom_sheet.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class VideoLandingPage extends StatefulWidget {
  const VideoLandingPage({super.key});

  @override
  State<VideoLandingPage> createState() => _VideoLandingPageState();
}

class _VideoLandingPageState extends State<VideoLandingPage> {
  late VideoBloc _bloc;
  bool canShare = true;

  @override
  void initState() {
    _bloc = VideoBloc(VideoRepoImpl())..add(GetAllCategory());
    _bloc.add(GetAllRecentVideo());
    _bloc.add(GetAllTrendingVideo());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appLocalizations = AppLocalizations.of(context)!;

    final style = theme.extension<TextStyleThemeExtension>()!;
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: appLocalizations.videos,
        searchIcon: true,
        notificationIcon: true,
        favIcon: true,
      ),
      body: SafeArea(
        child: BlocProvider(
          create: (context) => _bloc,
          child: SingleChildScrollView(
            child: Column(
              children: [
                24.hGap,
                BlocBuilder<VideoBloc, VideoState>(
                  buildWhen: (pre, cur) {
                    return (cur is RecentVideosState);
                  },
                  builder: (context, state) {
                    if (state is RecentVideosState) {
                      if (state.model.isEmpty) {
                        return const SizedBox.shrink();
                      }
                      return RecentVideoWidget(
                        categoryName: appLocalizations.continueWatching,
                        data: state.model,
                        onPressedThreeDot: (index) => !AuthService.isLoggedIn
                            ? showLoginPromptDialog(context)
                            : videoBottomSheet(context, context,
                                index.favourite, index.videoId,
                                isRecentlyPlayed: true),
                        onPop: () {
                          _bloc.add(GetAllCategory());
                          _bloc.add(GetAllTrendingVideo());
                          _bloc.add(GetAllRecentVideo());
                        },
                      );
                    } else {
                      return const SizedBox.shrink();
                    }
                  },
                ),
                24.hGap,
                BlocBuilder<VideoBloc, VideoState>(
                  buildWhen: (pre, cur) {
                    return (cur is TrendingVideosState);
                  },
                  builder: (context, state) {
                    if (state is TrendingVideosState) {
                      if (state.model.isEmpty) {
                        return const SizedBox.shrink();
                      }
                      return TrendingVideoWidget(
                        showMore: true,
                        categoryName: appLocalizations.trendingVideos,
                        data: state.model,
                        onPressedThreeDot: (index) => !AuthService.isLoggedIn
                            ? showLoginPromptDialog(context)
                            : videoBottomSheet(
                                context, context, index.favourite, index.id,
                                isTrending: true),
                        onPop: () {
                          _bloc.add(GetAllCategory());
                          _bloc.add(GetAllTrendingVideo());
                          _bloc.add(GetAllRecentVideo());
                        },
                      );
                    } else {
                      return const SizedBox.shrink();
                    }
                  },
                ),
                24.hGap,
                BlocBuilder<VideoBloc, VideoState>(
                  buildWhen: (pre, cur) {
                    return (cur is AllCategoryState);
                  },
                  builder: (context, state) {
                    if (state is AllCategoryState) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children:
                            List.generate(state.categoryModel.length, (index) {
                          return VideoCategory(
                            showMore: true,
                            categoryName: state.categoryModel[index].name,
                            id: state.categoryModel[index].id,
                            onPop: () {
                              _bloc.add(GetAllCategory());
                              _bloc.add(GetAllTrendingVideo());
                              _bloc.add(GetAllRecentVideo());
                            },
                            onPressedThreeDot: (index, blocCtx, categoryId) =>
                                !AuthService.isLoggedIn
                                    ? showLoginPromptDialog(context)
                                    : videoBottomSheet(context, blocCtx,
                                        index.favourite, index.id,
                                        isAll: true, categoryId: categoryId),
                          );
                        }),
                      );
                    } else {
                      return const SizedBox.shrink();
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void videoBottomSheet(
    BuildContext ctx,
    BuildContext blocCtx,
    bool isFav,
    int id, {
    bool isTrending = false,
    bool isRecentlyPlayed = false,
    bool isAll = false,
    int categoryId = -1,
  }) {
    final theme = Theme.of(context);

    showModalBottomSheet(
      backgroundColor: theme.cardColor,
      elevation: 0,
      context: ctx,
      isScrollControlled: true,
      builder: (BuildContext context) {
        final appLocalizations = AppLocalizations.of(context)!;

        return BlocProvider.value(
          value: _bloc,
          child: BlocListener<VideoBloc, VideoState>(
            listener: (context, state) {
              if (state is FavState) {
                if (state.result) {
                  CustomSnackBar(
                          context: context,
                          message: appLocalizations.addedToFavorites)
                      .showSuccess();
                } else {
                  CustomSnackBar(
                          context: context,
                          message: appLocalizations.removedFromFavorites)
                      .showSuccess();
                }
                if (isAll) {
                  BlocProvider.of<VideoBloc>(blocCtx)
                      .add(GetCategoryVideo(id: categoryId.toString()));
                  _bloc.add(GetAllCategory());
                }
                if (isRecentlyPlayed) {
                  _bloc.add(GetAllRecentVideo());
                }
                if (isTrending) {
                  _bloc.add(GetAllTrendingVideo());
                }
              } else {
                context.pop();
              }
            },
            child: CustomBottomSheetContent(
              outerPadding: EdgeInsets.zero,
              height: 120.h,
              widget: SizedBox(
                width: MediaQuery.of(context).size.width,
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: !AuthService.isLoggedIn
                          ? () => showLoginPromptDialog(context)
                          : () {
                              _bloc.add(DoFavEvent(id: id.toString()));
                            },
                      child: Row(
                        children: [
                          CustomSvgIcons(
                            icon: isFav
                                ? SvgIcons.favFilledIcon
                                : SvgIcons.favIcon,
                          ),
                          10.wGap,
                          TextWidget(
                            textContent: isFav
                                ? appLocalizations.removedFromFavorites
                                : appLocalizations.addedToFavorites,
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
                    GestureDetector(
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
                      child: Row(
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
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
