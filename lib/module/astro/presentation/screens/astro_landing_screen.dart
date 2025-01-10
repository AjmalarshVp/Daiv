import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/astro/data/models/rashi_model.dart';
import 'package:daiv/module/profile/data/domain/profile_repository_impl.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_bloc.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_event.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_state.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/curr_user_model.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../../core/network/network_service.dart';
import '../../../../utils/constants/routes_name.dart';
import '../../data/models/astro_panchang_model.dart';
import '../../data/models/astro_prediction_model.dart';
import '../../domain/astro_repository_impl.dart';
import '../bloc/astro_bloc.dart';
import '../bloc/astro_event.dart';
import '../bloc/astro_state.dart';

class AstroLandingScreen extends StatefulWidget {
  const AstroLandingScreen({super.key});

  @override
  State<AstroLandingScreen> createState() => _AstroLandingScreenState();
}

class _AstroLandingScreenState extends State<AstroLandingScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  final tabs = ['Horoscope', 'Panchang', 'Calendar'];
  List<RashiModel> rashiList = [
    RashiModel(rashiName: 'Aries', icon: AssetsPath.ariesIcon),
    RashiModel(rashiName: 'Taurus', icon: AssetsPath.taurusIcon),
    RashiModel(rashiName: 'Gemini', icon: AssetsPath.geminiIcon),
    RashiModel(rashiName: 'Cancer', icon: AssetsPath.cancerIcon),
    RashiModel(rashiName: 'Leo', icon: AssetsPath.leoIcon),
    RashiModel(rashiName: 'Virgo', icon: AssetsPath.virgoIcon),
    RashiModel(rashiName: 'Libra', icon: AssetsPath.libraIcon),
    RashiModel(rashiName: 'Scorpio', icon: AssetsPath.scorpioIcon),
    RashiModel(rashiName: 'Sagittarius', icon: AssetsPath.sagittariusIcon),
    RashiModel(rashiName: 'Capricorn', icon: AssetsPath.capricornIcon),
    RashiModel(rashiName: 'Aquarius', icon: AssetsPath.aquariusIcon),
    RashiModel(rashiName: 'Pisces', icon: AssetsPath.piscesIcon),
  ];

  bool isRashiSelected = false;
  RashiModel? currSelectedRashi;
  late String zodiac;
  late AstroBloc _bloc;

  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  String selectedDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  final Set<DateTime> _markedDays = {
    DateTime(2024, 12, 5),
    DateTime(2024, 12, 10),
    DateTime(2024, 12, 28),
  };

  String userName = '';
  String profileImage = '';

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: tabs.length, vsync: this);
    _bloc = AstroBloc(astroRepository: AstroRepositoryImpl(NetworkService()))
      ..add(FetchAstroPanchangEvent(selectedDate));
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final zodiac = currSelectedRashi?.rashiName ?? '';

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);

    return MultiBlocProvider(
        providers: [
          BlocProvider<AstroBloc>(
            create: (_) => _bloc,
      providers: [
        BlocProvider<AstroBloc>(
          create: (_) =>
              AstroBloc(astroRepository: AstroRepositoryImpl(NetworkService())),
        ),
        BlocProvider<ProfileBloc>(
          create: (_) => ProfileBloc(
            profileRepository: ProfileRepository(),
          )..add(FetchUserProfileEvent()),
        ),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<ProfileBloc, ProfileState>(
            listener: (context, state) {
              if (state is UserProfileFetchedState) {
                userName = state.userProfile.fullName ?? '';
                profileImage = state.userProfile.profilePicturePath ?? '';
                print('profile picture path $profileImage');
              }
            },
          ),
        ],
        child: BlocBuilder<AstroBloc, AstroState>(builder: (context, state) {
          print("Current state: $state");
          if (state is AstroPanchangLoadingState) {
            print("AstroPanchangLoadingState triggered");
            return CustomScaffold(
              appBar: CustomAppBar(
                title: userName,
                // title: BlocBuilder<ProfileBloc, ProfileState>(
                //   builder: (context, state) {
                //     if (state is UserProfileFetchedState) {
                //       return Text(
                //         "Hi, ${state.userProfile.fullName ?? ''}",
                //         style: Theme.of(context)
                //             .extension<TextStyleThemeExtension>()
                //             ?.medium16!
                //             .copyWith(
                //           color: Colors.black,
                //         ),
                //       );
                //     }
                //     return Text(
                //       "Hi, ",
                //       style: Theme.of(context)
                //           .extension<TextStyleThemeExtension>()
                //           ?.medium16!
                //           .copyWith(
                //         color: Colors.black,
                //       ),
                //     );
                //   },
                // ),
                leadingWidget: GestureDetector(
                  onTap: () {
                    context.push(Routes.profileLandingPage);
                  },
                  child: BlocBuilder<ProfileBloc, ProfileState>(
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
                ),
                searchIcon: true,
                notificationIcon: true,
              ),
              backgroundColor: Colors.white,
              body: Stack(
                children: [
                  Image.asset(
                    AssetsPath.signUpCover,
                    fit: BoxFit.cover,
                    width: double.maxFinite,
                    height: size.height,
                  ),
                  const Center(
                    child: CircularProgressIndicator(),
                  ),
                ],
              ),
            );
          }
          if (state is AstroPanchangErrorState) {
            print("AstroPanchangErrorState: ${state.message}");
            return Center(child: Text('Error: ${state.message}'));
          }
          if (state is AstroPanchangLoadedState) {
            print("AstroPanchangLoadedState: ${state.panchang}");
          }
          return CustomScaffold(
            appBar: CustomAppBar(
              title: '',
              titleWidget: BlocBuilder<ProfileBloc, ProfileState>(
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
              leadingWidget: GestureDetector(
                onTap: () {
                  context.push(Routes.profileLandingPage);
                },
                child: BlocBuilder<ProfileBloc, ProfileState>(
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
                              backgroundImage: AssetImage(AssetsPath.daivLogo),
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
              ),
              action: [
                GestureDetector(
                    onTap: () {
                      context.push(Routes.globalSearchScreen);
                    },
                    child: CustomSvgIcons(icon: SvgIcons.searchIcon)),
                15.wGap,
                CustomSvgIcons(icon: SvgIcons.notificationIcon),
                15.wGap,
              ],
            ),
            backgroundColor: Colors.white,
            body: Stack(
              children: [
                Image.asset(
                  AssetsPath.signUpCover,
                  fit: BoxFit.cover,
                  width: double.maxFinite,
                  height: size.height,
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Colors.white54,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: const EdgeInsets.all(3),
                          child: TabBar(
                            tabAlignment: TabAlignment.fill,
                            controller: _tabController,
                            dividerColor:
                                const Color(0xffF7F7F7).withOpacity(0.02),
                            labelColor: theme.primaryColor,
                            labelStyle: theme
                                .extension<TextStyleThemeExtension>()!
                                .bold14,
                            unselectedLabelStyle: theme
                                .extension<TextStyleThemeExtension>()!
                                .bold14
                                ?.copyWith(color: const Color(0xFF8D8E9F)),
                            unselectedLabelColor: theme
                                .extension<BottomNavigationBarThemeData>()
                                ?.unselectedItemColor,
                            indicatorWeight: 0,
                            indicator: BoxDecoration(
                              border:
                                  Border.all(color: const Color(0xffF7F7F7)),
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  color:
                                      const Color(0xFF000000).withOpacity(0.14),
                                  blurRadius: 3,
                                  spreadRadius: 1,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            indicatorSize: TabBarIndicatorSize.tab,
                            indicatorColor: Colors.grey,
                            indicatorPadding: EdgeInsets.zero,
                            padding: EdgeInsets.zero,
                            labelPadding: EdgeInsets.zero,
                            onTap: (index) {
                              if (index == 1) {
                                // Check if the second tab is selected
                                final date =
                                    selectedDate; // Ensure this is available in the scope
                                print("Fetching Panchang data for date: $date");

                                // Dispatch event to AstroBloc for fetching Panchang data
                                context
                                    .read<AstroBloc>()
                                    .add(FetchAstroPanchangEvent(date));
                              }
                            },
                            tabs: List.generate(
                              tabs.length,
                              (index) => Tab(
                                text: tabs[index],
                              ),
                            ),
                          ),
                        ),
                        10.hGap,
                        Expanded(
                          child: TabBarView(
                            controller: _tabController,
                            children: [
                              SingleChildScrollView(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Visibility(
                                      visible: !isRashiSelected &&
                                          currSelectedRashi == null,
                                      child: Row(
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              boxShadow: [
                                                BoxShadow(
                                                  color: theme.primaryColor
                                                      .withOpacity(0.1),
                                                  spreadRadius: 1,
                                                  blurRadius: 9,
                                                ),
                                              ],
                                            ),
                                            child: CustomSvgIcons(
                                              icon: SvgIcons.layerIcon,
                                              height: 65,
                                            ),
                                          ),
                                          Text(
                                            'Select your Rashi',
                                            style: style.bold16,
                                          ),
                                        ],
                                      ),
                                    ),
                                    if (isRashiSelected &&
                                        currSelectedRashi != null)
                                      Container(
                                        width: double.maxFinite,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          color: Colors.white,
                                          boxShadow: [
                                            BoxShadow(
                                              color: const Color(0xFF000000)
                                                  .withOpacity(0.14),
                                              blurRadius: 3,
                                              spreadRadius: 1,
                                              offset: const Offset(0, 5),
                                            ),
                                          ],
                                        ),
                                        padding: const EdgeInsets.all(8),
                                        child: Column(
                                          children: [
                                            Row(
                                              children: [
                                                Container(
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: theme
                                                            .primaryColor
                                                            .withOpacity(0.1),
                                                        spreadRadius: 1,
                                                        blurRadius: 9,
                                                      ),
                                                    ],
                                                  ),
                                                  child: CustomSvgIcons(
                                                    icon: SvgIcons.layerIcon,
                                                    height: 65,
                                                  ),
                                                ),
                                                Text(
                                                  currSelectedRashi
                                                          ?.rashiName ??
                                                      '',
                                                  style: style.bold16,
                                                ),
                                                const Spacer(),
                                                GestureDetector(
                                                  onTap: () => setState(() {
                                                    currSelectedRashi = null;
                                                    isRashiSelected = false;
                                                    context
                                                        .read<AstroBloc>()
                                                        .add(
                                                          FetchAstroPredictionEvent(
                                                            zodiac: zodiac,
                                                            date: selectedDate,
                                                          ),
                                                        );
                                                  }),
                                                  child: Text(
                                                    'Want to change rashi?',
                                                    style: style.medium14
                                                        ?.copyWith(
                                                      color: theme.primaryColor,
                                                      decoration: TextDecoration
                                                          .underline,
                                                      decorationColor:
                                                          theme.primaryColor,
                                                    ),
                                                  ),
                                                )

                                                // GestureDetector(
                                                //   onTap: () => setState(() {
                                                //     currSelectedRashi = null;
                                                //     isRashiSelected = false;
                                                //     context
                                                //         .read<
                                                //             AstroPredictionBloc>()
                                                //         .add(
                                                //             FetchAstroPrediction(
                                                //           zodiac: zodiac,
                                                //           date: selectedDate,
                                                //         ));
                                                //   }),
                                                //   child: Text(
                                                //     'Want to change rashi?',
                                                //     style: style.medium14
                                                //         ?.copyWith(
                                                //       color:
                                                //           theme.primaryColor,
                                                //       decoration:
                                                //           TextDecoration
                                                //               .underline,
                                                //       decorationColor:
                                                //           theme.primaryColor,
                                                //     ),
                                                //   ),
                                                // ),
                                              ],
                                            ),
                                            Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                CustomSvgIcons(
                                                  icon:
                                                      currSelectedRashi?.icon ??
                                                          '',
                                                  height: 40,
                                                ),
                                                10.wGap,

                                                Expanded(
                                                  child: PredictionText(
                                                    textExtractor:
                                                        (prediction) =>
                                                            prediction
                                                                .totalScoreText,
                                                    // Example
                                                    style: style.medium14,
                                                  ),
                                                )
                                                // Expanded(
                                                //   child: BlocConsumer<AstroPredictionBloc, AstroPredictionState>(
                                                //     listener: (context, state) {
                                                //       if (state is AstroPredictionErrorState) {
                                                //         ScaffoldMessenger.of(context).showSnackBar(
                                                //           SnackBar(content: Text(state.message)),
                                                //         );
                                                //       }
                                                //     },
                                                //     builder: (context, state) {
                                                //       if (state is AstroPredictionLoadedState) {
                                                //         return Text(
                                                //           state.prediction.totalScoreText,
                                                //           style: style.medium14,
                                                //         );
                                                //       } else if (state is AstroPredictionLoadingState) {
                                                //         return CircularProgressIndicator();
                                                //       } else if (state is AstroPredictionErrorState) {
                                                //         return Text(
                                                //           'Error: ${state.message}',
                                                //           style: style.medium14?.copyWith(color: Colors.red),
                                                //         );
                                                //       } else {
                                                //         return Text(
                                                //           'Select a Rashi to view predictions.',
                                                //           style: style.medium14,
                                                //         );
                                                //       }
                                                //     },
                                                //   ),
                                                // ),
                                              ],
                                            ),
                                            10.hGap,
                                            GestureDetector(
                                              onTap: () => context.push(
                                                Routes.astroDetailsScreen,
                                                extra: {
                                                  'zodiac': (currSelectedRashi
                                                              ?.rashiName ??
                                                          '')
                                                      .toUpperCase(),
                                                  'icon': (currSelectedRashi
                                                          ?.icon ??
                                                      ''), // Pass the icon name here
                                                },
                                              ).whenComplete(() => setState(() {
                                                    currSelectedRashi = null;
                                                    isRashiSelected = false;
                                                    context
                                                        .read<AstroBloc>()
                                                        .add(
                                                          FetchAstroPredictionEvent(
                                                            zodiac: (currSelectedRashi
                                                                        ?.rashiName ??
                                                                    '')
                                                                .toUpperCase(), // Convert zodiac to uppercase
                                                            date:
                                                                selectedDate, // Pass the desired date
                                                          ),
                                                        );
                                                  })),
                                              child: Container(
                                                alignment: Alignment.center,
                                                width: double.maxFinite,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: Colors.black
                                                          .withOpacity(0.14),
                                                      blurRadius: 2,
                                                      spreadRadius: 2,
                                                      offset:
                                                          const Offset(1, 3),
                                                    ),
                                                  ],
                                                ),
                                                padding:
                                                    const EdgeInsets.all(15),
                                                child: Text(
                                                  'View Details',
                                                  style: style.bold14,
                                                ),
                                              ),
                                            ),
                                            10.hGap,
                                          ],
                                        ),
                                      )
                                    else
                                      SizedBox(
                                        height: size.height * 0.47,
                                        child: GridView.builder(
                                            shrinkWrap: true,
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            itemCount: rashiList.length,
                                            gridDelegate:
                                                const SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount: 4,
                                              crossAxisSpacing: 10,
                                              mainAxisSpacing: 10,
                                              childAspectRatio: 0.7,
                                            ),
                                            itemBuilder: (ctx, idx) =>
                                                //     GestureDetector(
                                                //   onTap: () {
                                                //     setState(() {
                                                //       currSelectedRashi =
                                                //           rashiList[idx];
                                                //       isRashiSelected = true;
                                                //     });
                                                //
                                                //     context
                                                //         .read<AstroPredictionBloc>()
                                                //         .add(
                                                //           FetchAstroPrediction(
                                                //             zodiac: (currSelectedRashi
                                                //                         ?.rashiName ??
                                                //                     '')
                                                //                 .toUpperCase(),
                                                //             // Convert zodiac to uppercase
                                                //             date:
                                                //                 selectedDate, // Pass the desired date
                                                //           ),
                                                //         );
                                                //
                                                //     print(currSelectedRashi
                                                //             ?.rashiName ??
                                                //         '');
                                                //
                                                //     print((currSelectedRashi
                                                //             ?.rashiName ??
                                                //         ''));
                                                //     print(selectedDate);
                                                //     print("rashi selected");
                                                //   },
                                                //   child: BlocListener<
                                                //       AstroPredictionBloc,
                                                //       AstroPredictionState>(
                                                //     listener: (context, state) {
                                                //       if (state
                                                //           is AstroPredictionLoadedState) {
                                                //         // Access and print the fetched response
                                                //         final prediction =
                                                //             state.prediction;
                                                //         print(
                                                //             "Fetched Prediction:");
                                                //         print(
                                                //             "Total Score Text: ${prediction.totalScoreText}");
                                                //         print(
                                                //             "Lucky Color: ${prediction.luckyColor}");
                                                //         print(
                                                //             "Lucky Numbers: ${prediction.luckyNumbers}");
                                                //         print(
                                                //             "Health Aspect: ${prediction.health.splitResponse}");
                                                //         // Add other details to print as required
                                                //       } else if (state
                                                //           is AstroPredictionErrorState) {
                                                //         print(
                                                //             "Error fetching prediction: ${state.message}");
                                                //       }
                                                //     },
                                                //     child: Column(
                                                //       mainAxisSize:
                                                //           MainAxisSize.min,
                                                //       children: [
                                                //         Container(
                                                //           width: 85,
                                                //           height: 85,
                                                //           decoration: BoxDecoration(
                                                //             borderRadius:
                                                //                 BorderRadius
                                                //                     .circular(15),
                                                //             color: Colors.white,
                                                //             boxShadow: [
                                                //               BoxShadow(
                                                //                 color: Colors.black
                                                //                     .withOpacity(
                                                //                         0.14),
                                                //                 blurRadius: 2,
                                                //                 spreadRadius: 2,
                                                //                 offset:
                                                //                     const Offset(
                                                //                         1, 3),
                                                //               ),
                                                //             ],
                                                //           ),
                                                //           child: Image.asset(
                                                //             rashiList[idx].icon,
                                                //             height: 20,
                                                //             fit: BoxFit.contain,
                                                //           ),
                                                //         ),
                                                //         5.hGap,
                                                //         Text(rashiList[idx]
                                                //             .rashiName),
                                                //       ],
                                                //     ),
                                                //   ),
                                                // ),
                                                GestureDetector(
                                                  onTap: () {
                                                    setState(() {
                                                      currSelectedRashi =
                                                          rashiList[idx];
                                                      isRashiSelected = true;
                                                    });

                                                    // Dispatch FetchAstroPredictionEvent using the common AstroBloc
                                                    context
                                                        .read<AstroBloc>()
                                                        .add(
                                                          FetchAstroPredictionEvent(
                                                            zodiac: (currSelectedRashi
                                                                        ?.rashiName ??
                                                                    '')
                                                                .toUpperCase(), // Convert zodiac to uppercase
                                                            date:
                                                                selectedDate, // Pass the desired date
                                                          ),
                                                        );

                                                    print(currSelectedRashi
                                                            ?.rashiName ??
                                                        '');
                                                    print((currSelectedRashi
                                                            ?.rashiName ??
                                                        ''));
                                                    print(selectedDate);
                                                    print("rashi selected");
                                                  },
                                                  child: BlocListener<AstroBloc,
                                                      AstroState>(
                                                    listener: (context, state) {
                                                      if (state
                                                          is AstroPredictionLoadedState) {
                                                        final prediction =
                                                            state.prediction;
                                                        print(
                                                            "Fetched Prediction:");
                                                        print(
                                                            "Total Score Text: ${prediction.totalScoreText}");
                                                        print(
                                                            "Lucky Color: ${prediction.luckyColor}");
                                                        print(
                                                            "Lucky Numbers: ${prediction.luckyNumbers}");
                                                        print(
                                                            "Health Aspect: ${prediction.health.splitResponse}");
                                                      } else if (state
                                                          is AstroErrorState) {
                                                        print(
                                                            "Error fetching prediction: ${state.message}");
                                                      }
                                                    },
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        Container(
                                                          width: 85,
                                                          height: 85,
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        15),
                                                            color: Colors.white,
                                                            boxShadow: [
                                                              BoxShadow(
                                                                color: Colors
                                                                    .black
                                                                    .withOpacity(
                                                                        0.14),
                                                                blurRadius: 2,
                                                                spreadRadius: 2,
                                                                offset:
                                                                    const Offset(
                                                                        1, 3),
                                                              ),
                                                            ],
                                                          ),
                                                          child: Image.asset(
                                                            rashiList[idx].icon,
                                                            height: 20,
                                                            fit: BoxFit.contain,
                                                          ),
                                                        ),
                                                        5.hGap,
                                                        Text(rashiList[idx]
                                                            .rashiName),
                                                      ],
                                                    ),
                                                  ),
                                                )),
                                      ),
                                    10.hGap,
                                    Row(
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            boxShadow: [
                                              BoxShadow(
                                                color: theme.primaryColor
                                                    .withOpacity(0.1),
                                                spreadRadius: 1,
                                                blurRadius: 9,
                                              ),
                                            ],
                                          ),
                                          child: CustomSvgIcons(
                                            icon: SvgIcons.layerIcon,
                                            height: 65,
                                          ),
                                        ),
                                        Text(
                                          'Explore Sacred Signs',
                                          style: style.bold16,
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            padding: const EdgeInsets.all(14),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    Image.asset(
                                                      GifPath.chakraImage,
                                                      height: 25,
                                                      fit: BoxFit.cover,
                                                      width: 25,
                                                    ),
                                                    8.wGap,
                                                    Expanded(
                                                      child: Text(
                                                        'Spin the Bhagya chakra',
                                                        style: style.bold12,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                8.hGap,
                                                Text(
                                                  '"Unlock Mudras & Coupons or reveal what the day holds for you with divine guidance & blessigns."',
                                                  style: style
                                                      .regular14lightGrey
                                                      ?.copyWith(
                                                    fontSize: 13,
                                                  ),
                                                ),
                                                12.hGap,
                                                CommonElevatedButton(
                                                  label: 'Try your luck!',
                                                  // width: 90,
                                                  height: 30,
                                                  labelTStyle:
                                                      style.medium12?.copyWith(
                                                    color: Colors.white,
                                                  ),
                                                ),
                                                8.hGap,
                                              ],
                                            ),
                                          ),
                                        ),
                                        10.wGap,
                                        Expanded(
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            padding: const EdgeInsets.all(14),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    Image.asset(
                                                      GifPath.tarotCard,
                                                      height: 25,
                                                      fit: BoxFit.cover,
                                                      width: 25,
                                                    ),
                                                    8.wGap,
                                                    Expanded(
                                                      child: Text(
                                                        'Get a Divine Message',
                                                        style: style.bold12,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                8.hGap,
                                                Text(
                                                  '"Choose a card or number to uncover the guidance, blessings, or insights the universe has for you"',
                                                  style: style
                                                      .regular14lightGrey
                                                      ?.copyWith(
                                                    fontSize: 13,
                                                  ),
                                                ),
                                                12.hGap,
                                                CommonElevatedButton(
                                                  label: 'Try your luck!',
                                                  // width: 90,
                                                  height: 30,
                                                  labelTStyle:
                                                      style.medium12?.copyWith(
                                                    color: Colors.white,
                                                  ),
                                                ),
                                                8.hGap,
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    10.hGap,
                                    Container(
                                      width: double.maxFinite,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      padding: const EdgeInsets.all(10),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          10.hGap,
                                          Container(
                                            width: double.maxFinite,
                                            padding: const EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                              color: Colors.white,
                                              boxShadow: [
                                                BoxShadow(
                                                  color: const Color(0xFF000000)
                                                      .withOpacity(0.14),
                                                  blurRadius: 3,
                                                  spreadRadius: 1,
                                                  offset: const Offset(0, 5),
                                                ),
                                              ],
                                            ),
                                            child: BlocBuilder<AstroBloc,
                                                AstroState>(
                                              buildWhen: (pre, cur) {
                                                return (cur
                                                    is AstroPanchangLoadedState);
                                              },
                                              builder: (context, state) {
                                                if (state
                                                    is AstroPanchangLoadedState) {
                                                  return Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Text(
                                                            'Panchang',
                                                            style: style.bold16,
                                                          ),
                                                          const Icon(
                                                              CupertinoIcons
                                                                  .forward),
                                                        ],
                                                      ),
                                                      10.hGap,
                                                      PanchangText(
                                                        textExtractor:
                                                            (panchang) => state
                                                                .panchang.date,
                                                        style: style.bold14,
                                                        defaultMessage: "",
                                                      ),
                                                      5.hGap,
                                                      PanchangText(
                                                        textExtractor:
                                                            (panchang) => state
                                                                .panchang
                                                                .paksha,
                                                        style: style.regular14
                                                            ?.copyWith(
                                                          color: theme
                                                              .primaryColor,
                                                        ),
                                                        defaultMessage: "",
                                                      ),
                                                      10.hGap,
                                                      Row(
                                                        children: [
                                                          Expanded(
                                                            child: Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .all(10),
                                                              decoration:
                                                                  BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            14),
                                                                color: Colors
                                                                    .white,
                                                                border:
                                                                    Border.all(
                                                                  color: theme
                                                                      .disabledColor
                                                                      .withOpacity(
                                                                          0.3),
                                                                ),
                                                                gradient:
                                                                    LinearGradient(
                                                                  begin: Alignment
                                                                      .centerLeft,
                                                                  end: Alignment
                                                                      .center,
                                                                  colors: [
                                                                    const Color(
                                                                            0xFF63FF14)
                                                                        .withOpacity(
                                                                            0.1),
                                                                    Colors.white
                                                                        .withOpacity(
                                                                            0.3),
                                                                  ],
                                                                ),
                                                              ),
                                                              child: Column(
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Text(
                                                                    'Shubh Muhurat',
                                                                    style: style
                                                                        .bold14
                                                                        ?.copyWith(
                                                                      color: const Color(
                                                                          0xFF63FF14),
                                                                    ),
                                                                  ),
                                                                  7.hGap,
                                                                  PanchangText(
                                                                    textExtractor:
                                                                        (panchang) {
                                                                      final start =
                                                                          panchang.amritKaal?.start ??
                                                                              "";
                                                                      final end =
                                                                          panchang.amritKaal?.end ??
                                                                              "";
                                                                      return (start.isNotEmpty &&
                                                                              end.isNotEmpty)
                                                                          ? "$start $end"
                                                                          : start.isNotEmpty
                                                                              ? start
                                                                              : end;
                                                                    },
                                                                    style: style
                                                                        .regular14lightGrey,
                                                                    defaultMessage:
                                                                        "",
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                          10.wGap,
                                                          Expanded(
                                                            child: Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .all(10),
                                                              decoration:
                                                                  BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            14),
                                                                color: Colors
                                                                    .white,
                                                                border:
                                                                    Border.all(
                                                                  color: theme
                                                                      .disabledColor
                                                                      .withOpacity(
                                                                          0.3),
                                                                ),
                                                                gradient:
                                                                    LinearGradient(
                                                                  begin: Alignment
                                                                      .centerLeft,
                                                                  end: Alignment
                                                                      .center,
                                                                  colors: [
                                                                    Colors.red
                                                                        .withOpacity(
                                                                            0.1),
                                                                    Colors.white
                                                                        .withOpacity(
                                                                            0.3),
                                                                  ],
                                                                ),
                                                              ),
                                                              child: Column(
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Text(
                                                                    'Rahu Kaal',
                                                                    style: style
                                                                        .bold14
                                                                        ?.copyWith(
                                                                      color: Colors
                                                                          .red,
                                                                    ),
                                                                  ),
                                                                  7.hGap,
                                                                  PanchangText(
                                                                    textExtractor:
                                                                        (panchang) =>
                                                                            "${panchang.rahuKaal}",
                                                                    style: style
                                                                        .regular14lightGrey,
                                                                    defaultMessage:
                                                                        "",
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  );
                                                } else {
                                                  return const SizedBox
                                                      .shrink();
                                                }
                                              },
                                            ),
                                          ),
                                          15.hGap,
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              SingleChildScrollView(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    PanchangText(
                                      textExtractor: (panchang) =>
                                          "${panchang.day}",
                                      style: style.bold16,
                                      defaultMessage: "",
                                    ),
                                    PanchangText(
                                      textExtractor: (panchang) =>
                                          "${panchang.date}",
                                      style: style.regular14,
                                      defaultMessage: "",
                                    ),
                                    10.hGap,
                                    Container(
                                      width: double.maxFinite,
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(14),
                                        color: Colors.white,
                                        boxShadow: [
                                          BoxShadow(
                                            color: const Color(0xFF000000)
                                                .withOpacity(0.14),
                                            blurRadius: 3,
                                            spreadRadius: 1,
                                            offset: const Offset(0, 5),
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        children: [
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  'Tithi',
                                                  style: style.bold14?.copyWith(
                                                    color: theme.primaryColor,
                                                  ),
                                                ),
                                              ),
                                              const Text('-'),
                                              10.wGap,
                                              Expanded(
                                                child: PanchangText(
                                                  textExtractor: (panchang) =>
                                                      "${panchang.tithi}",
                                                  style:
                                                      style.regular14lightGrey,
                                                  defaultMessage: "",
                                                ),
                                              )
                                            ],
                                          ),
                                          10.hGap,
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  'Nakshathra',
                                                  style: style.bold14?.copyWith(
                                                    color: theme.primaryColor,
                                                  ),
                                                ),
                                              ),
                                              const Text('-'),
                                              10.wGap,
                                              Expanded(
                                                  child: PanchangText(
                                                textExtractor: (panchang) =>
                                                    "${panchang.nakshatra}",
                                                style: style.regular14lightGrey,
                                                defaultMessage: "",
                                              )),
                                            ],
                                          ),
                                          10.hGap,
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  'Paksha',
                                                  style: style.bold14?.copyWith(
                                                    color: theme.primaryColor,
                                                  ),
                                                ),
                                              ),
                                              const Text('-'),
                                              10.wGap,
                                              Expanded(
                                                  child: PanchangText(
                                                textExtractor: (panchang) =>
                                                    "${panchang.paksha}",
                                                style: style.regular14lightGrey,
                                                defaultMessage: "",
                                              )),
                                            ],
                                          ),
                                          10.hGap,
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  'Karma',
                                                  style: style.bold14?.copyWith(
                                                    color: theme.primaryColor,
                                                  ),
                                                ),
                                              ),
                                              const Text('-'),
                                              10.wGap,
                                              Expanded(
                                                  child: PanchangText(
                                                textExtractor: (panchang) =>
                                                    "${panchang.karma}",
                                                style: style.regular14lightGrey,
                                                defaultMessage: "",
                                              )),
                                            ],
                                          ),
                                          10.hGap,
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  'Yoga',
                                                  style: style.bold14?.copyWith(
                                                    color: theme.primaryColor,
                                                  ),
                                                ),
                                              ),
                                              const Text('-'),
                                              10.wGap,
                                              Expanded(
                                                  child: PanchangText(
                                                textExtractor: (panchang) =>
                                                    "${panchang.yoga}",
                                                style: style.regular14lightGrey,
                                                defaultMessage: "",
                                              )),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    10.hGap,
                                    Container(
                                      width: double.maxFinite,
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(14),
                                        color: Colors.white,
                                        boxShadow: [
                                          BoxShadow(
                                            color: const Color(0xFF000000)
                                                .withOpacity(0.14),
                                            blurRadius: 3,
                                            spreadRadius: 1,
                                            offset: const Offset(0, 5),
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Sun Position',
                                            style: style.bold16,
                                          ),
                                          10.hGap,
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Container(
                                                  padding:
                                                      const EdgeInsets.all(10),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            14),
                                                    color: Colors.white,
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: const Color(
                                                                0xFF000000)
                                                            .withOpacity(0.14),
                                                        blurRadius: 3,
                                                        spreadRadius: 1,
                                                        offset:
                                                            const Offset(0, 5),
                                                      ),
                                                    ],
                                                  ),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Container(
                                                        decoration:
                                                            BoxDecoration(
                                                                boxShadow: [
                                                              BoxShadow(
                                                                color: const Color(
                                                                        0xFF000000)
                                                                    .withOpacity(
                                                                        0.14),
                                                                blurRadius: 3,
                                                                spreadRadius: 1,
                                                                offset:
                                                                    const Offset(
                                                                        0, 5),
                                                              ),
                                                            ],
                                                                shape: BoxShape
                                                                    .circle),
                                                        child: CustomSvgIcons(
                                                          icon: SvgIcons
                                                              .sunriseIcon,
                                                          height: 30,
                                                        ),
                                                      ),
                                                      7.hGap,
                                                      PanchangText(
                                                        textExtractor: (panchang) =>
                                                            "${panchang.sunPosition.start}",
                                                        style: style.bold14,
                                                        defaultMessage: "",
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              10.wGap,
                                              Expanded(
                                                child: Container(
                                                  padding:
                                                      const EdgeInsets.all(10),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            14),
                                                    color: Colors.white,
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: const Color(
                                                                0xFF000000)
                                                            .withOpacity(0.14),
                                                        blurRadius: 3,
                                                        spreadRadius: 1,
                                                        offset:
                                                            const Offset(0, 5),
                                                      ),
                                                    ],
                                                  ),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Container(
                                                        decoration:
                                                            BoxDecoration(
                                                                boxShadow: [
                                                              BoxShadow(
                                                                color: const Color(
                                                                        0xFF000000)
                                                                    .withOpacity(
                                                                        0.14),
                                                                blurRadius: 3,
                                                                spreadRadius: 1,
                                                                offset:
                                                                    const Offset(
                                                                        0, 5),
                                                              ),
                                                            ],
                                                                shape: BoxShape
                                                                    .circle),
                                                        child: CustomSvgIcons(
                                                          icon: SvgIcons
                                                              .sunsetIcon,
                                                          height: 30,
                                                        ),
                                                      ),
                                                      7.hGap,
                                                      PanchangText(
                                                        textExtractor: (panchang) =>
                                                            "${panchang.sunPosition.end}",
                                                        style: style.bold14,
                                                        defaultMessage: "",
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    10.hGap,
                                    Container(
                                      width: double.maxFinite,
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(14),
                                        color: Colors.white,
                                        boxShadow: [
                                          BoxShadow(
                                            color: const Color(0xFF000000)
                                                .withOpacity(0.14),
                                            blurRadius: 3,
                                            spreadRadius: 1,
                                            offset: const Offset(0, 5),
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Moon Position',
                                            style: style.bold16,
                                          ),
                                          10.hGap,
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Container(
                                                  padding:
                                                      const EdgeInsets.all(10),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            14),
                                                    color: Colors.white,
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: const Color(
                                                                0xFF000000)
                                                            .withOpacity(0.14),
                                                        blurRadius: 3,
                                                        spreadRadius: 1,
                                                        offset:
                                                            const Offset(0, 5),
                                                      ),
                                                    ],
                                                  ),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Container(
                                                        decoration:
                                                            BoxDecoration(
                                                                boxShadow: [
                                                              BoxShadow(
                                                                color: const Color(
                                                                        0xFF000000)
                                                                    .withOpacity(
                                                                        0.14),
                                                                blurRadius: 3,
                                                                spreadRadius: 1,
                                                                offset:
                                                                    const Offset(
                                                                        0, 5),
                                                              ),
                                                            ],
                                                                shape: BoxShape
                                                                    .circle),
                                                        child: CustomSvgIcons(
                                                          icon: SvgIcons
                                                              .moonriseIcon,
                                                          height: 30,
                                                        ),
                                                      ),
                                                      7.hGap,
                                                      PanchangText(
                                                        textExtractor: (panchang) =>
                                                            "${panchang.moonPosition.start}",
                                                        style: style.bold14,
                                                        defaultMessage: "",
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              10.wGap,
                                              Expanded(
                                                child: Container(
                                                  padding:
                                                      const EdgeInsets.all(10),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            14),
                                                    color: Colors.white,
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: const Color(
                                                                0xFF000000)
                                                            .withOpacity(0.14),
                                                        blurRadius: 3,
                                                        spreadRadius: 1,
                                                        offset:
                                                            const Offset(0, 5),
                                                      ),
                                                    ],
                                                  ),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Container(
                                                        decoration:
                                                            BoxDecoration(
                                                                boxShadow: [
                                                              BoxShadow(
                                                                color: const Color(
                                                                        0xFF000000)
                                                                    .withOpacity(
                                                                        0.14),
                                                                blurRadius: 3,
                                                                spreadRadius: 1,
                                                                offset:
                                                                    const Offset(
                                                                        0, 5),
                                                              ),
                                                            ],
                                                                shape: BoxShape
                                                                    .circle),
                                                        child: CustomSvgIcons(
                                                          icon: SvgIcons
                                                              .moonsetIcon,
                                                          height: 30,
                                                        ),
                                                      ),
                                                      7.hGap,
                                                      PanchangText(
                                                        textExtractor: (panchang) =>
                                                            "${panchang.moonPosition.end}",
                                                        style: style.bold14,
                                                        defaultMessage: "",
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    10.hGap,
                                    Container(
                                      width: double.maxFinite,
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(14),
                                        gradient: LinearGradient(
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                          colors: [
                                            const Color(0xFF63FF14)
                                                .withOpacity(0.2),
                                            const Color(0xFFFFFFFF)
                                                .withOpacity(0.2),
                                          ],
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: const Color(0xFF000000)
                                                .withOpacity(0.14),
                                            blurRadius: 3,
                                            spreadRadius: 1,
                                            offset: const Offset(0, 5),
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Auspicious Timing',
                                            style: style.bold16,
                                          ),
                                          10.hGap,
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Container(
                                                  padding:
                                                      const EdgeInsets.all(10),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            14),
                                                    color: Colors.white,
                                                  ),
                                                  child: Column(
                                                    children: [
                                                      Text(
                                                        'Amrith Kaal',
                                                        style: style.bold14,
                                                      ),
                                                      7.hGap,
                                                      PanchangText(
                                                        textExtractor: (panchang) =>
                                                            "${panchang.amritKaal?.start}",
                                                        style: style
                                                            .regular14lightGrey,
                                                        defaultMessage: "",
                                                      ),
                                                      4.hGap,
                                                      Text(
                                                        'To',
                                                        style: style
                                                            .regular14lightGrey,
                                                      ),
                                                      4.hGap,
                                                      PanchangText(
                                                        textExtractor: (panchang) =>
                                                            "${panchang.amritKaal?.end}",
                                                        style: style
                                                            .regular14lightGrey,
                                                        defaultMessage: "",
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              10.wGap,
                                              Expanded(
                                                child: Container(
                                                  padding:
                                                      const EdgeInsets.all(10),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            14),
                                                    color: Colors.white,
                                                  ),
                                                  child: Column(
                                                    children: [
                                                      Text(
                                                        'Bhrama Muhurat',
                                                        style: style.bold14,
                                                      ),
                                                      7.hGap,

                                                      // First PanchangText for 'start' time
                                                      PanchangText(
                                                        textExtractor: (panchang) =>
                                                            "${panchang.brahmaMuhurta?['start']}",
                                                        style: style
                                                            .regular14lightGrey,
                                                        defaultMessage: "",
                                                      ),
                                                      4.hGap, // Space between elements
                                                      // "To" text in between
                                                      Text(
                                                        'To',
                                                        style: style
                                                            .regular14lightGrey,
                                                      ),
                                                      4.hGap, // Space between elements
                                                      // Second PanchangText for 'end' time
                                                      PanchangText(
                                                        textExtractor: (panchang) =>
                                                            "${panchang.brahmaMuhurta?['end']}",
                                                        style: style
                                                            .regular14lightGrey,
                                                        defaultMessage: "",
                                                      ),

                                                      //
                                                      // PanchangText(
                                                      //   textExtractor: (panchang) {
                                                      //     // Assuming brahmaMuhurta is a Map or an object with start and end properties
                                                      //     final start = panchang.brahmaMuhurta?['start']; // or panchang.brahmaMuhurta.start
                                                      //     final end = panchang.brahmaMuhurta?['end']; // or panchang.brahmaMuhurta.end
                                                      //
                                                      //     // Format the start and end times as you want
                                                      //     return "${start} To\n${end}";
                                                      //   },
                                                      //   style: style.regular14lightGrey,
                                                      //   defaultMessage: "",
                                                      // )
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    10.hGap,
                                    Container(
                                      width: double.maxFinite,
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(14),
                                        gradient: LinearGradient(
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                          colors: [
                                            const Color(0xFFFF0D0D)
                                                .withOpacity(0.2),
                                            const Color(0xFFFFFFFF)
                                                .withOpacity(0.2),
                                          ],
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: const Color(0xFF000000)
                                                .withOpacity(0.14),
                                            blurRadius: 3,
                                            spreadRadius: 1,
                                            offset: const Offset(0, 5),
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Inauspicious Timing',
                                            style: style.bold16,
                                          ),
                                          10.hGap,
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Container(
                                                  padding:
                                                      const EdgeInsets.all(10),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            14),
                                                    color: Colors.white,
                                                  ),
                                                  child: Column(
                                                    children: [
                                                      Text(
                                                        'Gulika Kaal',
                                                        style: style.bold14,
                                                      ),
                                                      7.hGap,
                                                      PanchangText(
                                                        textExtractor:
                                                            (panchang) {
                                                          final timeRange =
                                                              panchang
                                                                  .gulikaKaal;
                                                          if (timeRange
                                                              .contains(
                                                                  " to ")) {
                                                            final parts =
                                                                timeRange.split(
                                                                    " to ");
                                                            return "${parts[0]}\n     To \n${parts[1]}";
                                                          }
                                                          return timeRange; // Fallback if the expected format is not found
                                                        },
                                                        style: style
                                                            .regular14lightGrey,
                                                        defaultMessage: "",
                                                      ),
                                                      ////break reponce with  /n
                                                      // 4.hGap,
                                                      // Text(
                                                      //   'To',
                                                      //   style: style
                                                      //       .regular14lightGrey,
                                                      // ),
                                                      // 4.hGap,
                                                      // PanchangText(
                                                      //   textExtractor: (panchang) => "${panchang.gulikaKaal}",
                                                      //   style: style
                                                      //       .regular14lightGrey,                                                        defaultMessage: "",
                                                      // ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              10.wGap,
                                              Expanded(
                                                child: Container(
                                                  padding:
                                                      const EdgeInsets.all(10),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            14),
                                                    color: Colors.white,
                                                  ),
                                                  child: Column(
                                                    children: [
                                                      Text(
                                                        'Rahu Kaal',
                                                        style: style.bold14,
                                                      ),
                                                      7.hGap,
                                                      PanchangText(
                                                        textExtractor:
                                                            (panchang) {
                                                          final timeRange =
                                                              panchang.rahuKaal;
                                                          if (timeRange
                                                              .contains(
                                                                  " to ")) {
                                                            final parts =
                                                                timeRange.split(
                                                                    " to ");
                                                            return "${parts[0]}\n     To \n${parts[1]}";
                                                          }
                                                          return timeRange; // Fallback if the expected format is not found
                                                        },
                                                        style: style
                                                            .regular14lightGrey,
                                                        defaultMessage: "",
                                                      ),
                                                      // Text(
                                                      //   'To',
                                                      //   style: style
                                                      //       .regular14lightGrey,
                                                      // ),
                                                      // 4.hGap,
                                                      // PanchangText(
                                                      //   textExtractor: (panchang) => "${panchang.rahuKaal}",
                                                      //   style: style
                                                      //       .regular14lightGrey,                                                        defaultMessage: "",
                                                      // ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    10.hGap,
                                  ],
                                ),
                              ),

//abbu end
                              SingleChildScrollView(
                                child: Column(
                                  children: [
                                    Container(
                                      height: size.height * 0.45,
                                      width: double.maxFinite,
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(14),
                                        color: Colors.white,
                                        boxShadow: [
                                          BoxShadow(
                                            color: const Color(0xFF000000)
                                                .withOpacity(0.14),
                                            blurRadius: 3,
                                            spreadRadius: 1,
                                            offset: const Offset(0, 5),
                                          ),
                                        ],
                                      ),
                                      child: TableCalendar(
                                        firstDay: DateTime(2020),
                                        lastDay: DateTime(2030),
                                        focusedDay: _focusedDay,
                                        selectedDayPredicate: (day) =>
                                            isSameDay(_selectedDay, day),
                                        onDaySelected:
                                            (selectedDay, focusedDay) {
                                          setState(() {
                                            _selectedDay = selectedDay;
                                            _focusedDay = focusedDay;
                                          });
                                        },
                                        calendarStyle: CalendarStyle(
                                          defaultTextStyle: const TextStyle(
                                              color: Colors.black,
                                              fontSize: 16),
                                          weekendTextStyle: const TextStyle(
                                              color: Colors.black,
                                              fontSize: 16),
                                          todayDecoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Colors.transparent,
                                            // border: Border.all(
                                            //     color: Colors.grey.shade400, width: 2),
                                            image: DecorationImage(
                                              fit: BoxFit.cover,
                                              image: AssetImage(
                                                  GifPath.selectedDate),
                                            ),
                                          ),
                                          selectedDecoration: BoxDecoration(
                                            color: Colors.brown.shade100,
                                            shape: BoxShape.circle,
                                          ),
                                          markersAlignment:
                                              Alignment.bottomCenter,
                                          markerDecoration: const BoxDecoration(
                                            color: Colors.red,
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                        daysOfWeekStyle: const DaysOfWeekStyle(
                                          weekendStyle:
                                              TextStyle(color: Colors.black),
                                          weekdayStyle:
                                              TextStyle(color: Colors.black),
                                        ),
                                        headerStyle: const HeaderStyle(
                                          formatButtonVisible: false,
                                          titleCentered: true,
                                          titleTextStyle: TextStyle(
                                            color: Colors.black,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 20,
                                          ),
                                          leftChevronIcon: Icon(
                                              Icons.chevron_left,
                                              color: Colors.black),
                                          rightChevronIcon: Icon(
                                              Icons.chevron_right,
                                              color: Colors.black),
                                        ),
                                        calendarBuilders: CalendarBuilders(
                                          markerBuilder:
                                              (context, day, events) {
                                            bool isMarked = _markedDays.any(
                                                (markedDay) =>
                                                    isSameDay(markedDay, day));
                                            if (isMarked) {
                                              return Positioned(
                                                bottom: 5,
                                                child: Container(
                                                  width: 6,
                                                  height: 6,
                                                  decoration:
                                                      const BoxDecoration(
                                                    color: Colors.red,
                                                    shape: BoxShape.circle,
                                                  ),
                                                ),
                                              );
                                            }
                                            return null; // No marker for unmarked days
                                          },
                                        ),
                                      ),
                                    ),
                                    10.hGap,
                                    Container(
                                      width: double.maxFinite,
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(14),
                                        color: Colors.white,
                                        boxShadow: [
                                          BoxShadow(
                                            color: const Color(0xFF000000)
                                                .withOpacity(0.14),
                                            blurRadius: 3,
                                            spreadRadius: 1,
                                            offset: const Offset(0, 5),
                                          ),
                                        ],
                                      ),
                                      child: BlocBuilder<AstroBloc, AstroState>(
                                        buildWhen: (pre, cur) {
                                          return (cur
                                              is AstroPanchangLoadedState);
                                        },
                                        builder: (context, state) {
                                          if (state
                                              is AstroPanchangLoadedState) {
                                            return Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      'Panchang',
                                                      style: style.bold16,
                                                    ),
                                                    const Icon(
                                                        CupertinoIcons.forward),
                                                  ],
                                                ),
                                                10.hGap,
                                                PanchangText(
                                                  textExtractor: (panchang) =>
                                                      state.panchang.date,
                                                  style: style.bold14,
                                                  defaultMessage: "",
                                                ),
                                                5.hGap,
                                                PanchangText(
                                                  textExtractor: (panchang) =>
                                                      state.panchang.paksha,
                                                  style:
                                                      style.regular14?.copyWith(
                                                    color: theme.primaryColor,
                                                  ),
                                                  defaultMessage: "",
                                                ),
                                                10.hGap,
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child: Container(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(10),
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(14),
                                                          color: Colors.white,
                                                          border: Border.all(
                                                            color: theme
                                                                .disabledColor
                                                                .withOpacity(
                                                                    0.3),
                                                          ),
                                                          gradient:
                                                              LinearGradient(
                                                            begin: Alignment
                                                                .centerLeft,
                                                            end: Alignment
                                                                .center,
                                                            colors: [
                                                              const Color(
                                                                      0xFF63FF14)
                                                                  .withOpacity(
                                                                      0.1),
                                                              Colors.white
                                                                  .withOpacity(
                                                                      0.3),
                                                            ],
                                                          ),
                                                        ),
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              'Shubh Muhurat',
                                                              style: style
                                                                  .bold14
                                                                  ?.copyWith(
                                                                color: const Color(
                                                                    0xFF63FF14),
                                                              ),
                                                            ),
                                                            7.hGap,
                                                            PanchangText(
                                                              textExtractor:
                                                                  (panchang) {
                                                                final start = panchang
                                                                        .amritKaal
                                                                        ?.start ??
                                                                    "";
                                                                final end = panchang
                                                                        .amritKaal
                                                                        ?.end ??
                                                                    "";
                                                                return (start
                                                                            .isNotEmpty &&
                                                                        end.isNotEmpty)
                                                                    ? "$start $end"
                                                                    : start.isNotEmpty
                                                                        ? start
                                                                        : end;
                                                              },
                                                              style: style
                                                                  .regular14lightGrey,
                                                              defaultMessage:
                                                                  "",
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    10.wGap,
                                                    Expanded(
                                                      child: Container(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(10),
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(14),
                                                          color: Colors.white,
                                                          border: Border.all(
                                                            color: theme
                                                                .disabledColor
                                                                .withOpacity(
                                                                    0.3),
                                                          ),
                                                          gradient:
                                                              LinearGradient(
                                                            begin: Alignment
                                                                .centerLeft,
                                                            end: Alignment
                                                                .center,
                                                            colors: [
                                                              Colors.red
                                                                  .withOpacity(
                                                                      0.1),
                                                              Colors.white
                                                                  .withOpacity(
                                                                      0.3),
                                                            ],
                                                          ),
                                                        ),
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              'Rahu Kaal',
                                                              style: style
                                                                  .bold14
                                                                  ?.copyWith(
                                                                color:
                                                                    Colors.red,
                                                              ),
                                                            ),
                                                            7.hGap,
                                                            PanchangText(
                                                              textExtractor:
                                                                  (panchang) =>
                                                                      "${panchang.rahuKaal}",
                                                              style: style
                                                                  .regular14lightGrey,
                                                              defaultMessage:
                                                                  "",
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            );
                                          } else {
                                            return const SizedBox.shrink();
                                          }
                                        },
                                      ),
                                    ),
                                    10.hGap,
                                    Row(
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            boxShadow: [
                                              BoxShadow(
                                                color: theme.primaryColor
                                                    .withOpacity(0.1),
                                                spreadRadius: 1,
                                                blurRadius: 9,
                                              ),
                                            ],
                                          ),
                                          child: CustomSvgIcons(
                                            icon: SvgIcons.layerIcon,
                                            height: 65,
                                          ),
                                        ),
                                        Text(
                                          'Upcoming Events',
                                          style: style.bold16,
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      width: double.maxFinite,
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            width: 50,
                                            height: 60,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                              color: Colors.white,
                                            ),
                                            alignment: Alignment.center,
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text('5',
                                                    style:
                                                        style.bold22?.copyWith(
                                                      fontSize: 20,
                                                    )),
                                                Text('Dec',
                                                    style:
                                                        style.bold22?.copyWith(
                                                      fontSize: 20,
                                                    )),
                                              ],
                                            ),
                                          ),
                                          5.wGap,
                                          Expanded(
                                            child: Container(
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(14),
                                                color: Colors.white,
                                              ),
                                              padding: const EdgeInsets.all(10),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12),
                                                    child: Image.network(
                                                      'https://youmeandtrends.com/wp-content/uploads/2016/06/Dancing-Ganesha-God.jpg',
                                                      width: double.maxFinite,
                                                      height: 100,
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                  10.hGap,
                                                  Text(
                                                    'Ganesh Chathurthi',
                                                    style: style.bold16,
                                                  ),
                                                  10.hGap,
                                                  const Text(
                                                    'You will remain influential in modern activities. Everyone will be impressed by your new ideas.',
                                                  ),
                                                  10.hGap,
                                                  CommonElevatedButton(
                                                    label: 'Book Seva',
                                                    height: 30,
                                                    width: 70,
                                                    labelTStyle: style.medium12
                                                        ?.copyWith(
                                                      color: Colors.white,
                                                    ),
                                                    shadow: true,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    10.hGap,
                                    SizedBox(
                                      width: double.maxFinite,
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            width: 50,
                                            height: 60,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                              color: Colors.white,
                                            ),
                                            alignment: Alignment.center,
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text('18',
                                                    style:
                                                        style.bold22?.copyWith(
                                                      fontSize: 20,
                                                    )),
                                                Text('Dec',
                                                    style:
                                                        style.bold22?.copyWith(
                                                      fontSize: 20,
                                                    )),
                                              ],
                                            ),
                                          ),
                                          5.wGap,
                                          Expanded(
                                            child: Container(
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(14),
                                                color: Colors.white,
                                              ),
                                              padding: const EdgeInsets.all(10),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'Ganesh Pooja',
                                                    style: style.bold16,
                                                  ),
                                                  10.hGap,
                                                  const Text(
                                                    'You will remain influential in modern activities. Everyone will be impressed by your new ideas.',
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        }

            // return Center(child: Text("unkonw", style: TextStyle(color: Colors.white, fontSize: 20),)) ;

            ),
      ),
    );
  }
}

