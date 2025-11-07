import 'dart:io';

import 'package:app_links/app_links.dart';
import 'package:daiv/core/fcm/fcm_token.dart';
import 'package:daiv/core/fcm/notification_service.dart';
import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/astro/data/models/astro_panchang_model.dart';
import 'package:daiv/module/astro/domain/astro_repository_impl.dart';
import 'package:daiv/module/astro/presentation/bloc/astro_bloc.dart';
import 'package:daiv/module/astro/presentation/bloc/astro_event.dart';
import 'package:daiv/module/astro/presentation/bloc/astro_state.dart';
import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/module/astro/presentation/screens/astro_landing_screen.dart';
import 'package:daiv/module/home_screen/data/banner_model.dart';
import 'package:daiv/module/home_screen/domain/home_repository.dart';
import 'package:daiv/module/home_screen/presentation/bloc/home_bloc.dart';
import 'package:daiv/module/home_screen/presentation/screen/home_screen.dart';
import 'package:daiv/module/language/presentation/bloc/change_language_bloc.dart';
import 'package:daiv/module/main_tab/presentation/argument/main_tab_argument.dart';
import 'package:daiv/module/main_tab/presentation/bloc/main_tab_bloc.dart';
import 'package:daiv/module/main_tab/presentation/widgets/motion-tab-bar.dart';
import 'package:daiv/module/main_tab/presentation/widgets/motion-tab-controller.dart';
import 'package:daiv/module/media/presentation/screens/media_lp.dart';
import 'package:daiv/module/profile/data/domain/profile_repository_impl.dart';
import 'package:daiv/module/profile/presentation/bloc/edit_profile_bloc.dart';
import 'package:daiv/module/profile/presentation/bloc/edit_profile_event.dart';
import 'package:daiv/module/pujari/presentation/bloc/pujari_bloc.dart';
import 'package:daiv/module/pujari/presentation/bloc/pujari_bloc.dart';
import 'package:daiv/module/reels/presentation/screens/reels_landing_page.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/explore_temple_model.dart';
import 'package:daiv/module/seva/data/temple_explore_model.dart';
import 'package:daiv/module/seva/presentation/screens/seva_landing_screen.dart';
import 'package:daiv/module/store/landing_page/presentation/screens/store_landing_screen.dart';
import 'package:daiv/module/temple/domain/temple_repo_impl.dart';
import 'package:daiv/module/temple/model/local_temple.dart';
import 'package:daiv/module/temple/presentation/bloc/temple_bloc.dart';
import 'package:daiv/module/temple/presentation/usecase/hive_helper.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/enums.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';

import '../../../seva/domain/seva_repository_impl.dart';
import '../../../store/landing_page/data/model/purohit_category_model.dart';
import '../../../store/landing_page/data/model/samagiri_model.dart';
import '../../../store/landing_page/domain/repository/store_landing_page_api_impl.dart';
import '../../../store/landing_page/presentation/bloc/banner/banner_bloc.dart';
import '../../../temple/presentation/screens/create_temple/presentation/bloc/create_temple_bloc.dart';

class MainTab extends StatefulWidget {
  const MainTab({super.key, this.args});

  final MainTabArgument? args;

  @override
  MainTabState createState() => MainTabState();
}

class MainTabState extends State<MainTab> with TickerProviderStateMixin {
  final AppLinks appLinks = AppLinks();

  late MotionTabBarController _motionTabBarController;
  late MainTabBloc _bloc;
  late HomeBloc _homeBloc;
  late AstroBloc _astroBloc;
  final NetworkService networkService = NetworkService();
  String selectedDate = DateFormat('dd/MM/yyyy').format(DateTime.now());

  final SecureStorage prefs = SecureStorage();
  final FireBasePushNotification notification = FireBasePushNotification();

  // Future<void> checkFcmToken() async {
  //   String? fcmToKen = await prefs.read(key: SecureStorageEnum.fcmToken.name);
  //   if (fcmToKen == null || fcmToKen.isEmpty) {
  //     await FcmToken().sendFcm();
  //   }
  // }

