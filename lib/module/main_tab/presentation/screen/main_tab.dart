import 'package:app_links/app_links.dart';
import 'package:daiv/core/fcm/fcm_token.dart';
import 'package:daiv/core/fcm/notification_service.dart';
import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/module/astro/presentation/screens/astro_landing_screen.dart';
import 'package:daiv/module/home_screen/data/banner_model.dart';
import 'package:daiv/module/home_screen/domain/home_repository.dart';
import 'package:daiv/module/home_screen/presentation/bloc/home_bloc.dart';
import 'package:daiv/module/home_screen/presentation/screen/home_screen.dart';
import 'package:daiv/module/language/presentation/bloc/change_language_bloc.dart';
import 'package:daiv/module/main_tab/presentation/bloc/main_tab_bloc.dart';
import 'package:daiv/module/main_tab/presentation/widgets/motion-tab-bar.dart';
import 'package:daiv/module/main_tab/presentation/widgets/motion-tab-controller.dart';
import 'package:daiv/module/media/presentation/screens/media_lp.dart';
import 'package:daiv/module/profile/data/domain/profile_repository_impl.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_bloc.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_event.dart';
import 'package:daiv/module/reels/presentation/screens/reels_landing_page.dart';
import 'package:daiv/module/seva/presentation/screens/seva_landing_screen.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class MainTab extends StatefulWidget {
  const MainTab({super.key, this.index = 0});

  final int index;

  @override
  MainTabState createState() => MainTabState();
}

class MainTabState extends State<MainTab> with TickerProviderStateMixin {
  final AppLinks appLinks = AppLinks();

  late MotionTabBarController _motionTabBarController;
  late MainTabBloc _bloc;
  late HomeBloc _homeBloc;

  final SecureStorage prefs = SecureStorage();
  final FireBasePushNotification notification = FireBasePushNotification();

  Future<void> checkFcmToken() async {
    String? fcmToKen = await prefs.read(key: SecureStorageEnum.fcmToken.name);
    if (fcmToKen == null || fcmToKen.isEmpty) {
      await FcmToken().sendFcm();
    }
  }

  @override
  void initState() {
    super.initState();
    _homeBloc = HomeBloc(HomeRepository())..add(GetBanner());
    _bloc = MainTabBloc();

    appLinks.uriLinkStream
        .listen((uri) => _bloc.add(InitiateDeepLink(data: uri)));

    _motionTabBarController = MotionTabBarController(
      initialIndex: widget.index,
      length: 5,
      vsync: this,
    );

    checkFcmToken();

    notification.permissionRequest();
    notification.initialize();
  }

  String homeIcon = SvgIcons.homeIcon;
  String homeIconText = '';
  List<HomeBanner> banner = [];
  bool isLoading = true;

  @override
  void dispose() {
    super.dispose();
    _motionTabBarController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;
    return Scaffold(
      bottomNavigationBar: BlocBuilder<ChangeLanguageBloc, ChangeLanguageState>(
        builder: (context, state) {
          if (state is NewLanguageSelectedState) {
            homeIcon = SvgIcons.astroIcon;
            homeIconText = appLocalization.astro;
            print(homeIconText);
            print(homeIconText);
          }
          return MotionTabBar(
            controller: _motionTabBarController,
            initialSelectedTab: "Home",
            // appLocalization.home,
            useSafeArea: true,
            labels: const ["Home", "Astro", "Clips", "Media", "Seva"],
            icons: [
              SvgIcons.homeIcon,
              SvgIcons.astroIcon,
              SvgIcons.shanIocn,
              SvgIcons.samajIocn,
              SvgIcons.sevaIcon,
              // SvgIcons.storeIcon,
            ],
            badges: const [],
            tabSize: 60,
            tabBarHeight: 65,
            textStyle: const TextStyle(
              fontSize: 12,
              color: Colors.black,
              fontWeight: FontWeight.w500,
            ),
            tabIconColor:
                _motionTabBarController.index == 0 ? null : Colors.black,
            tabIconSize: 28.0,
            tabIconSelectedSize: 26.0,
            tabSelectedColor: const Color(0xffECECEC),
            tabIconSelectedColor:
                _motionTabBarController.index == 0 ? null : Colors.black,
            tabBarColor: Colors.white,
            onTabItemSelected: (int value) {
              setState(() {
                _motionTabBarController.index = value;
              });
            },
            labelsAppLocalization: [
              appLocalization.home,
              appLocalization.astro,
              appLocalization.clips,
              appLocalization.mesevadia,
              appLocalization.seva,
            ],
          );
        },
      ),
      body: MultiBlocProvider(
        providers: [
          BlocProvider<MainTabBloc>(create: (BuildContext context) => _bloc),
          BlocProvider<HomeBloc>(create: (BuildContext context) => _homeBloc),
          BlocProvider<ProfileBloc>(
              create: (BuildContext context) => ProfileBloc(
                    profileRepository: ProfileRepository(),
                  )..add(FetchUserProfileEvent())),
        ],
        child: BlocListener<MainTabBloc, MainBlocState>(
          listener: (context, state) {
            if (state is RouteByDeepLinkState) {
              while (context.canPop()) {
                context.pop();
              }
              if (state.extra == '') {
                context.push(state.path);
              } else {
                context.push(state.path, extra: state.extra);
              }
            }
          },
          child: TabBarView(
            physics: const NeverScrollableScrollPhysics(),
            // swipe navigation handling is not supported
            controller: _motionTabBarController,
            children: [
              BlocListener<HomeBloc, HomeState>(
                listener: (context, state) {
                  if (state is BannerState) {
                    isLoading = false;
                    banner = state.banner;
                  }
                  if (state is HomeErrorState) {
                    isLoading = false;
                    banner = [];
                  }
                },
                child: BlocBuilder<HomeBloc, HomeState>(
                  builder: (context, state) {
                    return HomeScreen(
                      banner: banner,
                      isLoadingBanner: isLoading,
                    );
                  },
                ),
              ),
              const AstroLandingScreen(),
              const ReelsLandingPage(),
              const MediaLandingPage(),
              const SevaLandingScreen(),
              // StoreLandingScreen(),
            ],
          ),
        ),
      ),
    );
  }
}