class PredictionText extends StatelessWidget {
  final String Function(AstroPrediction prediction) textExtractor;
  final Color Function(AstroPrediction prediction)? colorExtractor;
  final TextStyle? style;
  final String defaultMessage;
  final Widget? loadingWidget;

  const PredictionText({
    Key? key,
    required this.textExtractor,
    this.colorExtractor,
    this.style,
    this.defaultMessage = 'Select a Rashi to view predictions.',
    this.loadingWidget,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AstroBloc, AstroState>(
      listener: (context, state) {
        if (state is AstroErrorState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      builder: (context, state) {
        if (state is AstroPredictionLoadedState) {
          final prediction = state.prediction;
          return Text(
            textExtractor(prediction),
            style: style?.copyWith(
              color:
                  colorExtractor != null ? colorExtractor!(prediction) : null,
            ),
          );
        } else if (state is AstroLoadingState) {
          return loadingWidget ??
              Center(
                child: Text("data"),
              );
          // return loadingWidget ?? CircularProgressIndicator();
        } else if (state is AstroErrorState) {
          return Text(
            'Error: ${state.message}',
            style: style?.copyWith(color: Colors.red),
          );
        } else {
          return Text(
            defaultMessage,
            style: style,
          );
        }
      },
    );
  }
}

class PanchangText extends StatelessWidget {
  final String Function(AstroPanchang panchang) textExtractor;
  final TextStyle? style;
  final String defaultMessage;

  const PanchangText({
    Key? key,
    required this.textExtractor,
    this.style,
    this.defaultMessage = 'No Panchang data available.',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AstroBloc, AstroState>(
      builder: (context, state) {
        if (state is AstroPanchangLoadedState) {
          final panchang = state.panchang;
          return Text(
            textExtractor(panchang),
            style: style,
          );
        } else if (state is AstroErrorState) {
          return Text(
            'Error: ${state.message}',
            style: style?.copyWith(color: Colors.red),
          );
        } else {
          return Text(
            defaultMessage,
            style: style,
          );
        }
      },
    );
  }
}
