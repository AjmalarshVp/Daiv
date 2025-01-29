import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/home_screen/presentation/widgets/spiritual_service_widget.dart';
import 'package:daiv/module/profile/data/domain/profile_repository_impl.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_bloc.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_event.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_state.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/all_deity_model.dart';
import 'package:daiv/module/seva/data/explore_temple_model.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/module/seva/presentation/widgets/seva_category_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/temple_explore_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/curr_user_model.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:daiv/module/seva/presentation/widgets/seva_comingsoon.dart';

class SevaLandingScreen extends StatefulWidget {
  const SevaLandingScreen({super.key});

  @override
  State<SevaLandingScreen> createState() => _SevaLandingScreenState();
}

class _SevaLandingScreenState extends State<SevaLandingScreen> {
  TempleExploreModel? exploreTemples;
  AllDeityModel? allDeityResponse;
  String userName = '';
  String profileImage = '';

  late final SevaBloc _sevaBloc;
  late final ProfileBloc _profileBloc;

  @override
  void initState() {
    super.initState();
    _sevaBloc = SevaBloc(SevaRepositoryImpl())
      ..add(GetAllExploreTempleEvent())
      ..add(GetAllDeitiesEvent());
    _profileBloc = ProfileBloc(profileRepository: ProfileRepository())
      ..add(FetchUserProfileEvent());
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return MultiBlocProvider(
      providers: [
        BlocProvider<SevaBloc>(
          create: (context) => _sevaBloc,
        ),
        BlocProvider<ProfileBloc>(
          create: (context) => _profileBloc,
        ),
      ],
      child: MultiBlocListener(
          listeners: [
            BlocListener<SevaBloc, SevaState>(
              listener: (context, state) {
                if (state is ExploreTempleDataFetchedState) {
                  exploreTemples = state.templeExplores;
                }
                if (state is AllDeitiesFetchedState) {
                  allDeityResponse = state.allDeities;
                }
              },
            ),
            BlocListener<ProfileBloc, ProfileState>(
              listener: (context, state) {
                if (state is UserProfileFetchedState) {
                  userName = state.userProfile.fullName ?? '';
                  profileImage = state.userProfile.profilePicturePath ?? '';
                }
              },
            ),
          ],
          child: BlocBuilder<SevaBloc, SevaState>(
            builder: (context, state) {
              return CustomScaffold(
                appBar: CustomAppBar(
                  title: '',
                  leadingWidth: 190.w,
                  leadingWidget: GestureDetector(
                    onTap: () {
                      context.push(Routes.profileLandingPage);
                    },
                    child: Row(
                      children: [
                        BlocBuilder<ProfileBloc, ProfileState>(
                          builder: (context, state) {
                            if (state is UserProfileFetchedState) {
                              return Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  10.wGap,
                                  if (state.userProfile.profilePicturePath != null)
                                    CircleAvatar(
                                      radius: 23,
                                      backgroundImage: NetworkImage(
                                          state.userProfile.profilePicturePath),
                                    )
                                  else
                                    const CircleAvatar(
                                      radius: 23,
                                      backgroundImage:
                                      AssetImage(AssetsPath.daivLogo),
                                    ),
                                ],
                              );
                            }
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                10.wGap,
                                const CircleAvatar(
                                  radius: 23,
                                  backgroundImage: AssetImage(AssetsPath.daivLogo),
                                ),
                              ],
                            );
                          },
                        ),
                        10.wGap,
                        BlocBuilder<ProfileBloc, ProfileState>(
                          builder: (context, state) {
                            if (state is UserProfileFetchedState) {
                              return Text(
                                "Hi, ${state.userProfile.fullName ?? ''}",
                                style: Theme.of(context)
                                    .extension<TextStyleThemeExtension>()
                                    ?.medium16!
                                    .copyWith(
                                  color: Colors.black,
                                ),
                              );
                            }
                            return Text(
                              "Hi, ",
                              style: Theme.of(context)
                                  .extension<TextStyleThemeExtension>()
                                  ?.medium16!
                                  .copyWith(
                                color: Colors.black,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  notificationIcon: true,
                  searchIcon: true,
                  cartIcon: false,
                  // action: [
                  //   GestureDetector(
                  //       onTap: () {
                  //         context.push(Routes.globalSearchScreen);
                  //       },
                  //       child: CustomSvgIcons(icon: SvgIcons.searchIcon)),
                  //   15.wGap,
                  //   CustomSvgIcons(icon: SvgIcons.notificationIcon),
                  //   15.wGap,
                  // ],
                ),

                // CustomAppBar(
                //   backGroundColor: Colors.white,
                //   leadingWidth: 190.w,
                //   leadingWidget: GestureDetector(
                //     onTap: () {
                //       context.push(Routes.profileLandingPage).then((v) {
                //         _profileBloc.add(FetchUserProfileEvent());
                //       });
                //     },
                //     child: Row(
                //       children: [
                //         10.wGap,
                //         if (UserDetails.instance?.image?.isNotEmpty ?? false)
                //           CircleAvatar(
                //             radius: 23,
                //             backgroundImage:
                //                 NetworkImage(UserDetails.instance?.image ?? ''),
                //           )
                //         else
                //           const CircleAvatar(
                //             radius: 23,
                //             backgroundImage: AssetImage(AssetsPath.daivLogo),
                //           ),
                //         10.wGap,
                //         SizedBox(
                //           width: 120.w,
                //           child: Text(
                //             "Hi, ${(UserDetails.instance?.name ?? '')}",
                //             style: Theme.of(context)
                //                 .extension<TextStyleThemeExtension>()
                //                 ?.medium16!
                //                 .copyWith(
                //                     color: Colors.black,
                //                     overflow: TextOverflow.ellipsis),
                //           ),
                //         ),
                //       ],
                //     ),
                //   ),
                //   title: '',
                //   notificationIcon: true,
                //   searchIcon: true,
                //   cartIcon: true,
                // ),
                body: SafeArea(
                  child: Stack(
                    children: [
                      Container(
                        height: size.height,
                        width: size.width,
                        decoration: const BoxDecoration(
                            image: DecorationImage(
                                image: AssetImage(AssetsPath.bg),
                                fit: BoxFit.fill)),
                      ),
                      SingleChildScrollView(
                        child: Column(
                          children: [

                            SpiritualServiceWidget(),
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
                            10.hGap,
                            if (exploreTemples != null)
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      left: 15,
                                      right: 10,
                                    ),
                                    child: CommonSeeMoreListTile(
                                      txt: 'Explore Temples',
                                      seeMoreText: 'Show More',
                                      isSeeMore: true,
                                      onTap: () {
                                        context.push(
                                          Routes.allExploreTempleScreen,
                                          extra: exploreTemples,
                                        );
                                      },
                                    ),
                                  ),
                                  SizedBox(
                                    height: size.height * 0.487,
                                    child: BlocProvider<SevaBloc>.value(
                                      value: _sevaBloc,
                                      child: TempleExploreWidget(
                                        temples: exploreTemples!.content,
                                      ),
                                    ),
                                  )
                                ],
                              )
                            else
                              const Center(child: CircularProgressIndicator()),
                            10.hGap,
                            if (allDeityResponse != null)
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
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
                                ],
                              )
                            else
                              const Center(child: CircularProgressIndicator()),
                          ],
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