  late CreateTempleBloc _createTempleBloc;
  final List<String> selectedIndex = [];

  @override
  void initState() {
    super.initState();
    authCheck();
    videoUrl = widget.args?.url ?? "";
    if (HiveHelper.getSelectedFiles().length < 5) {
      _createTempleBloc = CreateTempleBloc(repository: TempleRepoImpl())
        ..add(GetAllDeity(isFirst: true));
    } else {
      _createTempleBloc = CreateTempleBloc(repository: TempleRepoImpl());
    }

    _homeBloc = HomeBloc(HomeRepository())..add(GetHomeBanner());
    _bloc = MainTabBloc();

    appLinks.uriLinkStream
        .listen((uri) => _bloc.add(InitiateDeepLink(data: uri)));

    _motionTabBarController = MotionTabBarController(
      initialIndex: widget.args!.index,
      length: 6,
      vsync: this,
    );

    // checkFcmToken();

    notification.permissionRequest();
    notification.initialize();
  }

  authCheck() async {
    await AuthService.initialize();
  }

  String homeIcon = SvgIcons.homeIcon;
  String homeIconText = '';
  List<HomeBanner> banner = [];
  bool isLoading = true;
  bool isSevaLoading = true;
  TempleExploreModel? exploreTemples;
  AstroPanchang? panchangData;
  List<String> panchangList = [];
  bool isPanchnagDataLoading = false;
  List<ProductCategory>? productCategories = [];
  List<PurohitCategoryData>? purohitCategories = [];
  bool isSamaGriLoading = true;
  bool isPujariLoading = true;
  String? videoUrl;

