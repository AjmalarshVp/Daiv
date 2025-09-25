import 'dart:async';

import 'package:daiv/common_import.dart';
import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/module/astro/data/models/astro_panchang_model.dart';
import 'package:daiv/module/home_clip_screen/domain/home_clip_repository.dart';
import 'package:daiv/module/home_clip_screen/presentation/bloc/home_clip_bloc.dart';
import 'package:daiv/module/home_screen/data/banner_model.dart';
import 'package:daiv/module/home_screen/data/home_screen_reel.dart';
import 'package:daiv/module/home_screen/presentation/bloc/home_bloc.dart';
import 'package:daiv/module/home_screen/presentation/widgets/bottom_banner.dart';
import 'package:daiv/module/home_screen/presentation/widgets/create_temple.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/explore_temple_model.dart';
import 'package:daiv/module/seva/presentation/widgets/seva_category_widget.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/enums.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:daiv/utils/size_util.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_carousel_widget/flutter_carousel_widget.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';
import 'package:video_thumbnail/video_thumbnail.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../../../utils/constants/routes_name.dart';
import '../../../../widget/screen_card_shimmer.dart';
import '../../../../widget/video_card_shimmer.dart';
import '../../../authentication/presentation/bloc/auth_bloc.dart';
import '../../../home_clip_screen/presentation/screen/home_clip_screen.dart';
import '../../../media/presentation/widgets/daily_devotion_card.dart';
import '../../../seva/presentation/args/ecplore_temple_by_id.dart';
import '../../../seva/presentation/widgets/temple_explore_widget.dart';
import '../../../store/products/presentation/screens/arguments/product_and_category_screen_args.dart';
import '../../domain/home_repository.dart';
import '../widgets/daily_dive.dart';
import '../widgets/greeting_header.dart';
import '../widgets/home_category_widgets.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:daiv/module/home_screen/presentation/widgets/ganesh_puja_card.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    this.needBack = false,
    required this.banner,
    required this.isLoadingBanner,
    required this.exploreTemple,
    required this.sevaLoading,
    required this.panchangData,
    required this.isPanchnagDataLoading,
  });

  final bool needBack;
  final List<HomeBanner> banner;
  final bool isLoadingBanner;
  final TempleExploreModel? exploreTemple;
  final bool sevaLoading;
  final AstroPanchang? panchangData;
  final bool isPanchnagDataLoading;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isSearchBarPinned = false;
  TempleExploreModel? exploreTemples;
  late SevaBloc sevaBloc;
  late HomeClipBloc homeClipBloc;
  List<HomeScreeReelData> reelsData = [];
  bool isReelsLoading = true;

  @override
  void initState() {
    exploreTemples = widget.exploreTemple;
    homeClipBloc = HomeClipBloc(HomeClipRepository())..add(GetHomeScreenClip());
    _scrollController.addListener(() {
      if (_scrollController.offset > 60 && !isSearchBarPinned) {
        setState(() => isSearchBarPinned = true);
      } else if (_scrollController.offset <= 60 && isSearchBarPinned) {
        setState(() => isSearchBarPinned = false);
      }

      // else {
      //   setState(() => isSearchBarPinned = false);
      // }
    });
    sevaBloc = SevaBlocSingleton.instance.value;

    super.initState();
  }

  final double screenWidth = SizeUtil.mediaQuery.size.width;
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<int> index = ValueNotifier(0);
  String userName = '';
  String profileImage = '';
  int _currentBannerIndex = 0;
  bool isSevaLoading = true;
  final SecureStorage prefs = SecureStorage();

  Future<void> _launchUrl(Uri url) async {
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  storeIsTempleOnboard() async {
    await prefs.write(
        key: SecureStorageEnum.isTempleOnboard.name, value: "true");
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final appLocalization = AppLocalizations.of(context)!;
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(
          value: sevaBloc,
        ),
        BlocProvider(
            create: (context) => HomeBloc(HomeRepository())
              ..add(GetCreateDaivMandirBannerEvent())),
        BlocProvider(create: (context) => homeClipBloc),
      ],
      child: BlocListener<HomeBloc, HomeState>(
        listener: (context, state) {
          if (state is CreateYourDaivMandirState) {
            final resp = state.madir;
            if (resp.dietyBannerUrl == null) {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (_) => const CreateMandirBottomSheet(),
              );
            }
          }
        },
        child: BlocListener<SevaBloc, SevaState>(
          listener: (context, state) {
            if (state is ExploreTempleDataFetchedState) {
              // isSevaLoading = false;
              // exploreTemples = null;
              exploreTemples = state.templeExplores;

              print(".............ststeajmal");
            }
            if (state is AllDeitiesFetchedState) {
              // allDeityResponse = null;
              // allDeityResponse = state.allDeities;
            }

            // findLanguage();
          },
          child: BlocListener<HomeClipBloc, HomeClipState>(
            listener: (context, state) {
              if (state is GetHomeScreenReelsState) {
                isReelsLoading = false;
                reelsData = state.data;
              }
            },
            child: CustomScaffold(
              body: SafeArea(
                child: CustomScrollView(
                  controller: _scrollController,
                  slivers: [
                    SliverToBoxAdapter(
                        child: GreetingHeader(
                      userName: "....",
                      panchangData: widget.panchangData,
                      isLoading: widget.isPanchnagDataLoading,
                      isGreeting: true,
                    )
                        // BlocBuilder<ProfileBloc, ProfileState>(
                        //   builder: (context, state) {
                        //     final name = state is UserProfileLoadedState
                        //         ? state.userProfile.fullName
                        //         : "User";
                        //     return GreetingHeader(userName: name);
                        //   },
                        // ),
                        ),
                    SliverPersistentHeader(
                      pinned: true,
                      delegate: SearchBarDelegate(isPinned: isSearchBarPinned),
                    ),
                    SliverToBoxAdapter(
                      child: Column(
                        children: [
                          10.hGap,
                          widget.isLoadingBanner
                              ? SizedBox(
                                  height:
                                      MediaQuery.of(context).size.height * 0.2,
                                  child: Center(
                                      child: CircularProgressIndicator(
                                    color: Theme.of(context).primaryColor,
                                  )),
                                )
                              : widget.banner.isNotEmpty
                                  ? Padding(
                                      padding: EdgeInsets.only(
                                          right: 10.w, left: 10.w, bottom: 5.h),
                                      child: FlutterCarousel.builder(
                                        itemCount: widget.banner.length,
                                        itemBuilder: (BuildContext context,
                                            int itemIndex, int pageViewIndex) {
                                          return GestureDetector(
                                            onTap: widget.banner[itemIndex]
                                                            .redirectUrl !=
                                                        null &&
                                                    widget.banner[itemIndex]
                                                        .redirectUrl!.isNotEmpty
                                                ? () {
                                                    final Uri _url = Uri.parse(
                                                        widget.banner[itemIndex]
                                                                .redirectUrl ??
                                                            "");
                                                    _launchUrl(_url);
                                                  }
                                                : () {},
                                            child: Padding(
                                              padding: EdgeInsets.all(4.0.w),
                                              child: Container(
                                                height: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.2,
                                                decoration: BoxDecoration(
                                                    // color: Colors.red,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            15),
                                                    image: DecorationImage(
                                                        image: NetworkImage(
                                                          widget
                                                                  .banner[
                                                                      itemIndex]
                                                                  .bannerUrl ??
                                                              "",
                                                        ),
                                                        fit: BoxFit.fill)),
                                              ),
                                            ),
                                          );
                                        },
                                        options: FlutterCarouselOptions(
                                          onPageChanged: (index, reason) {
                                            setState(() {
                                              _currentBannerIndex = index;
                                            });
                                          },
                                          showIndicator: false,
                                          autoPlay: true,
                                          viewportFraction: 1,
                                          floatingIndicator: false,
                                          // showIndicator: false,
                                          indicatorMargin: 10,
                                          height: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.178,
                                          slideIndicator:
                                              CircularSlideIndicator(
                                            slideIndicatorOptions:
                                                SlideIndicatorOptions(
                                              indicatorRadius: 4,
                                              itemSpacing: 13,
                                              currentIndicatorColor:
                                                  Theme.of(context)
                                                      .primaryColor,
                                              indicatorBackgroundColor:
                                                  Theme.of(context)
                                                      .primaryColor
                                                      .withOpacity(0.5),
                                              enableAnimation: true,
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                  : const SizedBox(),
                          SizedBox(
                            height: 15.h,
                            child: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(
                                  widget.banner.length,
                                  (index) => AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 4),
                                    width: _currentBannerIndex == index ? 9 : 6,
                                    height:
                                        _currentBannerIndex == index ? 9 : 6,
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: _currentBannerIndex == index
                                            ? Color(0xffAE6F29)
                                            : Colors.grey.shade500),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 15,
                              right: 10,
                            ),
                            child: CommonSeeMoreListTile(
                              txt: "Discover Sevas",
                              // appLocalization.exploreTemple,
                              seeMoreText: appLocalization.showMore,
                              isSeeMore: false,
                              onTap: () {},
                            ),
                          ),
                          isReelsLoading
                              ? const CircularProgressIndicator()
                              : ClipsRailWidget(
                                  data: reelsData,
                                  homeClipBloc: homeClipBloc,
                                ),

                          // Column(
                          //   crossAxisAlignment: CrossAxisAlignment.start,
                          //   children: [
                          //     Padding(
                          //       padding: EdgeInsets.only(
                          //         right: 1.w,
                          //         left: 15.w,
                          //       ),
                          //       child: Row(
                          //         mainAxisAlignment:
                          //             MainAxisAlignment.spaceBetween,
                          //         children: [
                          //           Column(
                          //             mainAxisAlignment: MainAxisAlignment.end,
                          //             children: [
                          //               _buildGradientBorderImage(context,
                          //                   imagePath: AssetsPath.category1,
                          //                   onTap: () => !AuthService.isLoggedIn
                          //                       ? showLoginPromptDialog(context)
                          //                       : context
                          //                           .push(
                          //                               Routes
                          //                                   .allExploreTempleScreen,
                          //                               extra: ExploreTempleById(
                          //                                   id: null, type: null))
                          //                           .then(
                          //                             (value) => sevaBloc.add(
                          //                                 GetAllExploreTempleEvent()),
                          //                           )),
                          //               Padding(
                          //                 padding:
                          //                     const EdgeInsets.only(right: 20),
                          //                 child: TextWidget(
                          //                   textContent: appLocalization.seva,
                          //                   tStyle: const TextStyle(
                          //                     fontSize: 12,
                          //                     fontWeight: FontWeight.w500,
                          //                     fontFamily: 'Cabinet Grotesk',
                          //                   ),
                          //                 ),
                          //               ),
                          //             ],
                          //           ),
                          //           Column(
                          //             mainAxisAlignment: MainAxisAlignment.end,
                          //             children: [
                          //               _buildGradientBorderImage(context,
                          //                   imagePath: AssetsPath.category2,
                          //                   onTap: () => !AuthService.isLoggedIn
                          //                       ? showLoginPromptDialog(context)
                          //                       : context.push(
                          //                           Routes
                          //                               .productsAndCategoryScreen,
                          //                           extra:
                          //                               ProductsCategoryScreenArgs(
                          //                                   context: context))),
                          //               Padding(
                          //                 padding:
                          //                     const EdgeInsets.only(right: 20),
                          //                 child: TextWidget(
                          //                   textContent: appLocalization.samagri,
                          //                   tStyle: const TextStyle(
                          //                     fontSize: 12,
                          //                     fontWeight: FontWeight.w500,
                          //                     fontFamily: 'Cabinet Grotesk',
                          //                   ),
                          //                 ),
                          //               ),
                          //             ],
                          //           ),
                          //           Column(
                          //             mainAxisAlignment: MainAxisAlignment.end,
                          //             children: [
                          //               _buildGradientBorderImage(context,
                          //                   imagePath: AssetsPath.category3,
                          //                   onTap: () => !AuthService.isLoggedIn
                          //                       ? showLoginPromptDialog(context)
                          //                       : context.push(
                          //                           Routes.pujariLandingScreen)),
                          //               Padding(
                          //                 padding:
                          //                     const EdgeInsets.only(right: 20),
                          //                 child: TextWidget(
                          //                   textContent: appLocalization.purohith,
                          //                   tStyle: const TextStyle(
                          //                     fontSize: 12,
                          //                     fontWeight: FontWeight.w500,
                          //                     fontFamily: 'Cabinet Grotesk',
                          //                   ),
                          //                 ),
                          //               ),
                          //             ],
                          //           ),
                          //           GestureDetector(
                          //             onTap: () => !AuthService.isLoggedIn
                          //                 ? showLoginPromptDialog(context)
                          //                 : context.push(Routes.gameLandingPage),
                          //             child: Column(
                          //               mainAxisAlignment: MainAxisAlignment.end,
                          //               children: [
                          //                 _buildGradientBorderImage(context,
                          //                     imagePath: AssetsPath.category4,
                          //                     isShowLine: false,
                          //                     onTap: () => !AuthService.isLoggedIn
                          //                         ? showLoginPromptDialog(context)
                          //                         : context.push(
                          //                             Routes.gameLandingPage)),
                          //                 Padding(
                          //                   padding:
                          //                       const EdgeInsets.only(right: 20),
                          //                   child: TextWidget(
                          //                     textContent: appLocalization.games,
                          //                     tStyle: const TextStyle(
                          //                       fontSize: 12,
                          //                       fontWeight: FontWeight.w500,
                          //                       fontFamily: 'Cabinet Grotesk',
                          //                     ),
                          //                   ),
                          //                 ),
                          //               ],
                          //             ),
                          //           ),
                          //         ],
                          //       ),
                          //     ),
                          //     // 25.hGap,
                          //     // Padding(
                          //     //   padding: EdgeInsets.symmetric(horizontal: 17.w),
                          //     //   child: CommonSeeMoreListTile(
                          //     //     txt: "Discover & Book Sevas",
                          //     //     // appLocalization.exploreTemple,
                          //     //     seeMoreText: appLocalization.showMore,
                          //     //     isSeeMore: false,
                          //     //     onTap: () {
                          //     //       // context.push(
                          //     //       //   Routes.allExploreTempleScreen,
                          //     //       //   extra: exploreTemples,
                          //     //       // );
                          //     //     },
                          //     //   ),
                          //     // ),
                          //     // 10.hGap,
                          //     // widget.sevaLoading
                          //     //     ? SizedBox(
                          //     //         height: size.height * 0.32,
                          //     //         child: Center(
                          //     //             child: CircularProgressIndicator(
                          //     //           color: Theme.of(context).primaryColor,
                          //     //         )))
                          //     //     : SizedBox(
                          //     //         height: size.height * 0.315,
                          //     //         child: widget.exploreTemple != null &&
                          //     //                 widget.exploreTemple!.content
                          //     //                     .isNotEmpty
                          //     //             ? Padding(
                          //     //                 padding: EdgeInsets.only(
                          //     //                     left: 18.w, top: 10.h),
                          //     //                 child: BlocBuilder<SevaBloc,
                          //     //                     SevaState>(
                          //     //                   builder: (context, state) {
                          //     //                     return TempleExploreWidget(
                          //     //                       temples: widget
                          //     //                           .exploreTemple!.content,
                          //     //                       exploreTemples:
                          //     //                           widget.exploreTemple!,
                          //     //                       // onFavTap: () {},
                          //     //                     );
                          //     //                   },
                          //     //                 ),
                          //     //               )
                          //     //             : const Center(
                          //     //                 child: Text("No Data Found")),
                          //     //       )
                          //   ],
                          // ),
                          // else
                          // const Center(child: CircularProgressIndicator()),
                          // const SpinnerWidget(),
                          // HomeCategoryWidgets(),
                          // const DivineWidget(),

                          // const SizedBox(
                          //   height: 200,
                          //   child:
                          //
                          //
                          //
                          //   HorizontalVideoFeed(
                          //     videoUrls: [
                          //       "https://media.geeksforgeeks.org/wp-content/uploads/20210314115545/sample-video.mp4",
                          //       "https://media.geeksforgeeks.org/wp-content/uploads/20210314115545/sample-video.mp4",
                          //       "https://media.geeksforgeeks.org/wp-content/uploads/20210314115545/sample-video.mp4",
                          //       "https://media.geeksforgeeks.org/wp-content/uploads/20210314115545/sample-video.mp4",
                          //       "https://media.geeksforgeeks.org/wp-content/uploads/20210314115545/sample-video.mp4",
                          //       "https://media.geeksforgeeks.org/wp-content/uploads/20210314115545/sample-video.mp4",
                          //       "https://media.geeksforgeeks.org/wp-content/uploads/20210314115545/sample-video.mp4",
                          //       "https://media.geeksforgeeks.org/wp-content/uploads/20210314115545/sample-video.mp4",
                          //       "https://media.geeksforgeeks.org/wp-content/uploads/20210314115545/sample-video.mp4",
                          //       "https://media.geeksforgeeks.org/wp-content/uploads/20210314115545/sample-video.mp4",
                          //       "https://media.geeksforgeeks.org/wp-content/uploads/20210314115545/sample-video.mp4",
                          //       "https://media.geeksforgeeks.org/wp-content/uploads/20210314115545/sample-video.mp4",
                          //       "https://media.geeksforgeeks.org/wp-content/uploads/20210314115545/sample-video.mp4",
                          //     ],
                          //   ),
                          // ),

                          Padding(
                            padding: const EdgeInsets.only(
                              left: 15,
                              right: 10,
                            ),
                            child: CommonSeeMoreListTile(
                              txt: "Daily Divine Guidance",
                              // appLocalization.exploreTemple,
                              seeMoreText: appLocalization.showMore,
                              isSeeMore: false,
                              onTap: () {},
                            ),
                          ),
                          15.hGap,
                          Padding(
                            padding: EdgeInsets.only(right: 17.w, left: 17.w),
                            child: AstroDashboard(
                              items: [
                                DashboardItem(
                                    title: "Panchanga",
                                    description:
                                        "Your daily guide to cosmic timings and rituals!",
                                    iconPath: AssetsPath.calender_icon,
                                    bg: AssetsPath.daily_left_top,
                                    isTopIcon: false,
                                    isRightSide: false,
                                    onTap: () => context.push(
                                        Routes.panchangWidget,
                                        extra: widget.panchangData)),
                                DashboardItem(
                                  title: "Daiv Patra",
                                  description:
                                      "Reveal your destiny through ancient wisdom!",
                                  iconPath: AssetsPath.pathra_icon,
                                  bg: AssetsPath.daily_right_top,
                                  isTopIcon: false,
                                  isRightSide: true,
                                  onTap: () => !AuthService.isLoggedIn
                                      ? showLoginPromptDialog(context)
                                      : context.push(Routes.tarotCardScreen),
                                ),
                                DashboardItem(
                                  title: "Bhagya Chakra",
                                  description:
                                      "Spin the sacred wheel and uncover your future!",
                                  iconPath: AssetsPath.bhagya_Chakra_Icon,
                                  bg: AssetsPath.daily_left_bottom,
                                  isTopIcon: true,
                                  isRightSide: false,
                                  onTap: () => !AuthService.isLoggedIn
                                      ? showLoginPromptDialog(context)
                                      : context
                                          .push(Routes.bhagyaChakraLandingPage),
                                ),
                                DashboardItem(
                                  title: "Ask a Question",
                                  description:
                                      "Divine answers to life's biggest questions!",
                                  iconPath: AssetsPath.qustion_icon,
                                  bg: AssetsPath.daily_right_bottom,
                                  isTopIcon: true,
                                  isRightSide: true,
                                  onTap: () async {
                                    final Uri url = Uri.parse(
                                        'https://api.whatsapp.com/send?phone=918951264763');

                                    if (!await launchUrl(url)) {
                                      throw Exception('Could not launch $url');
                                    }
                                  },
                                ),
                              ],
                            ),
                          ),
                          const CreateTempleWidget(),
                          32.hGap,
                          const BottomBanner(),
                          // 50.hGap,
                          // const SpiritualServiceWidget()
                        ],
                      ),
                    )
                  ],
                ),
                        ),
                        const CreateTempleWidget(),

                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 17.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CommonSeeMoreListTile(
                                txt: "Book Puja",
                                isSeeMore: true,
                                onTap: () {
                                  context.push(Routes.pujaListingScreen);
                                },
                              ),
                            ],
                          ),
                        ),
                        10.hGap,
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: SizedBox(
                            height: 200,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: 4,
                              itemBuilder: (BuildContext context, int index) {
                                return GaneshPujaCard(
                                  title: "Ganesh Puja ${index + 1}",
                                  imageUrl:
                                  "https://tse1.mm.bing.net/th/id/OIP.nsWXDB_ItjIZSrCRzXxQTAHaEu?pid=Api&P=0&h=180",
                                );
                              },
                              separatorBuilder: (BuildContext context, int index) {
                                return const SizedBox(width: 10);
                              },
                            ),
                          ),
                        ),

                        30.hGap,
                        const BottomBanner(),
                        // 50.hGap,
                        // const SpiritualServiceWidget()
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGradientBorderImage(
    BuildContext context, {
    required String imagePath,
    VoidCallback? onTap,
    bool isShowLine = true,
  }) {
    Widget imageWidget = Image.asset(
      imagePath,
      fit: BoxFit.fill,
      height: 50,
      width: 50,
    );
    Widget content = Stack(
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 20),
          child: imageWidget,
        ),
        if (isShowLine)
          Positioned(
            top: 0,
            right: 0,

            bottom: 0,
            width: 1.0,
            // Thickness of the border
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFFFFF7EA),
                    Color(0xFFCD9738),
                    Color(0xFFFFF7EA),
                  ],
                  stops: [0.0, 0.5, 1.0],
                ),
              ),
            ),
          ),
      ],
    );

    return onTap != null
        ? GestureDetector(onTap: onTap, child: content)
        : content;
  }
}

