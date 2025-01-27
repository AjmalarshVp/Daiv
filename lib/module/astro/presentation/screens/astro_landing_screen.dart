import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/astro/data/models/rashi_model.dart';
import 'package:daiv/module/profile/data/domain/profile_repository_impl.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_bloc.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_event.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_state.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/network/network_service.dart';
import '../../../../utils/constants/routes_name.dart';
import '../../domain/astro_repository_impl.dart';
import '../bloc/astro_bloc.dart';
import '../bloc/astro_event.dart';
import '../widgets/calender_widget.dart';
import '../widgets/heroscopre_widgets.dart';
import '../widgets/panchan_widget.dart';

class AstroLandingScreen extends StatefulWidget {
  const AstroLandingScreen({super.key, this.needBack = false});

  final bool needBack;

  @override
  State<AstroLandingScreen> createState() => _AstroLandingScreenState();
}

class _AstroLandingScreenState extends State<AstroLandingScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedTabIndex = 0;
  final tabs = ['Horoscope', 'Panchang', 'Calendar'];

  RashiModel? currSelectedRashi;
  late String zodiac;
  late AstroBloc _bloc;

  String selectedDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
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
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);

    return MultiBlocProvider(
      providers: [
        BlocProvider<AstroBloc>(
          create: (_) => _bloc,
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
        child: CustomScaffold(
          appBar: CustomAppBar(
            title: widget.needBack ? 'Astro' : '',
            leadingWidth: widget.needBack ? null : 190.w,
            leadingWidget: widget.needBack
                ? null
                : GestureDetector(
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
                                  if (state.userProfile.profilePicturePath !=
                                      null)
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
                                  backgroundImage:
                                      AssetImage(AssetsPath.daivLogo),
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
                            border: Border.all(color: const Color(0xffF7F7F7)),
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
                              _bloc.add(FetchAstroPanchangEvent(date));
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
                      // if (state is AstroPanchangLoadedState ||
                      //     state is AstroPredictionLoadedState)
                      Expanded(
                        child: TabBarView(
                          controller: _tabController,
                          children: const [
                            HeroScopeWidgets(),
                            PanchangWidget(),
                            CalenderWidget()
                          ],
                        ),
                      )
                      // else
                      //   const CircularProgressIndicator(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
