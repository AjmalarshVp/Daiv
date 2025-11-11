import 'dart:convert';

import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/module/astro/data/models/astro_panchang_model.dart';
import 'package:daiv/module/home_screen/presentation/widgets/greeting_header.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/all_deity_model.dart';
import 'package:daiv/module/seva/data/explore_temple_model.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/module/seva/presentation/screens/dummy_temple/d_temple_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/seva_category_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/temple_explore_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/temple_widgets.dart';
import 'package:daiv/module/store/landing_page/presentation/bloc/banner/banner_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/enums.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_carousel_widget/flutter_carousel_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../store/landing_page/data/model/banners_model.dart';
import '../../../store/landing_page/domain/repository/store_landing_page_api_impl.dart';
import '../args/ecplore_temple_by_id.dart';
import 'dummy_temple/dummy_json.dart';

// String jsonData = '''
//   {
//     "data": {
//       "en": [
//         {
//           "name": "Meenakshi Temple",
//           "desc": "A famous historic temple in India.",
//           "images": [ "assets/images/arati.jpeg", "assets/images/arati.jpeg" ],
//           "cultural_description": "The temple has been mentioned in Durga Saptashati.",
//           "youtube_link": "https://youtube.com/shorts/coIJe3PuSy4?si=IrEw5RFwHe0RPHuW",
//           "mandir_website": "www.vindhyachalmata.com",
//           "mandir_timings": "5:00 AM to 12:00 PM, 1:30 PM to 7:15 PM, 8:15 PM to 9:30 PM, 10:30 PM to Midnight"
//         },
//          {
//           "name": "Meenakshi Temple",
//           "desc": "A famous historic temple in India.",
//           "images": [ "assets/images/arati.jpeg", "assets/images/arati.jpeg" ],
//           "cultural_description": "The temple has been mentioned in Durga Saptashati.",
//           "youtube_link": "https://youtube.com/shorts/coIJe3PuSy4?si=IrEw5RFwHe0RPHuW",
//           "mandir_website": "www.vindhyachalmata.com",
//           "mandir_timings": "5:00 AM to 12:00 PM, 1:30 PM to 7:15 PM, 8:15 PM to 9:30 PM, 10:30 PM to Midnight"
//         } ,
//          {
//           "name": "Meenakshi Temple",
//           "desc": "A famous historic temple in India.",
//           "images": [ "assets/images/arati.jpeg", "assets/images/arati.jpeg" ],
//           "cultural_description": "The temple has been mentioned in Durga Saptashati.",
//           "youtube_link": "https://youtube.com/shorts/coIJe3PuSy4?si=IrEw5RFwHe0RPHuW",
//           "mandir_website": "www.vindhyachalmata.com",
//           "mandir_timings": "5:00 AM to 12:00 PM, 1:30 PM to 7:15 PM, 8:15 PM to 9:30 PM, 10:30 PM to Midnight"
//         } ,
//          {
//           "name": "Meenakshi Temple",
//           "desc": "A famous historic temple in India.",
//           "images": [ "assets/images/arati.jpeg", "assets/images/arati.jpeg" ],
//           "cultural_description": "The temple has been mentioned in Durga Saptashati.",
//           "youtube_link": "https://youtube.com/shorts/coIJe3PuSy4?si=IrEw5RFwHe0RPHuW",
//           "mandir_website": "www.vindhyachalmata.com",
//           "mandir_timings": "5:00 AM to 12:00 PM, 1:30 PM to 7:15 PM, 8:15 PM to 9:30 PM, 10:30 PM to Midnight"
//         }
//       ],
//       "hi": [
//         {
//           "name": "मीनाक्षी मंदिर",
//           "desc": "भारत का एक प्रसिद्ध ऐतिहासिक मंदिर।",
//           "images": [ "assets/images/arati.jpeg.jpg", "assets/images/arati.jpeg" ],
//           "cultural_description": "इस मंदिर का उल्लेख दुर्गा सप्तशती में किया गया है।",
//           "youtube_link": "https://youtube.com/shorts/coIJe3PuSy4?si=IrEw5RFwHe0RPHuW",
//           "mandir_website": "www.vindhyachalmata.com",
//           "mandir_timings": "5:00 AM to 12:00 PM, 1:30 PM to 7:15 PM, 8:15 PM to 9:30 PM, 10:30 PM to Midnight"
//         }
//       ]
//     }
//   }
//   ''';

