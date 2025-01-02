import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_colors.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/media/presentation/screens/videos/domain/video_repo_impl.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/bloc/video_bloc.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/widgets/recent_video_widget.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/widgets/trending_video_widget.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/widgets/vedio_category.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_bottom_sheet.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

class VideoLandingPage extends StatefulWidget {
  const VideoLandingPage({super.key});

  @override
  State<VideoLandingPage> createState() => _VideoLandingPageState();
}

class _VideoLandingPageState extends State<VideoLandingPage> {
  late VideoBloc _bloc;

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
    final style = theme.extension<TextStyleThemeExtension>()!;
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        onBackPressed: () {
          context.pop();
        },
        title: 'Videos',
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
            onTap: () => context.push(Routes.savedItemsScreen),
            icon: SvgIcons.heartIcon,
            color: const Color(0xff67687C),
          ),
          15.wGap,
        ],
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
                        categoryName: 'Continue Watching',
                        data: state.model,
                        onPressedThreeDot: (index) => _showCustomBottomSheet(
                          context,
                          context,
                          false,
                          index.videoId,
                        ),
                        onPop: () => _bloc.add(GetAllRecentVideo()),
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
                        categoryName: 'Trending Videos',
                        data: state.model,
                        onPressedThreeDot: (index) => _showCustomBottomSheet(
                          context,
                          context,
                          index.favourite,
                          index.id,
                        ),
                        onPop: () => _bloc.add(GetAllRecentVideo()),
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
                            onPop: () => _bloc.add(GetAllRecentVideo()),
                            onPressedThreeDot: (index) =>
                                _showCustomBottomSheet(
                              context,
                              context,
                              index.favourite,
                              index.id,
                            ),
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

  void _showCustomBottomSheet(
    BuildContext ctx,
    BuildContext blocCtx,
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
        return CustomBottomSheetContent(
          outerPadding: EdgeInsets.zero,
          height: 120.h,
          widget: SizedBox(
            width: MediaQuery.of(context).size.width,
            child: Column(
              children: [
                GestureDetector(
                  onTap: () => _bloc.add(DoFavEvent(id: id.toString())),
                  child: Row(
                    children: [
                      BlocProvider.value(
                        value: blocCtx.read<VideoBloc>(),
                        child: BlocBuilder<VideoBloc, VideoState>(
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
                GestureDetector(
                  onTap: () async {
                    Share.share('_');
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
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
