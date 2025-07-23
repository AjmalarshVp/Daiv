import 'dart:convert';

import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/module/astro/data/models/astro_panchang_model.dart';
import 'package:daiv/module/home_screen/presentation/screen/home_screen.dart';
import 'package:daiv/module/home_screen/presentation/widgets/greeting_header.dart';
import 'package:daiv/module/home_screen/presentation/widgets/spiritual_service_widget.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_bloc.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_event.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_state.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/all_deity_model.dart';
import 'package:daiv/module/seva/data/explore_temple_model.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/module/seva/presentation/screens/dummy_temple/all_dexplore_screen.dart';
import 'package:daiv/module/seva/presentation/screens/dummy_temple/d_temple_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/seva_category_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/temple_explore_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/temple_widgets.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/enums.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../args/ecplore_temple_by_id.dart';
import 'all_explore_temple_screen.dart';
import 'dummy_temple/d_screen.dart';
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

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final appLocalization = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final List<String> images = [];
    return BlocProvider<SevaBloc>(
      create: (context) => _sevaBloc,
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
                          30.hGap,
                          // TempleImage(
                          //   templeImages:images,
                          // ),
                          // 24.hGap,
                          // Padding(
                          //   padding: const EdgeInsets.all(16.0),
                          //   child: Row(
                          //     mainAxisAlignment: MainAxisAlignment.start,
                          //     children: [
                          //       Container(
                          //           width: 32.w,
                          //           height: 32.h,
                          //           child:
                          //               Image.asset(AssetsPath.deepImage)),
                          //       Text(
                          //         'Choose your Offerings',
                          //         style: style.bold16?.copyWith(
                          //           fontFamily: "CabinetGrotesk",
                          //           fontWeight: FontWeight.w700,
                          //         ),
                          //       ),
                          //     ],
                          //   ),
                          // ),
                          // Padding(
                          //   padding: const EdgeInsets.only(
                          //       left: 16.0, right: 16.0),
                          //   child: Row(
                          //     mainAxisAlignment:
                          //         MainAxisAlignment.spaceBetween,
                          //     children: [
                          //       Container(
                          //         width: 80.w,
                          //         height: 80.h,
                          //         decoration: BoxDecoration(
                          //           color: Colors.white,
                          //           borderRadius: BorderRadius.circular(15),
                          //         ),
                          //         child: Image.asset(
                          //           AssetsPath.namasteImage,
                          //           width: 54.w,
                          //           height: 44.h,
                          //           fit: BoxFit.scaleDown,
                          //         ),
                          //       ),
                          //       Container(
                          //         width: 80.w,
                          //         height: 80.h,
                          //         decoration: BoxDecoration(
                          //           color: Colors.white,
                          //           borderRadius: BorderRadius.circular(15),
                          //         ),
                          //         child: Image.asset(
                          //           AssetsPath.ganeshaImage,
                          //           width: 54.w,
                          //           height: 44.h,
                          //           fit: BoxFit.scaleDown,
                          //         ),
                          //       ),
                          //       Container(
                          //         width: 80.w,
                          //         height: 80.h,
                          //         decoration: BoxDecoration(
                          //           color: Colors.white,
                          //           borderRadius: BorderRadius.circular(15),
                          //         ),
                          //         child: Image.asset(
                          //           AssetsPath.donationImage,
                          //           width: 54.w,
                          //           height: 44.h,
                          //           fit: BoxFit.scaleDown,
                          //         ),
                          //       ),
                          //       Container(
                          //         width: 80.w,
                          //         height: 80.h,
                          //         decoration: BoxDecoration(
                          //           color: Colors.white,
                          //           borderRadius: BorderRadius.circular(15),
                          //         ),
                          //         child: Image.asset(
                          //           AssetsPath.stateImage,
                          //           width: 54.w,
                          //           height: 44.h,
                          //           fit: BoxFit.scaleDown,
                          //         ),
                          //       ),
                          //     ],
                          //   ),
                          // ),
                          // SpiritualServiceWidget(),
                          // SevaComingsoon(),
                          // GestureDetector(
                          //   onTap: () => context.push(Routes.sevaListScreen),
                          //   child: Padding(
                          //     padding: const EdgeInsets.all(8.0),
                          //     child: Container(
                          //       height: size.height * 0.2,
                          //       width: size.width,
                          //       decoration: BoxDecoration(
                          //           image: const DecorationImage(
                          //               image: AssetImage(
                          //                 AssetsPath.sevaBanner,
                          //               ),
                          //               fit: BoxFit.fill),
                          //           color: Colors.black,
                          //           borderRadius: BorderRadius.circular(12)),
                          //       child: Padding(
                          //         padding: const EdgeInsets.all(12.0),
                          //         child: Stack(
                          //           children: [
                          //             SizedBox(
                          //               width: size.width / 2 - 20,
                          //               child: Column(
                          //                 crossAxisAlignment:
                          //                     CrossAxisAlignment.start,
                          //                 children: [
                          //                   Text(
                          //                     "Book a Seva and ",
                          //                     style: Theme.of(context)
                          //                         .extension<
                          //                             TextStyleThemeExtension>()
                          //                         ?.bold14!
                          //                         .copyWith(
                          //                             color: Colors.white,
                          //                             fontSize: 22),
                          //                   ),
                          //                   RichText(
                          //                     textAlign: TextAlign.start,
                          //                     text: TextSpan(
                          //                       children: [
                          //                         TextSpan(
                          //                           text: 'Get ',
                          //                           style: Theme.of(context)
                          //                               .extension<
                          //                                   TextStyleThemeExtension>()
                          //                               ?.medium20!
                          //                               .copyWith(
                          //                                   color:
                          //                                       Colors.white,
                          //                                   fontSize: 20),
                          //                         ),
                          //                         TextSpan(
                          //                           text: '20%',
                          //                           style: Theme.of(context)
                          //                               .extension<
                          //                                   TextStyleThemeExtension>()
                          //                               ?.medium20!
                          //                               .copyWith(
                          //                                   color:
                          //                                       Colors.white,
                          //                                   fontSize: 24),
                          //                         ),
                          //                         TextSpan(
                          //                           text: ' off ',
                          //                           style: Theme.of(context)
                          //                               .extension<
                          //                                   TextStyleThemeExtension>()
                          //                               ?.medium20!
                          //                               .copyWith(
                          //                                   color:
                          //                                       Colors.white,
                          //                                   fontSize: 18),
                          //                         ),
                          //                       ],
                          //                     ),
                          //                   ),
                          //                   10.hGap,
                          //                   Text("Use Code : Daiv20 ",
                          //                       style: Theme.of(context)
                          //                           .extension<
                          //                               TextStyleThemeExtension>()
                          //                           ?.greyRegular10!
                          //                           .copyWith(
                          //                               color: Colors.grey,
                          //                               fontSize: 12))
                          //                 ],
                          //               ),
                          //             ),
                          //             Positioned(
                          //               bottom: 10,
                          //               right: 20,
                          //               child: CommonElevatedButton(
                          //                 label: "Book",
                          //                 width: 100,
                          //                 height: 40,
                          //               ),
                          //             )
                          //           ],
                          //         ),
                          //       ),
                          //     ),
                          //   ),
                          // ),
                          // SevaCategoryWidget(),
                          SevaCategoryWidget(),
                          24.hGap,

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
                                          widget
                                              .exploreTemple!.content.isNotEmpty
                                      ? Padding(
                                          padding: EdgeInsets.only(
                                              left: 18.w, top: 10.h),
                                          child:
                                              BlocBuilder<SevaBloc, SevaState>(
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
      // child: BlocConsumer<SevaBloc, SevaState>(
      //   listener: (context, state) {
      //     if (state is ExploreTempleDataFetchedState) {
      //       exploreTemples = state.templeExplores;
      //     }
      //     print('iamg ${UserDetails.instance?.image}');
      //   },
      //   builder: (context, state) {
      //   },
      // ),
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
