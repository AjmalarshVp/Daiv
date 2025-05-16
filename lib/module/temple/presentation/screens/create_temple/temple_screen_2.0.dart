import 'dart:io';
import 'dart:math';
import 'dart:ui';
import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/module/temple/domain/temple_repo_impl.dart';
import 'package:daiv/module/temple/model/get_configured_temple.dart';
import 'package:daiv/module/temple/presentation/bloc/temple_bloc.dart';
import 'package:daiv/module/temple/presentation/screens/create_temple/presentation/screens/create_temple_screen.dart';
import 'package:daiv/module/temple/presentation/widgets/png_card_button.dart';
import 'package:daiv/module/temple/presentation/screens/tooltip.dart';
import 'package:daiv/utils/audio_common_service.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_bottom_sheet.dart';
import 'package:daiv/utils/common_widgets/custom_lottie_animation.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/enums.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/constants/tune_assets.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:daiv/utils/extensions/string_extensions.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:showcaseview/showcaseview.dart';

class TempleScreen extends StatefulWidget {
  const TempleScreen({super.key});

  @override
  State<TempleScreen> createState() => _TempleScreenState();
}

class _TempleScreenState extends State<TempleScreen>
    with TickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  final AudioPlayerService _playerService = AudioPlayerService();
  final ValueNotifier<bool> isPlaying = ValueNotifier<bool>(false);
  final ValueNotifier<int> indexController = ValueNotifier<int>(0);

  late TempleBloc _bloc;
  final TextEditingController _searchMusic = TextEditingController();
  final List<String> selectedIndex = [];
  final ValueNotifier<int> selectedFlower = ValueNotifier<int>(0);
  final ValueNotifier<bool> isMute = ValueNotifier<bool>(false);
  final ValueNotifier<String> sholokaBeej = ValueNotifier<String>('');
  late AnimationController _bellController;
  late AnimationController _artiController;
  late AnimationController _flowerController;

  bool isTutorialComplete = false;
  final GlobalKey _shankKey = GlobalKey();
  final GlobalKey _aartiKey = GlobalKey();
  final GlobalKey _flowerKey = GlobalKey();
  final GlobalKey _bellKey = GlobalKey();

  late PageController _pageController;
  double currentPage = 2.0;
  late PageController _horizontalController = PageController(initialPage: 2);

  int currentHorizontalPage = 2;

  // final List<String> avatarImages = [
  //   AssetsPath.god1,
  //   AssetsPath.god2,
  //   AssetsPath.god3,
  //   AssetsPath.god1,
  //   AssetsPath.god2,
  // ];
  final List<List<String>> verticalImages = [
    [AssetsPath.god1, AssetsPath.god2],
    [
      AssetsPath.god2,
      AssetsPath.god2,
    ],
    [
      AssetsPath.god2,
      AssetsPath.god3,
      AssetsPath.god1,
      AssetsPath.god2,
    ],
    [
      AssetsPath.god2,
      AssetsPath.god3,
      AssetsPath.god1,
      AssetsPath.god2,
    ],
    [
      AssetsPath.god2,
      AssetsPath.god3,
      AssetsPath.god1,
      AssetsPath.god2,
    ],
  ];

  @override
  void initState() {
    _bellController = AnimationController(vsync: this);
    _artiController = AnimationController(vsync: this);
    _flowerController = AnimationController(vsync: this);
    _bloc = TempleBloc(TempleRepoImpl())..add(GetTempleGodEvent());
    _scrollController.addListener(
      () => indexController.value = (_scrollController.offset / 345.w).round(),
    );

    _horizontalController.addListener(() {
      final page = _horizontalController.page?.round() ?? 0;
      if (page != currentHorizontalPage) {
        setState(() {
          currentHorizontalPage = page;
        });

        // Delay scroll until the frame has rendered
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _scrollToAvatar(page);
        });

        // _verticalController.jumpToPage(0);
      }
    });
    _pageController = PageController(
      initialPage: currentPage.toInt(),
      viewportFraction: 0.35, // Show some of left/right
    );
    _pageController.addListener(() {
      setState(() {
        currentPage = _pageController.page ?? currentPage;
      });
    });

    super.initState();
  }

  void _scrollToAvatar(int index) {
    if (!_pageController.hasClients) return;

    double offset =
        (index * 80.0) - (MediaQuery.of(context).size.width / 2) + 40;
    if (offset < 0) offset = 0;

    final maxScroll = _pageController.position.maxScrollExtent;
    if (offset > maxScroll) offset = maxScroll;

    // .animateTo(
    //   offset,
    //   duration: const Duration(milliseconds: 300),
    //   curve: Curves.easeInOut,
    // );
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _searchMusic.dispose();
    _bellController.dispose();
    _artiController.dispose();
    _flowerController.dispose();
    selectedFlower.dispose();
    isMute.dispose();
    _playerService.stopAudio();
    super.dispose();
  }

  Future<File?> getLocalImageFile(String name) async {
    final path = await getLocalImagePath(name);
    final file = File(path);
    return file.existsSync() ? file : null;
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final avatarSpacing = 40.0;

    // List<int> sortedIndices = List.generate(avatarImages.length, (i) => i);
    // sortedIndices.sort((a, b) {
    //   double da = (a - currentPage).abs();
    //   double db = (b - currentPage).abs();
    //   return db.compareTo(da);
    // });
    final appLocalizations = AppLocalizations.of(context)!;
    final style = Theme.of(context).extension<TextStyleThemeExtension>()!;
    return BlocProvider(
      create: (_) => _bloc,
      child: ShowCaseWidget(
        builder: (BuildContext context) {
          return CustomScaffold(
              resizeToAvoidBottomInset: false,
              backgroundColor: Colors.black,
              appBar: PreferredSize(
                preferredSize: const Size.fromHeight(90),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return Material(
                      elevation: 0,
                      color: Colors.transparent,
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final screenWidth = constraints.maxWidth;

                          return GestureDetector(
                            // hoverColor: Colors.transparent,
                            onTap: () async {
                              final SecureStorage storage = SecureStorage();
                              bool val = await storage
                                  .read(
                                      key:
                                          SecureStorageEnum.templeShowCase.name)
                                  .toBool();
                              if (!val) {
                                storage.write(
                                    key: SecureStorageEnum.templeShowCase.name,
                                    value: 'true');
                              }
                              if (context.mounted) {
                                _playerService.stopAudio();
                                isPlaying.value = false;
                                sholokaBeej.value = '';
                                context
                                    .push(Routes.showCaseCreateTempleScreen,
                                        extra: !val)
                                    .then((index) {
                                  _bloc.add(GetTempleGodEvent());
                                });
                              }
                            },
                            child: BlocBuilder<TempleBloc, TempleState>(
                                buildWhen: (pre, cur) {
                              return (cur is TempleGodState);
                            }, builder: (context, state) {
                              if (state is TempleGodState) {
                                return Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    AnimatedBuilder(
                                      animation: _pageController,
                                      builder: (context, child) {
                                        double currentPage =
                                            _pageController.hasClients &&
                                                    _pageController.page != null
                                                ? _pageController.page!
                                                : _pageController.initialPage
                                                    .toDouble();

                                        List<int> sortedIndices = List.generate(
                                            state.gods.length, (i) => i);
                                        sortedIndices.sort((a, b) =>
                                            ((a - currentPage).abs()).compareTo(
                                                (b - currentPage).abs()));

                                        return Stack(
                                          children: sortedIndices.map((index) {
                                            double dx = (index - currentPage) *
                                                avatarSpacing;
                                            double scale = 1 -
                                                (0.2 *
                                                        (index - currentPage)
                                                            .abs())
                                                    .clamp(0.0, 0.2);
                                            double opacity = 1 -
                                                (0.5 *
                                                        (index - currentPage)
                                                            .abs())
                                                    .clamp(0.0, 0.5);

                                            return Positioned(
                                              top: 50,
                                              left: screenWidth / 2 - 40 + dx,
                                              child: Opacity(
                                                opacity: opacity,
                                                child: Transform.scale(
                                                  scale: scale,
                                                  child: _buildAvatar(
                                                      index, state.gods),
                                                ),
                                              ),
                                            );
                                          }).toList(),
                                        );
                                      },
                                    ),
                                    Positioned.fill(
                                      child: PageView.builder(
                                        controller: _pageController,
                                        itemCount: state.gods.length,
                                        onPageChanged: (int) {
                                          _horizontalController.animateToPage(
                                            int,
                                            duration: const Duration(
                                                milliseconds: 300),
                                            curve: Curves.easeInOut,
                                          );
                                        },
                                        itemBuilder: (context, index) =>
                                            const SizedBox(),
                                      ),
                                    ),
                                  ],
                                );
                              } else {
                                return const SizedBox.shrink();
                              }
                            }),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
              body: Container(
                decoration: const BoxDecoration(
                    // image: DecorationImage(
                    //   image: AssetImage(
                    //     AssetsPath.templeImg,
                    //   ),
                    //   fit: BoxFit.fill,
                    // ),
                    ),
                child: Stack(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 0.w),
                      child: BlocProvider(
                        create: (_) => _bloc,
                        child: Column(
                          children: [
                            // SizedBox(
                            //   height: 260.h,
                            //   width: 90.w,
                            //   child: CustomLottieAnimation(
                            //     assets: LottieAnimation.bellAnimation,
                            //     controller: _bellController,
                            //     onLoaded: (composition) {
                            //       _bellController.duration =
                            //           composition.duration;
                            //     },
                            //   ),
                            // ),
                            10.hGap,
                            Container(
                              color: Colors.transparent,
                              height: MediaQuery.of(context).size.height - 100,
                              width: MediaQuery.of(context).size.width,
                              child: Stack(
                                alignment: Alignment.bottomCenter,
                                children: [
                                  ///up one one

                                  BlocBuilder<TempleBloc, TempleState>(
                                    buildWhen: (pre, cur) {
                                      return (cur is TempleGodState);
                                    },
                                    builder: (context, state) {
                                      if (state is TempleGodState) {
                                        return Column(
                                          children: [
                                            Expanded(
                                              child: PageView.builder(
                                                controller:
                                                    _horizontalController,
                                                itemCount: state.gods.length,
                                                itemBuilder: (context, hIndex) {
                                                  final item =
                                                      state.gods[hIndex];
                                                  if (hIndex !=
                                                      currentHorizontalPage) {
                                                    return const SizedBox
                                                        .shrink(); // Render empty widget for other pages
                                                  }

                                                  return PageView.builder(
                                                    scrollDirection:
                                                        Axis.vertical,
                                                    itemCount: state
                                                        .gods[hIndex]
                                                        .deityData
                                                        .length,
                                                    // verticalImages[hIndex]
                                                    //     .length,
                                                    itemBuilder:
                                                        (context, vIndex) {
                                                      final item =
                                                          state.gods[hIndex];
                                                      return Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(0),
                                                        child: Image.file(
                                                          File(vIndex == 0
                                                              ? item
                                                                  .parentDietyUrl
                                                              : item.deityData[
                                                                  vIndex]),
                                                          fit: BoxFit.cover,
                                                        ),
                                                      );
                                                    },
                                                    onPageChanged: (vPage) {},
                                                  );
                                                },
                                              ),
                                            )
                                          ],
                                        );

                                        //   Positioned(
                                        //   top: 0,
                                        //   child: SizedBox(
                                        //     height: 420.h,
                                        //     width: 345.w,
                                        //     child: ListView.builder(
                                        //       physics: const PageScrollPhysics(),
                                        //       scrollDirection: Axis.horizontal,
                                        //       controller: _scrollController,
                                        //       itemCount: state.gods.length,
                                        //       itemBuilder: (context, index) {
                                        //         final item = state.gods[index];
                                        //         return SizedBox(
                                        //           width: 345.w,
                                        //           child: Image.file(
                                        //             File(item.dietyUrl),
                                        //             fit: BoxFit.contain,
                                        //           ),
                                        //         );
                                        //       },
                                        //     ),
                                        //   ),
                                        // );
                                      } else {
                                        return const SizedBox.shrink();
                                      }
                                    },
                                  ),
                                  BlocBuilder<TempleBloc, TempleState>(
                                    buildWhen: (prev, cur) {
                                      return (cur is FlowerShowerState);
                                    },
                                    builder: (context, state) {
                                      if (state is FlowerShowerState) {
                                        return Positioned(
                                          top: 260.h,
                                          left: 0.w,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              CustomLottieAnimation(
                                                width: 175.w,
                                                controller: _flowerController,
                                                assets: state.leftAssets,
                                                onLoaded: (composition) {
                                                  _flowerController.duration =
                                                      composition.duration;
                                                },
                                              ),
                                              CustomLottieAnimation(
                                                width: 175.w,
                                                controller: _flowerController,
                                                assets: state.rightAssets,
                                                onLoaded: (composition) {
                                                  _flowerController.duration =
                                                      composition.duration;
                                                },
                                              ),
                                            ],
                                          ),
                                        );
                                      } else {
                                        return Positioned(
                                          top: 70.h,
                                          left: 0.w,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              CustomLottieAnimation(
                                                width: 175.w,
                                                controller: _flowerController,
                                                assets: LottieAnimation
                                                    .hibiscusLeft,
                                                onLoaded: (composition) {
                                                  _flowerController.duration =
                                                      composition.duration;
                                                },
                                              ),
                                              CustomLottieAnimation(
                                                width: 175.w,
                                                controller: _flowerController,
                                                assets: LottieAnimation
                                                    .hibiscusRight,
                                                onLoaded: (composition) {
                                                  _flowerController.duration =
                                                      composition.duration;
                                                },
                                              ),
                                            ],
                                          ),
                                        );
                                      }
                                    },
                                  ),

                                  ///down one
                                  CustomLottieAnimation(
                                    height: 180.h,
                                    width: 270.w,
                                    controller: _artiController,
                                    assets: LottieAnimation.aartiAnimation,
                                    onLoaded: (composition) {
                                      _artiController.duration =
                                          composition.duration;
                                    },
                                  ),

                                  // Positioned(
                                  //   bottom: 20.h,
                                  //   child: CustomLottieAnimation(
                                  //     height: 180.h,
                                  //     width: 270.w,
                                  //     controller: _artiController,
                                  //     assets: LottieAnimation.aartiAnimation,
                                  //     onLoaded: (composition) {
                                  //       _artiController.duration = composition.duration;
                                  //     },
                                  //   ),
                                  // ),
                                  BlocBuilder<TempleBloc, TempleState>(
                                    buildWhen: (pre, cur) {
                                      return (cur is TempleGodState);
                                    },
                                    builder: (context, state) {
                                      if (state is TempleGodState) {
                                        return ValueListenableBuilder(
                                            valueListenable: sholokaBeej,
                                            builder: (context, val, _) {
                                              return Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  GestureDetector(
                                                    onTap: () {
                                                      if (_playerService
                                                          .isPlaying) {
                                                        _playerService
                                                            .stopAudio();
                                                        isPlaying.value = false;
                                                        sholokaBeej.value = '';
                                                      } else {
                                                        _playerService
                                                            .playAudio(
                                                          AudioArguments(
                                                            songsUrl: [
                                                              state
                                                                  .gods[
                                                                      indexController
                                                                          .value]
                                                                  .stotraUrl
                                                            ],
                                                            index: 0,
                                                          ),
                                                        );
                                                        isPlaying.value = true;
                                                        sholokaBeej.value =
                                                            appLocalizations
                                                                .shloka;
                                                      }
                                                    },
                                                    child: DecoratedBox(
                                                      decoration: BoxDecoration(
                                                        gradient: (val ==
                                                                appLocalizations
                                                                    .shloka)
                                                            ? const LinearGradient(
                                                                begin: Alignment
                                                                    .topLeft,
                                                                end: Alignment
                                                                    .bottomRight,
                                                                colors: [
                                                                  Color(
                                                                      0xffCD9738),
                                                                  Color(
                                                                      0xffFFEAAE),
                                                                  Color(
                                                                      0xffF2CF66),
                                                                  Color(
                                                                      0xffAE6F29),
                                                                ],
                                                              )
                                                            : null,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(15),
                                                      ),
                                                      child: Container(
                                                        margin: const EdgeInsets
                                                            .all(1.0),
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors.black54,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(15),
                                                        ),
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(15),
                                                          child: Material(
                                                            color:
                                                                Colors.white12,
                                                            child:
                                                                BackdropFilter(
                                                              filter: ImageFilter
                                                                  .blur(
                                                                      sigmaX:
                                                                          10,
                                                                      sigmaY:
                                                                          10),
                                                              child: SizedBox(
                                                                height: 60.h,
                                                                width: 90.w,
                                                                child: Column(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .spaceEvenly,
                                                                  children: [
                                                                    CustomSvgIcons(
                                                                      icon: SvgIcons
                                                                          .shlokaIcon,
                                                                    ),
                                                                    TextWidget(
                                                                      textContent:
                                                                          appLocalizations
                                                                              .shloka,
                                                                      tStyle: style
                                                                          .medium12!
                                                                          .copyWith(
                                                                              color: Colors.white),
                                                                    )
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      if (_playerService
                                                          .isPlaying) {
                                                        _playerService
                                                            .stopAudio();
                                                        isPlaying.value = false;
                                                        sholokaBeej.value = '';
                                                      } else {
                                                        _playerService
                                                            .playAudio(
                                                          AudioArguments(
                                                            songsUrl: [
                                                              state
                                                                  .gods[
                                                                      indexController
                                                                          .value]
                                                                  .beejMantraUrl
                                                            ],
                                                            index: 0,
                                                          ),
                                                        );
                                                        isPlaying.value = true;
                                                        sholokaBeej.value =
                                                            appLocalizations
                                                                .beejMantra;
                                                      }
                                                    },
                                                    child: DecoratedBox(
                                                      decoration: BoxDecoration(
                                                        gradient: (val ==
                                                                appLocalizations
                                                                    .beejMantra)
                                                            ? const LinearGradient(
                                                                begin: Alignment
                                                                    .topLeft,
                                                                end: Alignment
                                                                    .bottomRight,
                                                                colors: [
                                                                  Color(
                                                                      0xffCD9738),
                                                                  Color(
                                                                      0xffFFEAAE),
                                                                  Color(
                                                                      0xffF2CF66),
                                                                  Color(
                                                                      0xffAE6F29),
                                                                ],
                                                              )
                                                            : null,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(15),
                                                      ),
                                                      child: Container(
                                                        margin: const EdgeInsets
                                                            .all(1.0),
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors.black54,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(15),
                                                        ),
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(15),
                                                          child: Material(
                                                            color:
                                                                Colors.white12,
                                                            child:
                                                                BackdropFilter(
                                                              filter: ImageFilter
                                                                  .blur(
                                                                      sigmaX:
                                                                          10,
                                                                      sigmaY:
                                                                          10),
                                                              child: SizedBox(
                                                                height: 60.h,
                                                                width: 90.w,
                                                                child: Column(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .spaceEvenly,
                                                                  children: [
                                                                    CustomSvgIcons(
                                                                      icon: SvgIcons
                                                                          .beejMantraIcon,
                                                                    ),
                                                                    TextWidget(
                                                                      textContent:
                                                                          appLocalizations
                                                                              .beejMantra,
                                                                      tStyle: style
                                                                          .medium12!
                                                                          .copyWith(
                                                                              color: Colors.white),
                                                                    )
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              );
                                            });
                                      } else {
                                        return const SizedBox.shrink();
                                      }
                                    },
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              bottomSheet: Container(
                height: 100.h,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.grey, Colors.black87],
                  ),
                  borderRadius: BorderRadius.circular(0),
                ),
                child: ClipRRect(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 1),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Showcase(
                          key: _shankKey,
                          title: 'Tap on this to play Shankh',
                          description: '',
                          disposeOnTap: true,
                          titleTextStyle: const TextStyle(fontSize: 13),
                          onTargetClick: () {
                            // Optional: play sound
                            //_playerService.playTune(TunePath.shankSound);
                          },
                          child: PngCardButton(
                            buttonIcon: AssetsPath.shankIcon,
                            onPressed: () {
                              _playerService.playTune(TunePath.shankSound);
                            },
                          ),
                        ),
                        Showcase(
                          key: _aartiKey,
                          title: 'Tap on this to do Aarti',
                          description: '',
                          disposeOnTap: true,
                          titleTextStyle: const TextStyle(fontSize: 13),
                          onTargetClick: () {
                            // Optional: play sound
                            //_playerService.playTune(TunePath.shankSound);
                          },
                          child: Stack(
                            children: [
                              PngCardButton(
                                buttonIcon: AssetsPath.diyaIcon,
                                onPressed: () {
                                  _artiController.reset();
                                  _artiController.forward();
                                },
                              ),
                            ],
                          ),
                        ),
                        Showcase(
                          key: _flowerKey,
                          title: 'Tap on this to offer flowers',
                          description: '',
                          disposeOnTap: true,
                          titleTextStyle: const TextStyle(fontSize: 13),
                          onTargetClick: () {
                            // Optional: play sound
                            //_playerService.playTune(TunePath.shankSound);
                          },
                          child: PngCardButton(
                            buttonIcon: AssetsPath.yMari,
                            onPressed: () {
                              _showFlowerBottomSheet(context);
                            },
                          ),
                        ),
                        Showcase(
                          key: _bellKey,
                          titleTextStyle: const TextStyle(fontSize: 13),
                          title: 'Tap on this to play the bell',
                          description: '',
                          disposeOnTap: true,
                          onTargetClick: () {
                            // Optional: play sound
                            //_playerService.playTune(TunePath.shankSound);
                          },
                          child: PngCardButton(
                            buttonIcon: AssetsPath.bellIcon,
                            onPressed: () {
                              _bellController.reset();
                              _bellController.forward();
                              _playerService.playTune(TunePath.bellSound);
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ));
        },
      ),
    );
  }

  _showFlowerBottomSheet(BuildContext context) {
    List flower = [
      AssetsPath.wRose,
      AssetsPath.rRose,
      AssetsPath.hibiscus,
      AssetsPath.lotus,
      AssetsPath.rLily,
      AssetsPath.spring,
      AssetsPath.neriuem,
      AssetsPath.lavender,
      AssetsPath.rMari,
      AssetsPath.yMari,
      AssetsPath.wLily,
      AssetsPath.jasmine,
    ];
    final theme = Theme.of(context);

    showModalBottomSheet(
      backgroundColor: Colors.white,
      elevation: 0,
      context: context,
      isScrollControlled: false,
      builder: (context) {
        return CustomBottomSheetContent(
          outerPadding: EdgeInsets.zero,
          widget: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextWidget(
                    textContent: 'Choose Flower',
                    tStyle: theme
                        .extension<TextStyleThemeExtension>()!
                        .semiBold16!
                        .copyWith(
                          color: Colors.black,
                        ),
                  ),
                  CustomSvgIcons(
                    height: 15.h,
                    icon: SvgIcons.closeIcon,
                    onTap: () {
                      context.pop();
                    },
                  ),
                ],
              ),
              24.hGap,
              if (flower.isEmpty) ...[
                Align(
                  alignment: Alignment.center,
                  child: Image.asset(
                      height: 200.h, width: 200.w, AssetsPath.noResultFound),
                ),
                Align(
                  alignment: Alignment.center,
                  child: TextWidget(
                    textContent: 'No Result Found',
                    tStyle: theme
                        .extension<TextStyleThemeExtension>()!
                        .semiBold16!
                        .copyWith(
                          color: Colors.black,
                        ),
                  ),
                )
              ] else
                SizedBox(
                  height: 350.h,
                  child: ValueListenableBuilder(
                    valueListenable: selectedFlower,
                    builder: (context, val, _) {
                      return GridView.builder(
                        itemCount: flower.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          childAspectRatio: 1.0,
                          crossAxisSpacing: 5,
                          mainAxisSpacing: 5,
                        ),
                        itemBuilder: (BuildContext context, int index) {
                          return GestureDetector(
                            onTap: () {
                              selectedFlower.value = index;
                              context.pop();
                              _bloc.add(
                                  FlowerShowerEvent(assetName: flower[index]));
                              _flowerController.reset();
                              _flowerController.forward();
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: val == index
                                    ? const Color(0xffCD9738)
                                    : null,
                              ),
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  gradient: val == index
                                      ? theme
                                          .extension<CustomCardTheme>()!
                                          .outLineBorderGradient
                                      : theme
                                          .extension<CustomCardTheme>()!
                                          .outLineDisableBorderGradient,
                                ),
                                child: Container(
                                  height: 74.h,
                                  width: 74.w,
                                  margin: const EdgeInsets.all(2),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: Colors.white,
                                  ),
                                  child: Image.asset(
                                    flower[index],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                )
            ],
          ),
        );
      },
    );
  }

  Widget _buildAvatar(int index, List<FrameDietyUrlMapList> images) {
    final double diff = index - currentPage;
    final bool isCenter = diff.abs() < 0.5;
    final double scale = 1.0 - min(diff.abs() * 0.3, 0.3);
    final double radius = isCenter ? 34 : 46;

    return Transform.scale(
      scale: scale,
      child: GestureDetector(
        onTap: () {
          HapticFeedback.selectionClick();
          print('Tapped $index');
        },
        child: AnimatedContainer(
          duration: Duration(milliseconds: 200),
          padding: EdgeInsets.all(isCenter ? 3 : 1),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: isCenter ? Border.all(color: Colors.amber, width: 3) : null,
            boxShadow: isCenter
                ? [
                    BoxShadow(
                      color: Colors.amber.withOpacity(0.6),
                      blurRadius: 10,
                      spreadRadius: 2,
                    )
                  ]
                : [],
          ),
          child: CircleAvatar(
            radius: isCenter ? 35 : 40,
            backgroundImage: FileImage(File(images[index].parentDietyUrl)),
          ),
        ),
      ),
    );
  }
}

// class RollingAvatarCarousel extends StatefulWidget {
//   const RollingAvatarCarousel({Key? key}) : super(key: key);
//
//   @override
//   State<RollingAvatarCarousel> createState() => _RollingAvatarCarouselState();
// }
//
// class _RollingAvatarCarouselState extends State<RollingAvatarCarousel> {
//   // Internal avatar list (replace with your asset paths)
//   final List<String> avatarImages = [
//     AssetsPath.god1,
//     AssetsPath.god2,
//     AssetsPath.god3,
//     AssetsPath.god1,
//     AssetsPath.god2,
//   ];
//
//   late PageController _pageController;
//   final double avatarSpacing = 50.0;
//   int avatarCount = 0;
//
//   @override
//   void initState() {
//     super.initState();
//     avatarCount = avatarImages.length;
//     // Start in the middle of a very large page range to simulate infinite scroll
//     _pageController = PageController(
//       initialPage: avatarCount * 1000,
//       viewportFraction: 0.3,
//     );
//   }
//
//   Widget _buildAvatar(int index, double currentPage) {
//     int actualIndex = index % avatarCount;
//     final double distance = (index - currentPage).abs();
//     final double scale = 1 - (0.3 * distance).clamp(0.0, 0.3);
//     final double opacity = 1 - (0.5 * distance).clamp(0.0, 0.5);
//
//     return Opacity(
//       opacity: opacity,
//       child: Transform.scale(
//         scale: scale,
//         child: Container(
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             border: Border.all(
//               color: distance < 0.5 ? Colors.amber : Colors.transparent,
//               width: 3,
//             ),
//             boxShadow: distance < 0.5
//                 ? [
//                     BoxShadow(
//                         color: Colors.amber.withOpacity(0.7), blurRadius: 8)
//                   ]
//                 : [],
//           ),
//           child: CircleAvatar(
//             radius: 35,
//             backgroundImage: AssetImage(avatarImages[actualIndex]),
//           ),
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//
//     return SizedBox(
//       height: 100,
//       child: LayoutBuilder(builder: (context, constraints) {
//         return Stack(
//           clipBehavior: Clip.none,
//           children: [
//             AnimatedBuilder(
//               animation: _pageController,
//               builder: (context, child) {
//                 double currentPage =
//                     _pageController.hasClients && _pageController.page != null
//                         ? _pageController.page!
//                         : _pageController.initialPage.toDouble();
//
//                 // Sort indices by distance to currentPage for proper stacking
//                 List<int> sortedIndices = List.generate(
//                     avatarCount * 3, (i) => i + avatarCount * 999);
//                 sortedIndices.sort((a, b) {
//                   double da = (a - currentPage).abs();
//                   double db = (b - currentPage).abs();
//                   return da.compareTo(db);
//                 });
//
//                 return Stack(
//                   alignment: Alignment.center,
//                   children: sortedIndices.map((index) {
//                     double dx = (index - currentPage) * avatarSpacing;
//
//                     return Positioned(
//                       left: screenWidth / 2 - 35 + dx,
//                       top: 15,
//                       child: _buildAvatar(index, currentPage),
//                     );
//                   }).toList(),
//                 );
//               },
//             ),
//             Positioned.fill(
//               child: PageView.builder(
//                 controller: _pageController,
//                 itemBuilder: (context, index) => const SizedBox(),
//               ),
//             ),
//           ],
//         );
//       }),
//     );
//   }
//
//   @override
//   void dispose() {
//     _pageController.dispose();
//     super.dispose();
//   }
// }
//
// class HorizontalVerticalCarousel extends StatefulWidget {
//   const HorizontalVerticalCarousel({Key? key}) : super(key: key);
//
//   @override
//   State<HorizontalVerticalCarousel> createState() =>
//       _HorizontalVerticalCarouselState();
// }
//
// class _HorizontalVerticalCarouselState
//     extends State<HorizontalVerticalCarousel> {
//   final List<String> avatarImages = [
//     AssetsPath.god1,
//     AssetsPath.god2,
//     AssetsPath.god3,
//     AssetsPath.god1,
//     AssetsPath.god2,
//   ];
//
//   late PageController _horizontalPageController;
//   late PageController _verticalPageController;
//
//   final double avatarSpacing = 50.0;
//   int avatarCount = 0;
//
//   bool _isHorizontalScrolling = false;
//   bool _isVerticalScrolling = false;
//
//   @override
//   void initState() {
//     super.initState();
//     avatarCount = avatarImages.length;
//
//     _horizontalPageController = PageController(
//       initialPage: avatarCount * 1000,
//       viewportFraction: 0.3,
//     );
//     _verticalPageController = PageController(initialPage: 0);
//
//     _horizontalPageController.addListener(() {
//       if (_isVerticalScrolling) return; // avoid loop
//
//       _isHorizontalScrolling = true;
//
//       double page = _horizontalPageController.page ?? 0;
//       int newIndex = page.round() % avatarCount;
//
//       if (_verticalPageController.hasClients &&
//           _verticalPageController.page?.round() != newIndex) {
//         _verticalPageController.jumpToPage(newIndex);
//       }
//
//       _isHorizontalScrolling = false;
//     });
//
//     _verticalPageController.addListener(() {
//       if (_isHorizontalScrolling) return; // avoid loop
//
//       _isVerticalScrolling = true;
//
//       double page = _verticalPageController.page ?? 0;
//       int newIndex = page.round();
//
//       if (_horizontalPageController.hasClients) {
//         int currentHPage = _horizontalPageController.page?.round() ?? 0;
//         int targetPage = (currentHPage ~/ avatarCount) * avatarCount + newIndex;
//         if (currentHPage != targetPage) {
//           _horizontalPageController.jumpToPage(targetPage);
//         }
//       }
//
//       _isVerticalScrolling = false;
//     });
//   }
//
//   Widget _buildAvatar(int index, double currentPage) {
//     int actualIndex = index % avatarCount;
//     final double distance = (index - currentPage).abs();
//     final double scale = 1 - (0.3 * distance).clamp(0.0, 0.3);
//     final double opacity = 1 - (0.5 * distance).clamp(0.0, 0.5);
//
//     return Opacity(
//       opacity: opacity,
//       child: Transform.scale(
//         scale: scale,
//         child: Container(
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             border: Border.all(
//               color: distance < 0.5 ? Colors.amber : Colors.transparent,
//               width: 3,
//             ),
//             boxShadow: distance < 0.5
//                 ? [
//                     BoxShadow(
//                         color: Colors.amber.withOpacity(0.7), blurRadius: 8)
//                   ]
//                 : [],
//           ),
//           child: CircleAvatar(
//             radius: 35,
//             backgroundImage: AssetImage(avatarImages[actualIndex]),
//           ),
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//
//     return Column(
//       children: [
//         // Horizontal avatar carousel
//         SizedBox(
//           height: 100,
//           child: LayoutBuilder(builder: (context, constraints) {
//             return Stack(
//               clipBehavior: Clip.none,
//               children: [
//                 AnimatedBuilder(
//                   animation: _horizontalPageController,
//                   builder: (context, child) {
//                     double currentPage = _horizontalPageController.hasClients &&
//                             _horizontalPageController.page != null
//                         ? _horizontalPageController.page!
//                         : _horizontalPageController.initialPage.toDouble();
//
//                     List<int> sortedIndices = List.generate(
//                         avatarCount * 3, (i) => i + avatarCount * 999);
//                     sortedIndices.sort((a, b) {
//                       double da = (a - currentPage).abs();
//                       double db = (b - currentPage).abs();
//                       return da.compareTo(db);
//                     });
//
//                     return Stack(
//                       alignment: Alignment.center,
//                       children: sortedIndices.map((index) {
//                         double dx = (index - currentPage) * avatarSpacing;
//
//                         return Positioned(
//                           left: screenWidth / 2 - 35 + dx,
//                           top: 15,
//                           child: _buildAvatar(index, currentPage),
//                         );
//                       }).toList(),
//                     );
//                   },
//                 ),
//                 Positioned.fill(
//                   child: PageView.builder(
//                     controller: _horizontalPageController,
//                     itemBuilder: (context, index) => const SizedBox(),
//                   ),
//                 ),
//               ],
//             );
//           }),
//         ),
//         const SizedBox(height: 20),
//         // Vertical main image carousel
//         Expanded(
//           child: PageView.builder(
//             scrollDirection: Axis.vertical,
//             controller: _verticalPageController,
//             itemCount: avatarCount,
//             itemBuilder: (context, index) {
//               return Center(
//                 child: Image.asset(
//                   avatarImages[index],
//                   width: 200,
//                   height: 200,
//                   fit: BoxFit.contain,
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
//
//   @override
//   void dispose() {
//     _horizontalPageController.dispose();
//     _verticalPageController.dispose();
//     super.dispose();
//   }
// }
//
// class GodScrollWidget extends StatefulWidget {
//   const GodScrollWidget({Key? key}) : super(key: key);
//
//   @override
//   State<GodScrollWidget> createState() => _GodScrollWidgetState();
// }
//
// class _GodScrollWidgetState extends State<GodScrollWidget> {
//   // For each god, multiple vertical images (could be different views)
//   final Map<int, List<String>> verticalImages = {
//     0: [AssetsPath.god1, AssetsPath.god2],
//     1: ['assets/god2_1.png', 'assets/god2_2.png'],
//     2: [
//       'assets/god3_1.png',
//       'assets/god3_2.png',
//       'assets/god3_3.png',
//       'assets/god3_4.png'
//     ],
//     3: ['assets/god4_1.png', 'assets/god4_2.png'],
//     4: ['assets/god5_1.png', 'assets/god5_2.png', 'assets/god5_3.png'],
//   };
//
//   final List<String> avatarImages = [
//     AssetsPath.god1,
//     AssetsPath.god2,
//     AssetsPath.god3,
//     AssetsPath.god1,
//     AssetsPath.god2,
//   ];
//
//   late PageController horizontalPageController;
//   late PageController verticalPageController;
//
//   int currentGodIndex = 0;
//   int currentVerticalIndex = 0;
//
//   @override
//   void initState() {
//     super.initState();
//     horizontalPageController = PageController(viewportFraction: 0.3);
//     verticalPageController = PageController();
//
//     horizontalPageController.addListener(() {
//       double page = horizontalPageController.page ?? 0;
//       int pageIndex = page.round();
//
//       if (pageIndex != currentGodIndex) {
//         setState(() {
//           currentGodIndex = pageIndex;
//           currentVerticalIndex = 0;
//           verticalPageController.jumpToPage(0);
//         });
//       }
//     });
//   }
//
//   Widget _buildAvatar(int index) {
//     bool isSelected = index == currentGodIndex;
//     double scale = isSelected ? 1.0 : 0.7;
//     return GestureDetector(
//       onTap: () {
//         horizontalPageController.animateToPage(
//           index,
//           duration: const Duration(milliseconds: 300),
//           curve: Curves.ease,
//         );
//       },
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 300),
//         margin: const EdgeInsets.symmetric(horizontal: 10),
//         padding: const EdgeInsets.all(4),
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           border: Border.all(
//             color: isSelected ? Colors.amber : Colors.transparent,
//             width: 3,
//           ),
//           boxShadow: isSelected
//               ? [
//                   BoxShadow(
//                       color: Colors.amber.withOpacity(0.6),
//                       blurRadius: 8,
//                       spreadRadius: 1),
//                 ]
//               : null,
//         ),
//         child: Transform.scale(
//           scale: scale,
//           child: CircleAvatar(
//             radius: 35,
//             backgroundImage: AssetImage(avatarImages[index]),
//           ),
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final verticalImagesForCurrentGod = verticalImages[currentGodIndex] ?? [];
//
//     return Column(
//       children: [
//         SizedBox(
//           height: 90,
//           child: PageView.builder(
//             controller: horizontalPageController,
//             itemCount: avatarImages.length,
//             scrollDirection: Axis.horizontal,
//             itemBuilder: (context, index) {
//               return _buildAvatar(index);
//             },
//           ),
//         ),
//         const SizedBox(height: 10),
//         Expanded(
//           child: PageView.builder(
//             controller: verticalPageController,
//             itemCount: verticalImagesForCurrentGod.length,
//             scrollDirection: Axis.vertical,
//             onPageChanged: (verticalIndex) {
//               setState(() {
//                 currentVerticalIndex = verticalIndex;
//               });
//             },
//             itemBuilder: (context, verticalIndex) {
//               // Display the vertical image for the current god and vertical index
//               String imgPath = verticalImagesForCurrentGod[verticalIndex];
//               return Center(
//                 child: Image.asset(
//                   imgPath,
//                   fit: BoxFit.contain,
//                   width: 300,
//                   height: 300,
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
//
//   @override
//   void dispose() {
//     horizontalPageController.dispose();
//     verticalPageController.dispose();
//     super.dispose();
//   }
// }
//
// class SyncedAvatarPageView extends StatefulWidget {
//   const SyncedAvatarPageView({Key? key}) : super(key: key);
//
//   @override
//   State<SyncedAvatarPageView> createState() => _SyncedAvatarPageViewState();
// }
//
// class _SyncedAvatarPageViewState extends State<SyncedAvatarPageView> {
//   final List<String> avatarImages = [
//     AssetsPath.god1,
//     AssetsPath.god2,
//     AssetsPath.god3,
//     AssetsPath.god1,
//     AssetsPath.god2,
//   ];
//
//   final Map<int, List<String>> verticalImages = {
//     0: [
//       AssetsPath.god1,
//       AssetsPath.god1,
//       AssetsPath.god2,
//     ],
//     1: ['assets/god2_1.png', 'assets/god2_2.png'],
//     2: [
//       'assets/god3_1.png',
//       'assets/god3_2.png',
//       'assets/god3_3.png',
//       'assets/god3_4.png'
//     ],
//     3: ['assets/god4_1.png', 'assets/god4_2.png'],
//     4: ['assets/god5_1.png', 'assets/god5_2.png', 'assets/god5_3.png'],
//   };
//
//   late PageController horizontalPageController;
//   late PageController verticalPageController;
//   late ScrollController avatarScrollController;
//
//   int currentGodIndex = 0;
//   int currentVerticalIndex = 0;
//
//   final double avatarItemWidth = 90; // size + margin for avatar item
//
//   bool userScrollingAvatar = false;
//
//   @override
//   void initState() {
//     super.initState();
//     horizontalPageController = PageController(viewportFraction: 1);
//     verticalPageController = PageController();
//     avatarScrollController = ScrollController();
//
//     horizontalPageController.addListener(() {
//       if (userScrollingAvatar) return; // prevent loop
//
//       double page = horizontalPageController.page ?? 0;
//       int pageIndex = page.round();
//
//       if (pageIndex != currentGodIndex) {
//         setState(() {
//           currentGodIndex = pageIndex;
//           currentVerticalIndex = 0;
//           verticalPageController.jumpToPage(0);
//         });
//
//         _scrollAvatarToCenter(page);
//       }
//     });
//   }
//
//   void _scrollAvatarToCenter(double page) {
//     // Scroll avatar list so selected avatar is centered
//     double targetScrollOffset = page * avatarItemWidth -
//         (MediaQuery.of(context).size.width / 2) +
//         (avatarItemWidth / 2);
//     avatarScrollController.animateTo(
//       targetScrollOffset.clamp(avatarScrollController.position.minScrollExtent,
//           avatarScrollController.position.maxScrollExtent),
//       duration: const Duration(milliseconds: 300),
//       curve: Curves.ease,
//     );
//   }
//
//   void _onAvatarScroll() {
//     if (!avatarScrollController.hasClients) return;
//     final offset = avatarScrollController.offset;
//     final page = offset / avatarItemWidth;
//     int pageIndex = page.round();
//
//     if (pageIndex != currentGodIndex &&
//         pageIndex >= 0 &&
//         pageIndex < avatarImages.length) {
//       setState(() {
//         currentGodIndex = pageIndex;
//         currentVerticalIndex = 0;
//         verticalPageController.jumpToPage(0);
//       });
//
//       // Update horizontal page view but without animation for smooth sync
//       userScrollingAvatar = true;
//       horizontalPageController.jumpToPage(pageIndex);
//       userScrollingAvatar = false;
//     }
//   }
//
//   @override
//   void dispose() {
//     horizontalPageController.dispose();
//     verticalPageController.dispose();
//     avatarScrollController.dispose();
//     super.dispose();
//   }
//
//   Widget _buildAvatar(int index) {
//     bool isSelected = index == currentGodIndex;
//     double scale = isSelected ? 1.0 : 0.7;
//     return GestureDetector(
//       onTap: () {
//         horizontalPageController.animateToPage(
//           index,
//           duration: const Duration(milliseconds: 300),
//           curve: Curves.ease,
//         );
//       },
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 300),
//         margin: const EdgeInsets.symmetric(horizontal: 10),
//         padding: const EdgeInsets.all(4),
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           border: Border.all(
//             color: isSelected ? Colors.amber : Colors.transparent,
//             width: 3,
//           ),
//           boxShadow: isSelected
//               ? [
//                   BoxShadow(
//                       color: Colors.amber.withOpacity(0.6),
//                       blurRadius: 8,
//                       spreadRadius: 1),
//                 ]
//               : null,
//         ),
//         child: Transform.scale(
//           scale: scale,
//           child: CircleAvatar(
//             radius: 35,
//             backgroundImage: AssetImage(avatarImages[index]),
//           ),
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final verticalImagesForCurrentGod = verticalImages[currentGodIndex] ?? [];
//
//     return Column(
//       children: [
//         SizedBox(
//           height: 90,
//           child: NotificationListener<UserScrollNotification>(
//             onNotification: (notification) {
//               if (notification.direction != ScrollDirection.idle) {
//                 userScrollingAvatar = true;
//               } else {
//                 userScrollingAvatar = false;
//               }
//               return false;
//             },
//             child: ListView.builder(
//               controller: avatarScrollController,
//               scrollDirection: Axis.horizontal,
//               itemCount: avatarImages.length,
//               physics: const BouncingScrollPhysics(),
//               itemBuilder: (context, index) {
//                 return _buildAvatar(index);
//               },
//             ),
//           ),
//         ),
//         const SizedBox(height: 10),
//         Expanded(
//           child: PageView.builder(
//             controller: verticalPageController,
//             itemCount: verticalImagesForCurrentGod.length,
//             scrollDirection: Axis.vertical,
//             onPageChanged: (verticalIndex) {
//               setState(() {
//                 currentVerticalIndex = verticalIndex;
//               });
//             },
//             itemBuilder: (context, verticalIndex) {
//               String imgPath = verticalImagesForCurrentGod[verticalIndex];
//               return Center(
//                 child: Image.asset(
//                   imgPath,
//                   fit: BoxFit.contain,
//                   width: 300,
//                   height: 300,
//                 ),
//               );
//             },
//           ),
//         ),
//         SizedBox(
//           height: 300,
//           child: PageView.builder(
//             controller: horizontalPageController,
//             itemCount: avatarImages.length,
//             scrollDirection: Axis.horizontal,
//             onPageChanged: (index) {
//               if (!userScrollingAvatar) {
//                 setState(() {
//                   currentGodIndex = index;
//                   currentVerticalIndex = 0;
//                   verticalPageController.jumpToPage(0);
//                   _scrollAvatarToCenter(index.toDouble());
//                 });
//               }
//             },
//             itemBuilder: (context, index) {
//               return Center(
//                 child: Image.asset(
//                   avatarImages[index],
//                   fit: BoxFit.contain,
//                   width: 300,
//                   height: 300,
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }

class HorizontalVerticalSyncPage extends StatefulWidget {
  @override
  State<HorizontalVerticalSyncPage> createState() =>
      _HorizontalVerticalSyncPageState();
}

class _HorizontalVerticalSyncPageState
    extends State<HorizontalVerticalSyncPage> {
  late PageController _horizontalController = PageController(initialPage: 2);
  final ScrollController _avatarScrollController = ScrollController();

  final List<String> avatarImages = [
    AssetsPath.god1,
    AssetsPath.god2,
    AssetsPath.god3,
    AssetsPath.god1,
    AssetsPath.god2,
  ];

  final List<List<String>> verticalImages = [
    [AssetsPath.god1, AssetsPath.god2],
    [
      AssetsPath.god2,
      AssetsPath.god2,
    ],
    [
      AssetsPath.god2,
      AssetsPath.god3,
      AssetsPath.god1,
      AssetsPath.god2,
    ],
    [
      AssetsPath.god2,
      AssetsPath.god3,
      AssetsPath.god1,
      AssetsPath.god2,
    ],
    [
      AssetsPath.god2,
      AssetsPath.god3,
      AssetsPath.god1,
      AssetsPath.god2,
    ],
  ];

  int currentHorizontalPage = 2;
  late PageController _pageController;
  double currentPage = 2.0;

  @override
  void initState() {
    super.initState();
    // _horizontalController = PageController(
    //   initialPage: currentPage.toInt(),
    //   viewportFraction: 0.35, // Show some of left/right
    // );
    _horizontalController.addListener(() {
      final page = _horizontalController.page?.round() ?? 0;
      if (page != currentHorizontalPage) {
        setState(() {
          currentHorizontalPage = page;
        });

        // Delay scroll until the frame has rendered
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _scrollToAvatar(page);
        });

        // _verticalController.jumpToPage(0);
      }
    });

    _pageController = PageController(
      initialPage: currentPage.toInt(),
      viewportFraction: 0.35, // Show some of left/right
    );
    _pageController.addListener(() {
      setState(() {
        currentPage = _pageController.page ?? currentPage;
      });
    });
  }

  void _scrollToAvatar(int index) {
    if (!_pageController.hasClients) return;

    double offset =
        (index * 80.0) - (MediaQuery.of(context).size.width / 2) + 40;
    if (offset < 0) offset = 0;

    final maxScroll = _pageController.position.maxScrollExtent;
    if (offset > maxScroll) offset = maxScroll;

    // .animateTo(
    //   offset,
    //   duration: const Duration(milliseconds: 300),
    //   curve: Curves.easeInOut,
    // );
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _horizontalController.dispose();
    _avatarScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final avatarSpacing = 40.0;

    List<int> sortedIndices = List.generate(avatarImages.length, (i) => i);
    sortedIndices.sort((a, b) {
      double da = (a - currentPage).abs();
      double db = (b - currentPage).abs();
      return db.compareTo(da);
    });
    return CustomScaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(90),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Material(
              elevation: 0,
              color: Colors.transparent,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final screenWidth = constraints.maxWidth;

                  return Stack(
                    clipBehavior: Clip.none,
                    children: [
                      AnimatedBuilder(
                        animation: _pageController,
                        builder: (context, child) {
                          double currentPage = _pageController.hasClients &&
                                  _pageController.page != null
                              ? _pageController.page!
                              : _pageController.initialPage.toDouble();

                          List<int> sortedIndices =
                              List.generate(avatarImages.length, (i) => i);
                          sortedIndices.sort((a, b) => ((a - currentPage).abs())
                              .compareTo((b - currentPage).abs()));

                          return Stack(
                            children: sortedIndices.map((index) {
                              double dx = (index - currentPage) * avatarSpacing;
                              double scale = 1 -
                                  (0.2 * (index - currentPage).abs())
                                      .clamp(0.0, 0.2);
                              double opacity = 1 -
                                  (0.5 * (index - currentPage).abs())
                                      .clamp(0.0, 0.5);

                              return Positioned(
                                top: 50,
                                left: screenWidth / 2 - 40 + dx,
                                child: Opacity(
                                  opacity: opacity,
                                  child: Transform.scale(
                                    scale: scale,
                                    child: _buildAvatar(index),
                                  ),
                                ),
                              );
                            }).toList(),
                          );
                        },
                      ),
                      Positioned.fill(
                        child: PageView.builder(
                          controller: _pageController,
                          itemCount: avatarImages.length,
                          onPageChanged: (int) {
                            _horizontalController.animateToPage(
                              int,
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          },
                          itemBuilder: (context, index) => const SizedBox(),
                        ),
                      ),
                    ],
                  );
                },
              ),
            );
          },
        ),
      ),
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: Colors.red,
              child: Expanded(
                child: PageView.builder(
                  controller: _horizontalController,
                  itemCount: avatarImages.length,
                  itemBuilder: (context, hIndex) {
                    if (hIndex != currentHorizontalPage) {
                      return const SizedBox
                          .shrink(); // Render empty widget for other pages
                    }

                    return PageView.builder(
                      scrollDirection: Axis.vertical,
                      itemCount: verticalImages[hIndex].length,
                      itemBuilder: (context, vIndex) {
                        return Padding(
                          padding: const EdgeInsets.all(0),
                          child: Image.asset(
                            verticalImages[hIndex][vIndex],
                            fit: BoxFit.fill,
                          ),
                        );
                      },
                      onPageChanged: (vPage) {},
                    );
                  },
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(int index) {
    final double diff = index - currentPage;
    final bool isCenter = diff.abs() < 0.5;
    final double scale = 1.0 - min(diff.abs() * 0.3, 0.3);
    final double radius = isCenter ? 34 : 46;

    return Transform.scale(
      scale: scale,
      child: GestureDetector(
        onTap: () {
          _horizontalController.animateToPage(
            index,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
          HapticFeedback.selectionClick();
          print('Tapped $index');
        },
        child: AnimatedContainer(
          duration: Duration(milliseconds: 200),
          padding: EdgeInsets.all(isCenter ? 3 : 1),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: isCenter ? Border.all(color: Colors.amber, width: 3) : null,
            boxShadow: isCenter
                ? [
                    BoxShadow(
                      color: Colors.amber.withOpacity(0.6),
                      blurRadius: 10,
                      spreadRadius: 2,
                    )
                  ]
                : [],
          ),
          child: CircleAvatar(
            radius: isCenter ? 35 : 40,
          ),
        ),
      ),
    );
  }
}
