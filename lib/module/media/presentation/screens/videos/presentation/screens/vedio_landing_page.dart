import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_colors.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/module/home_screen/presentation/screen/home_screen.dart';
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
  final ScrollController _scrollController = ScrollController();
  bool isSearchBarPinned = false;
  @override
  void initState() {
    _bloc = VideoBloc(VideoRepoImpl())..add(GetAllCategory())
   ..add(GetAllRecentVideo())
    ..add(GetAllTrendingVideo());

    super.initState();
    // _scrollController.addListener(() {
    //   if (_scrollController.offset > 60 && !isSearchBarPinned) {
    //     setState(() => isSearchBarPinned = true);
    //   } else if (_scrollController.offset <= 60 && isSearchBarPinned) {
    //     setState(() => isSearchBarPinned = false);
    //   }
    //   // else {
    //   //   setState(() => isSearchBarPinned = false);
    //   // }
    // });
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
        titleStyle: style.bold16?.copyWith(
          fontFamily: "CabinetGrotesk",
          fontWeight: FontWeight.w500,
        ),
        searchIcon: false,
        notificationIcon: true,
        favIcon: true,
      ),
      body: SafeArea(
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            // SliverToBoxAdapter(
            //     child: GreetingHeader(
            //       userName: "....",
            //       isLoading: true,
            //       panchangData: widget.panchangData,
            //       showCalender: true,
            //     )
            //   // BlocBuilder<ProfileBloc, ProfileState>(
            //   //   builder: (context, state) {
            //   //     final name = state is UserProfileLoadedState
            //   //         ? state.userProfile.fullName
            //   //         : "User";
            //   //     return GreetingHeader(userName: name);
            //   //   },
            //   // ),
            // ),
            SliverPersistentHeader(
              pinned: true,
              delegate: SearchBarDelegate(isPinned: isSearchBarPinned),
            ),
            SliverToBoxAdapter(
              child: BlocProvider.value(
                value: _bloc,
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
                      6.hGap,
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

                              // List.generate(state.categoryModel.length, (index) {
                              //   print("state.categoryModel.length: "+state.categoryModel.length.t)
                              // return  TextWidget(tStyle: TextStyle(color: Colors.black),textContent: state.categoryModel[index].name,);
                              //   // return VideoCategory(
                              //   //   showMore: true,
                              //   //   categoryName: state.categoryModel[index].name,
                              //   //   id: state.categoryModel[index].id,
                              //   //   onPop: () {
                              //   //     _bloc.add(GetAllCategory());
                              //   //     _bloc.add(GetAllTrendingVideo());
                              //   //     _bloc.add(GetAllRecentVideo());
                              //   //   },
                              //   //   onPressedThreeDot: (index, blocCtx, categoryId) =>
                              //   //   !AuthService.isLoggedIn
                              //   //       ? showLoginPromptDialog(context)
                              //   //       : videoBottomSheet(context, blocCtx,
                              //   //       index.favourite, index.id,
                              //   //       isAll: true, categoryId: categoryId),
                              //   // );
                              // }),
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
              // Stack(
              //   children: [
              //     // Image.asset(
              //     //   AssetsPath.signUpCover,
              //     //   fit: BoxFit.cover,
              //     //   width: double.maxFinite,
              //     //   height: size.height,
              //     // ),
              //     SafeArea(
              //       child: Padding(
              //         padding: const EdgeInsets.all(0.0),
              //         child: Column(
              //           children: [
              //             Container(
              //               alignment: Alignment.center,
              //               decoration: BoxDecoration(
              //                 color: Colors.white54,
              //                 borderRadius: BorderRadius.circular(10),
              //               ),
              //               // padding: const EdgeInsets.all(3),
              //               // child: TabBar(
              //               //   tabAlignment: TabAlignment.fill,
              //               //   controller: _tabController,
              //               //   dividerColor: const Color(0xffF7F7F7).withOpacity(0.02),
              //               //   labelColor: theme.primaryColor,
              //               //   labelStyle:
              //               //       theme.extension<TextStyleThemeExtension>()!.bold14,
              //               //   unselectedLabelStyle: theme
              //               //       .extension<TextStyleThemeExtension>()!
              //               //       .bold14
              //               //       ?.copyWith(color: const Color(0xFF8D8E9F)),
              //               //   unselectedLabelColor: theme
              //               //       .extension<BottomNavigationBarThemeData>()
              //               //       ?.unselectedItemColor,
              //               //   indicatorWeight: 0,
              //               //   indicator: BoxDecoration(
              //               //     border: Border.all(color: const Color(0xffF7F7F7)),
              //               //     borderRadius: BorderRadius.circular(10),
              //               //     color: Colors.white,
              //               //     boxShadow: [
              //               //       BoxShadow(
              //               //         color: const Color(0xFF000000).withOpacity(0.14),
              //               //         blurRadius: 3,
              //               //         spreadRadius: 1,
              //               //         offset: const Offset(0, 5),
              //               //       ),
              //               //     ],
              //               //   ),
              //               //   indicatorSize: TabBarIndicatorSize.tab,
              //               //   indicatorColor: Colors.grey,
              //               //   indicatorPadding: EdgeInsets.zero,
              //               //   padding: EdgeInsets.zero,
              //               //   labelPadding: EdgeInsets.zero,
              //               //   onTap: (index) {
              //               //     if (index == 1) {
              //               //       // Check if the second tab is selected
              //               //       final date =
              //               //           selectedDate; // Ensure this is available in the scope
              //               //       print("Fetching Panchang data for date: $date");
              //               //
              //               //       // Dispatch event to AstroBloc for fetching Panchang data
              //               //       _bloc.add(FetchAstroPanchangEvent(date));
              //               //     }
              //               //   },
              //               //   tabs: List.generate(
              //               //     tabs.length,
              //               //     (index) => Tab(
              //               //       text: tabs[index],
              //               //     ),
              //               //   ),
              //               // ),
              //             ),
              //             // 10.hGap,
              //             // if (state is AstroPanchangLoadedState ||
              //             //     state is AstroPredictionLoadedState)
              //             const Expanded(
              //               child: HeroScopeWidgets(),
              //               // TabBarView(
              //               //   controller: _tabController,
              //               //   children: const [
              //               //
              //               //    PanchangWidget(),
              //               // CalenderWidget()
              //               //   ],
              //               // ),
              //             )
              //             // else
              //             //   const CircularProgressIndicator(),
              //           ],
              //         ),
              //       ),
              //     ),
              //   ],
              // ),
            ),
          ],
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
                            color: theme
                                .extension<CustomColors>()!
                                .grayColors
                                .secondColor,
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