class SevaLandingScreen extends StatefulWidget {
  const SevaLandingScreen(
      {super.key,
      this.panchangData,
      required this.exploreTemple,
      required this.sevaLoading});

  final AstroPanchang? panchangData;
  final TempleExploreModel? exploreTemple;
  final bool sevaLoading;

  @override
  State<SevaLandingScreen> createState() => _SevaLandingScreenState();
}

class _SevaLandingScreenState extends State<SevaLandingScreen> {
  final ScrollController _scrollController = ScrollController();
  bool isSearchBarPinned = false;
  TempleExploreModel? exploreTemples;
  AllDeityModel? allDeityResponse;
  String userName = '';
  String profileImage = '';
  String? language;

  late final SevaBloc _sevaBloc;
  bool isLoadingBanner = true;
  List<CBanner> banner = [];
  final ValueNotifier<int> _currentIndex = ValueNotifier(0);
  int _currentBannerIndex = 0;

  @override
  void initState() {
    super.initState();
    _sevaBloc = SevaBloc(SevaRepositoryImpl())..add(GetAllExploreTempleEvent());
    // ..add(GetAllDeitiesEvent());
    findLanguage();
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
  }

  TempleData templeData = TempleData.fromJson(json.decode(jsonDummyTemple));

  findLanguage() async {
    language = await SecureStorage().read(
      key: SecureStorageEnum.selectedLocale.name,
    );
  }