  @override
  void dispose() {
    super.dispose();
    _motionTabBarController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print("..............videoUrl.......${widget.args?.url}");
    print("..............videoUrl.......${widget.args?.index}");
    print("..............videoUrl...3....${videoUrl}");
    final appLocalization = AppLocalizations.of(context)!;
    return Scaffold(
      bottomNavigationBar: BlocBuilder<ChangeLanguageBloc, ChangeLanguageState>(
        builder: (context, state) {
          if (state is NewLanguageSelectedState) {
            homeIcon = SvgIcons.astroIcon;
            homeIconText = appLocalization.astro;
          }
          return MotionTabBar(
            index: widget.args!.index,
            controller: _motionTabBarController,
            initialSelectedTab: "Home",
            // appLocalization.home,
            useSafeArea: true,
            labels: const [
              "Home",
              "Astro",
              "Clips",
              "Media",
              "Seva",
              "Store",
            ],
            icons: [
              SvgIcons.homeIcon,
              SvgIcons.astroIcon,
              SvgIcons.shanIocn,
              SvgIcons.samajIocn,
              SvgIcons.sevaIcon,
              SvgIcons.storeIcon,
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
              videoUrl = "";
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
              appLocalization.store
            ],
          );
        },
      ),
      body: MultiBlocProvider(
        providers: [
          BlocProvider<SevaBloc>(
            create: (context) => SevaBloc(SevaRepositoryImpl())
              ..add(GetAllExploreTempleEvent())
              ..add(GetAllDeitiesEvent()),
          ),
          BlocProvider<CreateTempleBloc>(
              create: (BuildContext context) => _createTempleBloc),
          BlocProvider<MainTabBloc>(create: (BuildContext context) => _bloc),
          BlocProvider<HomeBloc>(create: (BuildContext context) => _homeBloc),
          BlocProvider<ProfileBloc>(
              create: (BuildContext context) => ProfileBloc(
                    profileRepository: ProfileRepository(),
                  )..add(FetchUserProfileEvent())),
          BlocProvider<AstroBloc>(
            create: (context) => AstroBloc(
                astroRepository: AstroRepositoryImpl(NetworkService()))
              ..add(FetchAstroPanchangEvent(selectedDate)),
          ),
          BlocProvider(
            create: (context) =>
                BannerBloc(storeLandingApi: StoreLandingApiImpl())
                  ..add(GetSamaGri())
                  ..add(GetPurohit()),
          ),
        ],
        child: MultiBlocListener(
          listeners: [
            BlocListener<MainTabBloc, MainBlocState>(
              listener: (context, state) {
                if (state is RouteByDeepLinkState) {
                  while (context.canPop()) {
                    context.pop();
                  }
                  if(state.path == 'reelScreen'){
                    _motionTabBarController.animateTo(2);
                  } else if (state.extra == '') {
                    context.push(state.path);
                  }  else {
                    context.push(state.path, extra: state.extra);
                  }
                }
              },
            ),
            BlocListener<CreateTempleBloc, CreateTempleState>(
              listener: (context, state) async {
                if (state is GetDeityState) {
                  for (var i in state.allDeity) {
                    selectedIndex.addAll(
                        state.allDeity.map((e) => e.parentId.toString()));
                  }

                  HiveHelper.saveSelectedDeities(
                      selectedIndex.map((e) => int.parse(e)).toList());

                  // isDownloding = false;
                  // _createTempleBloc.add(ConfigTemple(ids: selectedIndex));
                }
              },
            ),
            BlocListener<BannerBloc, BannerState>(
              listener: (context, state) {
                if (state is SamaGriList) {
                  isSamaGriLoading = false;
                  productCategories = state.productCategories;
                }
                if (state is PurohitCategoryList) {
                  isPujariLoading = false;
                  purohitCategories = state.purohitCategories;
                }
              },
            )
          ],
          child: TabBarView(
            physics: const NeverScrollableScrollPhysics(),
            // swipe navigation handling is not supported
            controller: _motionTabBarController,
            children: [
              MultiBlocListener(
                listeners: [
                  BlocListener<HomeBloc, HomeState>(
                    listener: (context, state) {
                      if (state is BannerHomeState) {
                        isLoading = false;
                        banner = state.banner;
                      }
                      if (state is HomeErrorState) {
                        isLoading = false;
                        banner = [];
                      }
                    },
                  ),
                  BlocListener<SevaBloc, SevaState>(
                    listener: (context, state) {
                      if (state is ExploreTempleDataFetchedState) {
                        isSevaLoading = false;
                        // exploreTemples = null;
                        exploreTemples = state.templeExplores;
                      }
                      if (state is AllDeitiesFetchedState) {
                        // allDeityResponse = null;
                        // allDeityResponse = state.allDeities;
                      }

                      // findLanguage();
                    },
                  ),
                  BlocListener<AstroBloc, AstroState>(
                      listener: (context, state) {
                    if (state is AstroPanchangLoadedState) {
                      panchangData = state.panchang;
                      isPanchnagDataLoading = true;
                      panchangList.add(panchangData!.tithi);
                      panchangList.add(panchangData!.nakshatra);
                      panchangList.add(panchangData!.paksha);
                      panchangList.add(panchangData!.yoga);
                    }
                  }),
                  BlocListener<HomeBloc, HomeState>(
                    listener: (context, state) {
                      if (state is BannerHomeState) {
                        isLoading = false;
                        banner = state.banner;
                      }
                      if (state is HomeErrorState) {
                        isLoading = false;
                        banner = [];
                      }
                    },
                  ),
                ],
                child: BlocBuilder<AstroBloc, AstroState>(
                    builder: (context, state) {
                  return BlocBuilder<HomeBloc, HomeState>(
                    builder: (context, state) {
                      return BlocBuilder<SevaBloc, SevaState>(
                        builder: (context, state) {
                          return HomeScreen(
                            banner: banner,
                            isLoadingBanner: isLoading,
                            exploreTemple: exploreTemples,
                            sevaLoading: isSevaLoading,
                            panchangData: panchangData,
                            isPanchnagDataLoading: isPanchnagDataLoading,
                          );
                        },
                      );
                    },
                  );
                }),
              ),
              AstroLandingScreen(
                panchangData: panchangData,
              ),
              ReelsLandingPage(
                initialReelUrl: videoUrl ?? "",
                id: widget.args?.id ?? 0,
                isLiked: widget.args?.isLiked ?? false,
                count: widget.args?.count ?? 0,
                bookId: widget.args?.bookId ?? 0,
              ),
              MediaLandingPage(
                panchangData: panchangData,
              ),
              BlocBuilder<SevaBloc, SevaState>(
                builder: (context, state) {
                  return SevaLandingScreen(
                    panchangData: panchangData,
                    exploreTemple: exploreTemples,
                    sevaLoading: isSevaLoading,
                  );
                },
              ),
              BlocBuilder<BannerBloc, BannerState>(
                builder: (context, state) {
                  return StoreLandingScreen(
                    panchangData: panchangData,
                    isStoreLoading: isSamaGriLoading,
                    isPujariLoading: isSamaGriLoading,
                    productCategories: productCategories,
                    purohitCategories: purohitCategories,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<(String, String)> downloadAndSaveFile(
    String audioUrl,
    String fileName,
    int deityId,
    String imageUrl,
    List<String> imageList,
  ) async {
    LocalTemple? existingFile = HiveHelper.getFileByDeityId(deityId);

    if (existingFile != null &&
        ((fileName.contains("beejMantra") &&
                existingFile.beejMantraPath.isNotEmpty) ||
            (fileName.contains("stotra") &&
                existingFile.stotraPath.isNotEmpty))) {
      print("$fileName already exists in Hive. Skipping download.");
      return fileName.contains("beejMantra")
          ? (existingFile.beejMantraPath, existingFile.imagePath)
          : (existingFile.stotraPath, existingFile.imagePath);
    }

    Directory appDocDir = await getApplicationDocumentsDirectory();
    String audioPath = "${appDocDir.path}/$fileName";
    String mainImagePath = '${appDocDir.path}/$deityId.jpg';
    List<String> downloadedImagePaths = [];

    try {
      // Download audio file
      var response = await Dio().download(audioUrl, audioPath,
          onReceiveProgress: (received, total) {
        if (total <= 0) {
          // downloadPercentageWithMessage = '';
          return;
        }
        final percentage = (received / total * 100).toStringAsFixed(0);
        print('percentage: $percentage');
        setState(() {
          if (fileName.contains('beejMantra')) {
            // downloadPercentageWithMessage =
            'Setting up Beej Mantra $percentage%';
          } else if (fileName.contains('stotra')) {
            // downloadPercentageWithMessage = 'Setting up Stotra $percentage%';
          } else {
            // downloadPercentageWithMessage = 'Creating your temple $percentage%';
          }
        });
      });

      // Download main image
      var imageRes = await Dio().download(imageUrl, mainImagePath);

      // Download additional images
      for (int i = 0; i < imageList.length; i++) {
        final imageUrl = imageList[i];
        final localPath = '${appDocDir.path}/$deityId-extra-$i.jpg';
        final extraRes = await Dio().download(imageUrl, localPath);
        if (extraRes.statusCode == 200) {
          downloadedImagePaths.add(localPath);
        } else {
          print('Failed to download extra image: $imageUrl');
        }
      }

      if (response.statusCode == 200 && imageRes.statusCode == 200) {
        LocalTemple newFile = LocalTemple(
          id: deityId,
          beejMantraPath: fileName.contains("beejMantra")
              ? audioPath
              : (existingFile?.beejMantraPath ?? ""),
          stotraPath: fileName.contains("stotra")
              ? audioPath
              : (existingFile?.stotraPath ?? ""),
          imagePath: mainImagePath,
          extraImagePaths: downloadedImagePaths,
        );
        await HiveHelper.saveFile(newFile);
        return (audioPath, mainImagePath);
      } else {
        throw Exception("Failed to download $fileName or image");
      }
    } catch (e) {
      print("Error downloading $fileName: $e");
      return ("", "");
    }
  }
}