// class _SearchBarDelegate extends SliverPersistentHeaderDelegate {
//   final bool isPinned;
//
//   _SearchBarDelegate({required this.isPinned});
//
//   @override
//   double get minExtent => 50;
//
//   @override
//   double get maxExtent => 75;
//
//   @override
//   Widget build(
//       BuildContext context, double shrinkOffset, bool overlapsContent) {
//     return SizedBox(
//       height: maxExtent,
//       child: GestureDetector(
//         onTap: () => context.push(Routes.globalSearchScreen),
//         child: Container(
//           color: isPinned ? Colors.white : Colors.transparent,
//           padding: const EdgeInsets.all(8.0),
//           child: Card(
//             elevation: 2,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 12),
//               child: Row(
//                 children: [
//                   CustomSvgIcons(icon: SvgIcons.searchIcon),
//                   const SizedBox(width: 10),
//                   const Text(
//                     "Search..",
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: Colors.black54,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   @override
//   bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
//       false;
// }

class SearchBarDelegate extends SliverPersistentHeaderDelegate {
  final bool isPinned;

  SearchBarDelegate({required this.isPinned});

  @override
  double get minExtent => 75;

  @override
  double get maxExtent => 75;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return GestureDetector(
      onTap: !AuthService.isLoggedIn
          ? () => showLoginPromptDialog(context)
          : () {
              context.push(Routes.globalSearchScreen);
            },
      child: Container(
        color: isPinned ? Colors.white : Colors.transparent,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 1),
            child: Card(
              child: GestureDetector(
                  onTap: !AuthService.isLoggedIn
                      ? () => showLoginPromptDialog(context)
                      : () {
                          context.push(Routes.globalSearchScreen);
                        },
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: 60,
                    decoration: BoxDecoration(
                        color: Colors.white10,
                        borderRadius: BorderRadius.circular(10)),
                    child: Row(
                      children: [
                        15.wGap,
                        CustomSvgIcons(icon: SvgIcons.searchIcon),
                        10.wGap,
                        const Text("Search..")
                      ],
                    ),
                  )),
            ),
          ),
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      false;
}