  void updateDot(int index) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _currentIndex.value = index;
    });
  }

  Future<void> _launchUrl(Uri url) async {
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final appLocalization = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final List<String> images = [];
    return MultiBlocProvider(
      providers: [
        BlocProvider<SevaBloc>(
          create: (context) => _sevaBloc,
        ),
        BlocProvider<BannerBloc>(
          create: (context) =>
              BannerBloc(storeLandingApi: StoreLandingApiImpl())
                ..add(GetBanner(screenName: 'SEVA')),
        ),
      ],
      child: BlocListener<BannerBloc, BannerState>(
        listener: (context, state) {
          if (state is Banners) {
            isLoadingBanner = false;
            banner = state.banners;
          }
        },
        child: BlocListener<SevaBloc, SevaState>(listener: (context, state) {
          if (state is ExploreTempleDataFetchedState) {
            exploreTemples = null;
            exploreTemples = state.templeExplores;
          }
          if (state is AllDeitiesFetchedState) {
            allDeityResponse = null;
            allDeityResponse = state.allDeities;
          }
          findLanguage();
        }, child: BlocBuilder<SevaBloc, SevaState>(
          builder: (context, state) {
            return CustomScaffold(
              backgroundColor: Colors.white,
              body: SafeArea(
                child: CustomScrollView(
                  controller: _scrollController,
                  slivers: [
                    SliverToBoxAdapter(
                        child: GreetingHeader(
                      userName: "....",
                      isLoading: true,
                      panchangData: widget.panchangData,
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
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            0.hGap,
                            BlocBuilder<BannerBloc, BannerState>(
                              builder: (context, state) {
                                return isLoadingBanner
                                    ? const SizedBox(
                                        // height:
                                        //     MediaQuery.of(context).size.height *
                                        //         0.2,
                                        // child: Center(
                                        //     child: CircularProgressIndicator(
                                        //   color: Theme.of(context).disabledColor,
                                        // )),
                                        )
                                    : banner.isNotEmpty
                                        ? Padding(
                                            padding: EdgeInsets.only(
                                                right: 10.w,
                                                left: 10.w,
                                                bottom: 5.h),
                                            child: FlutterCarousel.builder(
                                              itemCount: banner.length,
                                              itemBuilder:
                                                  (BuildContext context,
                                                      int itemIndex,
                                                      int pageViewIndex) {
                                                return GestureDetector(
                                                  onTap: banner[itemIndex]
                                                                  .redirectUrl !=
                                                              null &&
                                                          banner[itemIndex]
                                                              .redirectUrl!
                                                              .isNotEmpty
                                                      ? () {
                                                          final Uri _url =
                                                              Uri.parse(banner[
                                                                          itemIndex]
                                                                      .redirectUrl ??
                                                                  "");
                                                          _launchUrl(_url);
                                                        }
                                                      : banner[itemIndex]
                                                                      .internal !=
                                                                  null &&
                                                              banner[itemIndex]
                                                                  .internal!
                                                          ? () {
                                                              if (banner[itemIndex]
                                                                      .internalCategory ==
                                                                  "TEMPLE") {
                                                                context.push(
                                                                  Routes
                                                                      .singleExploreTempleScreen,
                                                                  extra: SevaContent(
                                                                      templeId:
                                                                          banner[itemIndex].referenceId ??
                                                                              0,
                                                                      templeName:
                                                                          '',
                                                                      mainDeityName:
                                                                          '',
                                                                      address:
                                                                          '',
                                                                      state: '',
                                                                      city: '',
                                                                      templeHistory:
                                                                          '',
                                                                      rating:
                                                                          null,
                                                                      templeThumbnailUrl:
                                                                          '',
                                                                      favourite:
                                                                          null),
                                                                );
                                                              }
                                                            }
                                                          : () {},
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsets.all(4.0.w),
                                                    child: Container(
                                                      height:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.2,
                                                      decoration: BoxDecoration(
                                                          // color: Colors.red,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(15),
                                                          image:
                                                              DecorationImage(
                                                                  image:
                                                                      NetworkImage(
                                                                    banner[itemIndex]
                                                                            .bannerUrl ??
                                                                        "",
                                                                  ),
                                                                  fit: BoxFit
                                                                      .fill)),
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
                                        : const SizedBox();
                              },
                            ),

                            widget.sevaLoading
                                ? SizedBox(
                                    height: size.height * 0.32,
                                    child: Center(
                                        child: CircularProgressIndicator(
                                      color: Theme.of(context).primaryColor,
                                    )))
                                : SizedBox(
                                    height: size.height * 0.315,
                                    child: widget.exploreTemple != null &&
                                            widget.exploreTemple!.content
                                                .isNotEmpty
                                        ? Padding(
                                            padding: EdgeInsets.only(
                                                left: 18.w, top: 10.h),
                                            child: BlocBuilder<SevaBloc,
                                                SevaState>(
                                              builder: (context, state) {
                                                return TempleExploreWidget(
                                                  temples: widget
                                                      .exploreTemple!.content,
                                                  exploreTemples:
                                                      widget.exploreTemple!,
                                                  // onFavTap: () {},
                                                );
                                              },
                                            ),
                                          )
                                        : const Center(
                                            child: Text("No Data Found")),
                                  ),
                            // if (exploreTemples != null)
                            //   Column(
                            //     crossAxisAlignment: CrossAxisAlignment.start,
                            //     children: [
                            //       Padding(
                            //         padding: EdgeInsets.only(
                            //           left: 15.w,
                            //           right: 10.w,
                            //         ),
                            //         child: CommonSeeMoreListTile(
                            //           txt: appLocalization.exploreTemple,
                            //           seeMoreText: appLocalization.showMore,
                            //           isSeeMore: true,
                            //           onTap: () {
                            //             context.push(
                            //               Routes.allExploreTempleScreen,
                            //               extra: exploreTemples,
                            //             );
                            //           },
                            //         ),
                            //       ),
                            //       Padding(
                            //         padding: EdgeInsets.only(left: 15.w),
                            //         child: SizedBox(
                            //           height: size.height * 0.32,
                            //           child: BlocProvider<SevaBloc>.value(
                            //             value: _sevaBloc,
                            //             child: TempleExploreWidget(
                            //               temples: exploreTemples!.content,
                            //               exploreTemples: exploreTemples,
                            //               // onFavTap: () {
                            //               //   // _sevaBloc.add(AddTempleToFavEvent(exploreTemples!.content[0].templeId.toString()));
                            //               // },
                            //             ),
                            //           ),
                            //         ),
                            //       )
                            //     ],
                            //   )
                            // else
                            //   const Center(
                            //       child: CircularProgressIndicator()),
                            //  12.hGap,
                            GestureDetector(
                              onTap: () {
                                // TODO: Replace this URL with the one provided by the product team
                                const String registrationUrl =
                                    'https://admin.daiv.co.in/';
                                print('Navigate to: $registrationUrl');
                              },
                              child: Stack(
                                children: [
                                  // Background image
                                  Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(24),
                                      child: Image.asset(
                                        AssetsPath.sevaBannerImage,
                                        width:
                                            MediaQuery.of(context).size.width,
                                        height: 200.h,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  // Content on top of image
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 34.0, top: 34.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        const Text(
                                          'Join the Divine Mission',
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 20,
                                              fontWeight: FontWeight.w700,
                                              fontFamily: 'Red Hat Display'),
                                        ),
                                        12.hGap,
                                        Row(
                                          children: [
                                            const Text(
                                              'Register as',
                                              style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w500,
                                                  fontFamily:
                                                      'Red Hat Display'),
                                            ),
                                            4.wGap,
                                            const Text(
                                              'Seva Karyakarta',
                                              style: TextStyle(
                                                  color: Color(0xFFFFFB00),
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w500,
                                                  fontFamily:
                                                      'Red Hat Display'),
                                            ),
                                          ],
                                        ),
                                        12.hGap,
                                        const Text(
                                          '– Serve with devotion!',
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                              fontFamily: 'Red Hat Display'),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // if (allDeityResponse != null)
                            //   Column(
                            //     crossAxisAlignment: CrossAxisAlignment.start,
                            //     children: [
                            // Padding(
                            //   padding:
                            //       EdgeInsets.only(left: 15, right: 10),
                            //   child: CommonSeeMoreListTile(
                            //     txt: 'God of Your Choice',
                            //     isSeeMore: true,
                            //     onTap: () {
                            //       context.push(
                            //         Routes.selectDeityScreen,
                            //         extra: allDeityResponse,
                            //       );
                            //     },
                            //   ),
                            // ),
                            // Padding(
                            //   padding: const EdgeInsets.only(left: 5),
                            //   child: SizedBox(
                            //     height: 130,
                            //     child: SevaCircleAvatarWidget(
                            //       allDeitiesList:
                            //           allDeityResponse!.content,
                            //     ),
                            //   ),
                            // ),
                            //   ],
                            // )
                            // else
                            //   const Center(child: CircularProgressIndicator()),

                            Padding(
                              padding: EdgeInsets.only(left: 17.w, right: 5.w),
                              child: CommonSeeMoreListTile(
                                txt: "Discover & Book Sevas",
                                // appLocalization.exploreTemple,
                                seeMoreText: appLocalization.showMore,
                                isSeeMore: true,
                                onTap: () {
                                  context.push(
                                    Routes.allExploreTempleScreen,
                                    extra:
                                        ExploreTempleById(id: null, type: null),
                                  );
                                },
                              ),
                            ),

                            widget.sevaLoading
                                ? SizedBox(
                                    height: size.height * 0.32,
                                    child: Center(
                                        child: CircularProgressIndicator(
                                      color: Theme.of(context).primaryColor,
                                    )))
                                : SizedBox(
                                    height: size.height * 0.315,
                                    child: widget.exploreTemple != null &&
                                            widget.exploreTemple!.content
                                                .isNotEmpty
                                        ? Padding(
                                            padding: EdgeInsets.only(
                                                left: 18.w, top: 10.h),
                                            child: BlocBuilder<SevaBloc,
                                                SevaState>(
                                              builder: (context, state) {
                                                return TempleExploreWidget(
                                                  temples: widget
                                                      .exploreTemple!.content,
                                                  exploreTemples:
                                                      widget.exploreTemple!,
                                                  // onFavTap: () {},
                                                );
                                              },
                                            ),
                                          )
                                        : const Center(
                                            child: Text("No Data Found")),
                                  )
                            // if (exploreTemples != null)
                            //   Column(
                            //     crossAxisAlignment: CrossAxisAlignment.start,
                            //     children: [
                            //       Padding(
                            //         padding: EdgeInsets.only(
                            //           left: 15.w,
                            //           right: 10.w,
                            //         ),
                            //         child: CommonSeeMoreListTile(
                            //           txt: appLocalization.exploreTemple,
                            //           seeMoreText: appLocalization.showMore,
                            //           isSeeMore: true,
                            //           onTap: () {
                            //             context.push(
                            //               Routes.allExploreTempleScreen,
                            //               extra: exploreTemples,
                            //             );
                            //           },
                            //         ),
                            //       ),
                            //       Padding(
                            //         padding: EdgeInsets.only(left: 15.w),
                            //         child: SizedBox(
                            //           height: size.height * 0.32,
                            //           child: BlocProvider<SevaBloc>.value(
                            //             value: _sevaBloc,
                            //             child: TempleExploreWidget(
                            //               temples: exploreTemples!.content,
                            //               exploreTemples: exploreTemples,
                            //               // onFavTap: () {
                            //               //   // _sevaBloc.add(AddTempleToFavEvent(exploreTemples!.content[0].templeId.toString()));
                            //               // },
                            //             ),
                            //           ),
                            //         ),
                            //       )
                            //     ],
                            //   )
                            // else
                            //   const Center(
                            //       child: CircularProgressIndicator()),
                            // 12.hGap,
                            // Stack(
                            //   children: [
                            //     // Background image
                            //     Padding(
                            //       padding: const EdgeInsets.all(16.0),
                            //       child: ClipRRect(
                            //         borderRadius: BorderRadius.circular(24),
                            //         child: Image.asset(
                            //           AssetsPath.sevaBannerImage,
                            //           width:
                            //               MediaQuery.of(context).size.width,
                            //           height: 200.h,
                            //           fit: BoxFit.cover,
                            //         ),
                            //       ),
                            //     ),
                            //     // Content on top of image
                            //     Padding(
                            //       padding:
                            //           EdgeInsets.only(left: 34.0, top: 34.0),
                            //       child: Column(
                            //         crossAxisAlignment:
                            //             CrossAxisAlignment.start,
                            //         mainAxisAlignment:
                            //             MainAxisAlignment.center,
                            //         children: [
                            //           const Text(
                            //             'Join the Divine Mission',
                            //             style: TextStyle(
                            //                 color: Colors.white,
                            //                 fontSize: 20,
                            //                 fontWeight: FontWeight.w700,
                            //                 fontFamily: 'Red Hat Display'),
                            //           ),
                            //           12.hGap,
                            //           Row(
                            //             children: [
                            //               const Text(
                            //                 'Register as',
                            //                 style: TextStyle(
                            //                     color: Colors.white,
                            //                     fontSize: 14,
                            //                     fontWeight: FontWeight.w500,
                            //                     fontFamily:
                            //                         'Red Hat Display'),
                            //               ),
                            //               4.wGap,
                            //               const Text(
                            //                 'Seva Karyakarta',
                            //                 style: TextStyle(
                            //                     color: Color(0xFFFFFB00),
                            //                     fontSize: 14,
                            //                     fontWeight: FontWeight.w500,
                            //                     fontFamily:
                            //                         'Red Hat Display'),
                            //               ),
                            //             ],
                            //           ),
                            //           12.hGap,
                            //           const Text(
                            //             '– Serve with devotion!',
                            //             style: TextStyle(
                            //                 color: Colors.white,
                            //                 fontSize: 12,
                            //                 fontWeight: FontWeight.w500,
                            //                 fontFamily: 'Red Hat Display'),
                            //           ),
                            //         ],
                            //       ),
                            //     ),
                            //   ],
                            // ),
                            // if (allDeityResponse != null)
                            //   Column(
                            //     crossAxisAlignment: CrossAxisAlignment.start,
                            //     children: [
                            // Padding(
                            //   padding:
                            //       EdgeInsets.only(left: 15, right: 10),
                            //   child: CommonSeeMoreListTile(
                            //     txt: 'God of Your Choice',
                            //     isSeeMore: true,
                            //     onTap: () {
                            //       context.push(
                            //         Routes.selectDeityScreen,
                            //         extra: allDeityResponse,
                            //       );
                            //     },
                            //   ),
                            // ),
                            // Padding(
                            //   padding: const EdgeInsets.only(left: 5),
                            //   child: SizedBox(
                            //     height: 130,
                            //     child: SevaCircleAvatarWidget(
                            //       allDeitiesList:
                            //           allDeityResponse!.content,
                            //     ),
                            //   ),
                            // ),
                            //   ],
                            // )
                            // else
                            //   const Center(child: CircularProgressIndicator()),

                            // Column(
                            //   crossAxisAlignment: CrossAxisAlignment.start,
                            //   children: [
                            //     Padding(
                            //       padding: const EdgeInsets.only(
                            //         left: 15,
                            //         right: 10,
                            //       ),
                            //       child: CommonSeeMoreListTile(
                            //         txt: appLocalization.topTemples,
                            //         seeMoreText: appLocalization.showMore,
                            //         isSeeMore: true,
                            //         onTap: () {
                            //           Navigator.push(
                            //               context,
                            //               MaterialPageRoute(
                            //                 builder: (context) =>
                            //                     AllDExploreTempleScreen(
                            //                         templeData: templeData,
                            //                         language:
                            //                             language ?? "en_US"),
                            //               ));
                            //         },
                            //       ),
                            //     ),
                            //     Padding(
                            //       padding: const EdgeInsets.only(
                            //         left: 15,
                            //         right: 10,
                            //       ),
                            //       child: SizedBox(
                            //         height: size.height * 0.30,
                            //         child: DTempleExploreWidget(
                            //             templeData: templeData,
                            //             language: language ?? "en_Us"),
                            //       ),
                            //     ),
                            //     50.hGap,
                            //   ],
                            // )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        )),
      ),
    );
  }
}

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