class CreateMandirBottomSheet extends StatelessWidget {
  const CreateMandirBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 92, right: 12, left: 12),
      child: Container(
        height: 90,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(
            colors: [Color(0xFF001F3F), Color(0xFF003366)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
        child: Stack(
          children: [
            GestureDetector(
              onTap: () {
                context.pop();
                context.push(Routes.templeScreen);
              },
              child: Row(
                children: [
                  const SizedBox(width: 16),
                  Image.asset(
                    AssetsPath.godlakshmi,
                    height: 100,
                    width: 100,
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Create your Daiv mandir',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Begin your day with prayer and blessings, anywhere.',
                          style: TextStyle(
                            color: Colors.yellowAccent,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                ],
              ),
            ),
            Positioned(
              top: 8,
              right: 12,
              child: GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: const CircleAvatar(
                  radius: 10,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.close, color: Colors.black, size: 15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class VerticalVideoFeed extends StatefulWidget {
  final List<String> videoUrls;

  const VerticalVideoFeed({super.key, required this.videoUrls});

  @override
  State<VerticalVideoFeed> createState() => _VerticalVideoFeedState();
}

class _VerticalVideoFeedState extends State<VerticalVideoFeed> {
  late PageController _pageController;
  final Map<int, VideoPlayerController> _controllers = {};
  final Map<int, bool> _favMap = {};
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();

    // Initialize all controllers
    for (int i = 0; i < widget.videoUrls.length; i++) {
      _favMap[i] = false;
      _controllers[i] =
          VideoPlayerController.networkUrl(Uri.parse(widget.videoUrls[i]))
            ..initialize().then((_) {
              setState(() {});
            })
            ..setVolume(0.0)
            ..setLooping(true); // loop video
    }

    // Play first video
    _controllers[0]?.play();
  }

  void _onPageChanged(int index) {
    // Pause previous video
    _controllers[_currentIndex]?.pause();

    // Play new video
    _controllers[index]?.play();

    // Preload next video
    if (index + 1 < widget.videoUrls.length) {
      _controllers[index + 1]?.initialize();
    }

    _currentIndex = index;
  }

  @override
  void dispose() {
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: _pageController,
      scrollDirection: Axis.horizontal,
      itemCount: widget.videoUrls.length,
      onPageChanged: _onPageChanged,
      itemBuilder: (context, index) {
        final controller = _controllers[index];
        return Stack(
          alignment: Alignment.topRight,
          children: [
            controller != null && controller.value.isInitialized
                ? SizedBox(
                    width: 200,
                    child: FittedBox(
                      fit: BoxFit.cover,
                      child: SizedBox(
                        width: controller.value.size.width,
                        height: controller.value.size.height,
                        child: VideoPlayer(controller),
                      ),
                    ),
                  )
                : Container(color: Colors.black12),
            Positioned(
              top: 40,
              right: 16,
              child: IconButton(
                icon: Icon(
                  _favMap[index]! ? Icons.favorite : Icons.favorite_border,
                  color: Colors.red,
                  size: 30,
                ),
                onPressed: () {
                  setState(() {
                    _favMap[index] = !_favMap[index]!;
                  });
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

// class YouTubeFeed extends StatefulWidget {
//   final List<String> videoUrls;
//
//   const YouTubeFeed({super.key, required this.videoUrls});
//
//   @override
//   State<YouTubeFeed> createState() => _YouTubeFeedState();
// }
//
// class _YouTubeFeedState extends State<YouTubeFeed> {
//   final Map<int, VideoPlayerController> _controllers = {};
//   final Map<int, bool> _favMap = {};
//   int _currentPlayingIndex = -1;
//
//   final double videoHeight = 250; // height of each video
//
//   @override
//   void initState() {
//     super.initState();
//     for (int i = 0; i < widget.videoUrls.length; i++) {
//       _favMap[i] = false;
//       _controllers[i] =
//           VideoPlayerController.networkUrl(Uri.parse(widget.videoUrls[i]))
//             ..initialize().then((_) {
//               setState(() {});
//             })
//             ..setVolume(0.0)
//             ..setLooping(false);
//     }
//   }
//
//   void _playVideo(int index) {
//     if (_currentPlayingIndex != index) {
//       if (_currentPlayingIndex != -1) {
//         _controllers[_currentPlayingIndex]?.pause();
//       }
//       _controllers[index]?.play();
//       _currentPlayingIndex = index;
//
//       // Preload next video
//       if (index + 1 < widget.videoUrls.length) {
//         _controllers[index + 1]?.initialize();
//       }
//     }
//   }
//
//   @override
//   void dispose() {
//     for (var controller in _controllers.values) {
//       controller.dispose();
//     }
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       itemCount: widget.videoUrls.length,
//       itemBuilder: (context, index) {
//         final controller = _controllers[index];
//         return VisibilityDetector(
//           key: Key('video-$index'),
//           onVisibilityChanged: (info) {
//             if (info.visibleFraction > 0.5) {
//               _playVideo(index);
//             } else {
//               controller?.pause();
//             }
//           },
//           child: Stack(
//             alignment: Alignment.topRight,
//             children: [
//               Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 8.0),
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(12),
//                   child: SizedBox(
//                     height: videoHeight,
//                     child: controller != null && controller.value.isInitialized
//                         ? FittedBox(
//                             fit: BoxFit.cover,
//                             child: SizedBox(
//                               width: controller.value.size.width,
//                               height: controller.value.size.height,
//                               child: VideoPlayer(controller),
//                             ),
//                           )
//                         : Container(
//                             color: Colors.black12,
//                           ),
//                   ),
//                 ),
//               ),
//               Positioned(
//                 top: 8,
//                 right: 8,
//                 child: IconButton(
//                   icon: Icon(
//                     _favMap[index]! ? Icons.favorite : Icons.favorite_border,
//                     color: Colors.red,
//                   ),
//                   onPressed: () {
//                     setState(() {
//                       _favMap[index] = !_favMap[index]!;
//                     });
//                   },
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

// class LazyLoadHorizontalVideos extends StatefulWidget {
//   final List<String> videoUrls;
//
//   const LazyLoadHorizontalVideos({super.key, required this.videoUrls});
//
//   @override
//   State<LazyLoadHorizontalVideos> createState() =>
//       _LazyLoadHorizontalVideosState();
// }
//
// class _LazyLoadHorizontalVideosState extends State<LazyLoadHorizontalVideos> {
//   late PageController _pageController;
//   VideoPlayerController? _currentController;
//   VideoPlayerController? _nextController;
//   int _currentIndex = 0;
//   List<bool> favList = [];
//   final double videoHeight = 200; // fixed video height
//
//   @override
//   void initState() {
//     super.initState();
//     _pageController = PageController(viewportFraction: 0.33, initialPage: 0);
//     favList = List.generate(widget.videoUrls.length, (_) => false);
//     _loadAndPlayVideo(_currentIndex);
//     _preloadNextVideo(_currentIndex + 1);
//   }
//
//   Future<void> _loadAndPlayVideo(int index) async {
//     _currentController?.pause();
//     _currentController?.dispose();
//     _currentController = _nextController;
//
//     if (_currentController == null) {
//       _currentController =
//           VideoPlayerController.networkUrl(Uri.parse(widget.videoUrls[index]));
//       await _currentController!.initialize();
//       _currentController!.setVolume(0.0);
//       _currentController!.setLooping(false);
//     }
//
//     setState(() {});
//     _currentController!.play();
//
//     // preload next video
//     _preloadNextVideo(index + 1);
//
//     _currentController!.addListener(() {
//       if (_currentController!.value.isInitialized &&
//           _currentController!.value.position >=
//               _currentController!.value.duration) {
//         _playNextVideo();
//       }
//     });
//   }
//
//   Future<void> _preloadNextVideo(int index) async {
//     if (index >= widget.videoUrls.length) return;
//
//     _nextController?.dispose();
//     _nextController =
//         VideoPlayerController.networkUrl(Uri.parse(widget.videoUrls[index]));
//     await _nextController!.initialize();
//     _nextController!.setVolume(0.0);
//     _nextController!.setLooping(false);
//   }
//
//   void _playNextVideo() {
//     if (_currentIndex < widget.videoUrls.length - 1) {
//       _currentIndex++;
//       _pageController.animateToPage(
//         _currentIndex,
//         duration: const Duration(milliseconds: 500),
//         curve: Curves.easeInOut,
//       );
//       _loadAndPlayVideo(_currentIndex);
//     } else {
//       _currentIndex = 0;
//       _pageController.jumpToPage(0);
//       _loadAndPlayVideo(_currentIndex);
//     }
//   }
//
//   @override
//   void dispose() {
//     _currentController?.dispose();
//     _nextController?.dispose();
//     _pageController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: videoHeight,
//       child: PageView.builder(
//         controller: _pageController,
//         scrollDirection: Axis.horizontal,
//         itemCount: widget.videoUrls.length,
//         itemBuilder: (context, index) {
//           if (index == _currentIndex && _currentController != null) {
//             return Stack(
//               alignment: Alignment.topRight,
//               children: [
//                 Positioned(
//                   left: 0,
//                   child: Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                     child: ClipRRect(
//                       borderRadius: BorderRadius.circular(8),
//                       child: SizedBox(
//                         height: videoHeight,
//                         child: FittedBox(
//                           fit: BoxFit.cover,
//                           child: SizedBox(
//                             width: _currentController!.value.size.width,
//                             height: _currentController!.value.size.height,
//                             child: VideoPlayer(_currentController!),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 Positioned(
//                   top: 8,
//                   right: 8,
//                   child: IconButton(
//                     icon: Icon(
//                       favList[index] ? Icons.favorite : Icons.favorite_border,
//                       color: Colors.red,
//                     ),
//                     onPressed: () {
//                       setState(() {
//                         favList[index] = !favList[index];
//                       });
//                     },
//                   ),
//                 ),
//               ],
//             );
//           } else {
//             return Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 4.0),
//               child: Container(
//                 height: videoHeight,
//                 decoration: BoxDecoration(
//                   color: Colors.black12,
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//               ),
//             );
//           }
//         },
//       ),
//     );
//   }
// }

// class LazyLoadHorizontalVideos extends StatefulWidget {
//   final List<String> videoUrls;
//
//   const LazyLoadHorizontalVideos({super.key, required this.videoUrls});
//
//   @override
//   State<LazyLoadHorizontalVideos> createState() =>
//       _LazyLoadHorizontalVideosState();
// }
//
// class _LazyLoadHorizontalVideosState extends State<LazyLoadHorizontalVideos> {
//   late PageController _pageController;
//   VideoPlayerController? _currentController;
//   int _currentIndex = 0;
//   bool isFav = false;
//
//   @override
//   void initState() {
//     super.initState();
//     _pageController = PageController(viewportFraction: 0.33, initialPage: 0);
//     _loadAndPlayVideo(_currentIndex);
//   }
//
//   Future<void> _loadAndPlayVideo(int index) async {
//     // Dispose previous controller
//     _currentController?.pause();
//     _currentController?.dispose();
//
//     // Load new controller
//     _currentController =
//         VideoPlayerController.networkUrl(Uri.parse(widget.videoUrls[index]));
//     await _currentController!.initialize();
//
//     _currentController!.setLooping(false);
//     _currentController!.setVolume(0.0); // 🔇 Always muted
//     setState(() {});
//     _currentController!.play();
//
//     // Listen for completion
//     _currentController!.addListener(() {
//       if (_currentController!.value.isInitialized &&
//           _currentController!.value.position >=
//               _currentController!.value.duration) {
//         _playNextVideo();
//       }
//     });
//   }
//
//   void _playNextVideo() {
//     if (_currentIndex < widget.videoUrls.length - 1) {
//       _currentIndex++;
//       _pageController.animateToPage(
//         _currentIndex,
//         duration: const Duration(milliseconds: 500),
//         curve: Curves.easeInOut,
//       );
//       _loadAndPlayVideo(_currentIndex);
//     } else {
//       _currentIndex = 0;
//       _pageController.jumpToPage(0);
//       _loadAndPlayVideo(_currentIndex);
//     }
//   }
//
//   @override
//   void dispose() {
//     _currentController?.dispose();
//     _pageController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Align(
//       alignment: Alignment.center, // 📌 Keep to right side
//       child: SizedBox(
//         width: MediaQuery.of(context).size.width * 0.35, // adjust width
//         child: PageView.builder(
//           controller: _pageController,
//           scrollDirection: Axis.horizontal,
//           itemCount: widget.videoUrls.length,
//           itemBuilder: (context, index) {
//             if (index == _currentIndex && _currentController != null) {
//               return Stack(
//                 alignment: Alignment.topRight,
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                     child: ClipRRect(
//                       borderRadius: BorderRadius.circular(8),
//                       child: FittedBox(
//                         fit: BoxFit.cover,
//                         child: SizedBox(
//                           width: _currentController!.value.size.width,
//                           height: _currentController!.value.size.height,
//                           child: VideoPlayer(_currentController!),
//                         ),
//                       ),
//                     ),
//                   ),
//                   // ❤️ Fav button on top-right
//                   Positioned(
//                     top: 8,
//                     right: 8,
//                     child: IconButton(
//                       icon: Icon(
//                         isFav ? Icons.favorite : Icons.favorite_border,
//                         color: Colors.red,
//                       ),
//                       onPressed: () {
//                         setState(() {
//                           isFav = !isFav;
//                         });
//                       },
//                     ),
//                   ),
//                 ],
//               );
//             } else {
//               return Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: Colors.black12,
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//               );
//             }
//           },
//         ),
//       ),
//     );
//   }
// }

class AutoScrollHorizontalVideoFeed extends StatefulWidget {
  final List<String> videoUrls;

  const AutoScrollHorizontalVideoFeed({super.key, required this.videoUrls});

  @override
  State<AutoScrollHorizontalVideoFeed> createState() =>
      _AutoScrollHorizontalVideoFeedState();
}

class _AutoScrollHorizontalVideoFeedState
    extends State<AutoScrollHorizontalVideoFeed> {
  final ScrollController _scrollController = ScrollController();
  final Map<int, VideoPlayerController> _controllers = {};
  final Map<int, bool> _favMap = {};
  int _currentIndex = 0;

  final double videoWidth = 150;
  final double videoHeight = 200;
  final double spacing = 16;

  @override
  void initState() {
    super.initState();

    for (int i = 0; i < widget.videoUrls.length; i++) {
      _favMap[i] = false;
      _controllers[i] = VideoPlayerController.networkUrl(
        Uri.parse(widget.videoUrls[i]),
      )
        ..initialize().then((_) {
          setState(() {});
        })
        ..setVolume(0.0)
        ..setLooping(false)
        ..addListener(() {
          if (_controllers[i]!.value.isInitialized &&
              _controllers[i]!.value.position >=
                  _controllers[i]!.value.duration) {
            _scrollToNextVideo();
          }
        });
    }

    // Play first video
    _controllers[0]?.play();

    // Preload next video
    _preloadVideo(1);
  }

  void _preloadVideo(int index) {
    if (index < widget.videoUrls.length) {
      _controllers[index]?.initialize();
    }
  }

  void _scrollToNextVideo() {
    if (_currentIndex < widget.videoUrls.length - 1) {
      _currentIndex++;
      _scrollController.animateTo(
        _currentIndex * (videoWidth + spacing),
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );

      // Pause all other videos
      _controllers.forEach((key, controller) {
        controller.pause();
      });

      // Play current
      _controllers[_currentIndex]?.play();

      // Preload next
      _preloadVideo(_currentIndex + 1);
    } else {
      // Optional: loop to first video
      _currentIndex = 0;
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
      _controllers.forEach((key, controller) {
        controller.pause();
      });
      _controllers[_currentIndex]?.play();
      _preloadVideo(_currentIndex + 1);
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    for (var c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: videoHeight,
      child: ListView.builder(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        itemCount: widget.videoUrls.length,
        itemBuilder: (context, index) {
          final controller = _controllers[index];
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: spacing / 2),
            child: Stack(
              alignment: Alignment.topRight,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: SizedBox(
                    width: videoWidth,
                    height: videoHeight,
                    child: controller != null && controller.value.isInitialized
                        ? FittedBox(
                            fit: BoxFit.cover,
                            child: SizedBox(
                              width: controller.value.size.width,
                              height: controller.value.size.height,
                              child: VideoPlayer(controller),
                            ),
                          )
                        : Container(color: Colors.black12),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: IconButton(
                    icon: Icon(
                      _favMap[index]! ? Icons.favorite : Icons.favorite_border,
                      color: Colors.red,
                    ),
                    onPressed: () {
                      setState(() {
                        _favMap[index] = !_favMap[index]!;
                      });
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// class HorizontalVideoFeed extends StatefulWidget {
//   final List<String> videoUrls;
//
//   const HorizontalVideoFeed({super.key, required this.videoUrls});
//
//   @override
//   State<HorizontalVideoFeed> createState() => _HorizontalVideoFeedState();
// }
//
// class _HorizontalVideoFeedState extends State<HorizontalVideoFeed> {
//   final Map<int, VideoPlayerController> _controllers = {};
//   final Map<int, bool> _favMap = {};
//   int _currentIndex = 0;
//   final double videoWidth = 150; // width of each small video box
//   final double videoHeight = 200; // height of each small video box
//
//   @override
//   void initState() {
//     super.initState();
//     for (int i = 0; i < widget.videoUrls.length; i++) {
//       _favMap[i] = false;
//       _controllers[i] = VideoPlayerController.networkUrl(
//         Uri.parse(widget.videoUrls[i]),
//       )
//         ..initialize().then((_) {
//           setState(() {});
//         })
//         ..setVolume(0.0)
//         ..setLooping(true);
//     }
//     _controllers[0]?.play(); // play first video
//     _preloadNextVideo(1);
//   }
//
//   void _preloadNextVideo(int index) {
//     if (index < widget.videoUrls.length) {
//       _controllers[index]?.initialize();
//     }
//   }
//
//   @override
//   void dispose() {
//     for (var c in _controllers.values) {
//       c.dispose();
//     }
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: videoHeight,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         itemCount: widget.videoUrls.length,
//         itemBuilder: (context, index) {
//           final controller = _controllers[index];
//           return Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8.0),
//             child: Stack(
//               alignment: Alignment.topRight,
//               children: [
//                 ClipRRect(
//                   borderRadius: BorderRadius.circular(8),
//                   child: SizedBox(
//                     width: videoWidth,
//                     height: videoHeight,
//                     child: controller != null && controller.value.isInitialized
//                         ? FittedBox(
//                       fit: BoxFit.cover,
//                       child: SizedBox(
//                         width: controller.value.size.width,
//                         height: controller.value.size.height,
//                         child: VideoPlayer(controller),
//                       ),
//                     )
//                         : Container(color: Colors.black12),
//                   ),
//                 ),
//                 Positioned(
//                   top: 8,
//                   right: 8,
//                   child: IconButton(
//                     icon: Icon(
//                       _favMap[index]! ? Icons.favorite : Icons.favorite_border,
//                       color: Colors.red,
//                     ),
//                     onPressed: () {
//                       setState(() {
//                         _favMap[index] = !_favMap[index]!;
//                       });
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

class HorizontalVideoFeed extends StatefulWidget {
  final List<String> videoUrls;

  const HorizontalVideoFeed({super.key, required this.videoUrls});

  @override
  State<HorizontalVideoFeed> createState() => _HorizontalVideoFeedState();
}

class _HorizontalVideoFeedState extends State<HorizontalVideoFeed> {
  late PageController _pageController;
  final Map<int, VideoPlayerController> _controllers = {};
  final Map<int, bool> _favMap = {};
  int _currentPage = 0;

  final double videoWidth = 150;
  final double videoHeight = 200;

  @override
  void initState() {
    super.initState();

    _pageController = PageController(viewportFraction: 0.35);

    // Initialize video controllers
    for (int i = 0; i < widget.videoUrls.length; i++) {
      _favMap[i] = false;

      final VideoPlayerController controller = VideoPlayerController.networkUrl(
        Uri.parse(widget.videoUrls[i]),
      );

      _controllers[i] = controller;

      controller.initialize().then((_) {
        setState(() {}); // refresh UI
        if (i == 0) controller.play(); // play first video
      });

      controller.setVolume(0.0);
      controller.setLooping(false);

      // Add listener AFTER controller is declared
      controller.addListener(() {
        if (controller.value.isInitialized &&
            controller.value.position >= controller.value.duration) {
          _scrollToNextPage();
        }
      });
    }
  }

  void _scrollToNextPage() {
    if (_currentPage < widget.videoUrls.length - 1) {
      _currentPage++;
      _pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
      _playCurrentVideo();
    } else {
      _currentPage = 0;
      _pageController.jumpToPage(0);
      _playCurrentVideo();
    }
  }

  void _playCurrentVideo() {
    _controllers.forEach((index, controller) {
      if (controller.value.isInitialized) {
        if (index == _currentPage) {
          controller.play();
        } else {
          controller.pause();
        }
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: videoHeight,
      child: PageView.builder(
        controller: _pageController,
        scrollDirection: Axis.horizontal,
        onPageChanged: (index) {
          _currentPage = index;
          _playCurrentVideo();
        },
        itemCount: widget.videoUrls.length,
        itemBuilder: (context, index) {
          final controller = _controllers[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Stack(
              alignment: Alignment.topRight,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: SizedBox(
                    width: videoWidth,
                    height: videoHeight,
                    child:
                        (controller != null && controller.value.isInitialized)
                            ? FittedBox(
                                fit: BoxFit.cover,
                                child: SizedBox(
                                  width: controller.value.size.width,
                                  height: controller.value.size.height,
                                  child: VideoPlayer(controller),
                                ),
                              )
                            : Container(color: Colors.black12),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: IconButton(
                    icon: Icon(
                      _favMap[index]! ? Icons.favorite : Icons.favorite_border,
                      color: Colors.red,
                    ),
                    onPressed: () {
                      setState(() {
                        _favMap[index] = !_favMap[index]!;
                      });
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
