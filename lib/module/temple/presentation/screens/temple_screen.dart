import 'dart:ui';

import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/module/temple/domain/temple_repo_impl.dart';
import 'package:daiv/module/temple/presentation/bloc/temple_bloc.dart';
import 'package:daiv/module/temple/presentation/widgets/png_card_button.dart';
import 'package:daiv/module/temple/presentation/widgets/svg_card_button.dart';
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
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class TempleScreen extends StatefulWidget {
  const TempleScreen({super.key});

  @override
  State<TempleScreen> createState() => _TempleScreenState();
}

class _TempleScreenState extends State<TempleScreen>
    with TickerProviderStateMixin {
  final AudioPlayerService _playerService = AudioPlayerService();
  final ValueNotifier<bool> isPlaying = ValueNotifier<bool>(false);

  late TempleBloc _bloc;
  final TextEditingController _searchMusic = TextEditingController();
  final List<String> selectedIndex = [];
  final ValueNotifier<int> selectedFlower = ValueNotifier<int>(0);
  final ValueNotifier<bool> isMute = ValueNotifier<bool>(false);
  late AnimationController _bellController;
  late AnimationController _artiController;
  late AnimationController _flowerController;
  late BuildContext blocContext;

  @override
  void initState() {
    _bellController = AnimationController(vsync: this);
    _artiController = AnimationController(vsync: this);
    _flowerController = AnimationController(vsync: this);
    _bloc = TempleBloc(TempleRepoImpl())..add(GetTempleGodEvent());

    super.initState();
  }

  @override
  void dispose() {
    _searchMusic.dispose();
    _bellController.dispose();
    _artiController.dispose();
    _flowerController.dispose();
    selectedFlower.dispose();
    isMute.dispose();
    _playerService.stopAudio();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Daiv Mandir',
        action: [
          CustomSvgIcons(
            onTap: () async {
              final SecureStorage storage = SecureStorage();
              bool val = await storage
                  .read(key: SecureStorageEnum.templeShowCase.name)
                  .toBool();
              if (!val) {
                storage.write(
                    key: SecureStorageEnum.templeShowCase.name, value: 'true');
              }
              if (mounted) {
                context
                    .push(Routes.showCaseCreateTempleScreen, extra: !val)
                    .then((index) => _bloc.add(GetTempleGodEvent()));
              }
            },
            icon: SvgIcons.editIcon,
          ),
          15.wGap,
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              AssetsPath.templeImg,
            ),
            fit: BoxFit.fill,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: BlocProvider(
            create: (_) => _bloc,
            child: Column(
              children: [
                SizedBox(
                  height: 260.h,
                  width: 90.w,
                  child: CustomLottieAnimation(
                    assets: LottieAnimation.bellAnimation,
                    controller: _bellController,
                    onLoaded: (composition) {
                      _bellController.duration = composition.duration;
                    },
                  ),
                ),
                210.hGap,
                SizedBox(
                  height: 300.h,
                  child: Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      BlocBuilder<TempleBloc, TempleState>(
                        buildWhen: (pre, cur) {
                          return (cur is TempleGodState);
                        },
                        builder: (context, state) {
                          blocContext = context;
                          if (state is TempleGodState) {
                            if (state.len == 1) {
                              return Stack(
                                children: [
                                  Positioned(
                                    top: 20.h,
                                    left: 100.w,
                                    child: Container(
                                      height: 182.h,
                                      width: 145.w,
                                      padding: const EdgeInsets.all(12),
                                      decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(
                                            AssetsPath.imageFrame,
                                          ),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      child: Image.network(
                                        state.gods.first.dietyUrl,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            } else if (state.len == 2) {
                              return Stack(
                                children: [
                                  Positioned(
                                    top: 80.h,
                                    left: 76.w,
                                    child: Container(
                                      height: 121.h,
                                      width: 96.w,
                                      padding: const EdgeInsets.all(12),
                                      decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(
                                            AssetsPath.imageFrame,
                                          ),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      child: Image.network(
                                        state.gods.first.dietyUrl,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 80.h,
                                    right: 72.w,
                                    child: Container(
                                      height: 121.h,
                                      width: 96.w,
                                      padding: const EdgeInsets.all(12),
                                      decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(
                                            AssetsPath.imageFrame,
                                          ),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      child: Image.network(
                                        state.gods.last.dietyUrl,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            } else if (state.len == 3) {
                              return Stack(
                                children: [
                                  Positioned(
                                    top: 0.h,
                                    left: 94.w,
                                    child: Container(
                                      height: 93.h,
                                      width: 74.w,
                                      padding: const EdgeInsets.all(12),
                                      decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(
                                            AssetsPath.imageFrame,
                                          ),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      child: Image.network(
                                        state.gods.first.dietyUrl,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 0.h,
                                    right: 94.w,
                                    child: Container(
                                      height: 93.h,
                                      width: 74.w,
                                      padding: const EdgeInsets.all(12),
                                      decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(
                                            AssetsPath.imageFrame,
                                          ),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      child: Image.network(
                                        state.gods[1].dietyUrl,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 105.h,
                                    left: 135.w,
                                    child: Container(
                                      height: 93.h,
                                      width: 74.w,
                                      padding: const EdgeInsets.all(12),
                                      decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(
                                            AssetsPath.imageFrame,
                                          ),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      child: Image.asset(
                                        state.gods.last.dietyUrl,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            } else if (state.len == 4) {
                              return Stack(
                                children: [
                                  Positioned(
                                    top: 0.h,
                                    left: 94.w,
                                    child: Container(
                                      height: 93.h,
                                      width: 74.w,
                                      padding: const EdgeInsets.all(12),
                                      decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(
                                            AssetsPath.imageFrame,
                                          ),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      child: Image.network(
                                        state.gods.first.dietyUrl,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 0.h,
                                    right: 94.w,
                                    child: Container(
                                      height: 93.h,
                                      width: 74.w,
                                      padding: const EdgeInsets.all(12),
                                      decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(
                                            AssetsPath.imageFrame,
                                          ),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      child: Image.network(
                                        state.gods[1].dietyUrl,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 105.h,
                                    left: 98.w,
                                    child: Container(
                                      height: 93.h,
                                      width: 74.w,
                                      padding: const EdgeInsets.all(12),
                                      decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(
                                            AssetsPath.imageFrame,
                                          ),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      child: Image.network(
                                        state.gods[2].dietyUrl,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 105.h,
                                    right: 98.w,
                                    child: Container(
                                      height: 93.h,
                                      width: 74.w,
                                      padding: const EdgeInsets.all(12),
                                      decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(
                                            AssetsPath.imageFrame,
                                          ),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      child: Image.network(
                                        state.gods.last.dietyUrl,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            } else if (state.len == 5) {
                              return Stack(
                                children: [
                                  Positioned(
                                    top: 15.h,
                                    left: 94.w,
                                    child: Container(
                                      height: 77.h,
                                      width: 62.w,
                                      padding: const EdgeInsets.all(12),
                                      decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(
                                            AssetsPath.imageFrame,
                                          ),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      child: Image.network(
                                        state.gods.first.dietyUrl,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 15.h,
                                    right: 94.w,
                                    child: Container(
                                      height: 77.h,
                                      width: 62.w,
                                      padding: const EdgeInsets.all(12),
                                      decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(
                                            AssetsPath.imageFrame,
                                          ),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      child: Image.network(
                                        state.gods[1].dietyUrl,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 120.h,
                                    left: 71.w,
                                    child: Container(
                                      height: 77.h,
                                      width: 62.w,
                                      padding: const EdgeInsets.all(12),
                                      decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(
                                            AssetsPath.imageFrame,
                                          ),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      child: Image.network(
                                        state.gods[2].dietyUrl,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 120.h,
                                    right: 142.5.w,
                                    child: Container(
                                      height: 77.h,
                                      width: 62.w,
                                      padding: const EdgeInsets.all(12),
                                      decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(
                                            AssetsPath.imageFrame,
                                          ),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      child: Image.network(
                                        state.gods[3].dietyUrl,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 120.h,
                                    right: 70.w,
                                    child: Container(
                                      height: 77.h,
                                      width: 62.w,
                                      padding: const EdgeInsets.all(12),
                                      decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(
                                            AssetsPath.imageFrame,
                                          ),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      child: Image.network(
                                        state.gods.last.dietyUrl,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            } else {
                              return const SizedBox.shrink();
                            }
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
                              top: 70.h,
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
                                    assets: LottieAnimation.hibiscusLeft,
                                    onLoaded: (composition) {
                                      _flowerController.duration =
                                          composition.duration;
                                    },
                                  ),
                                  CustomLottieAnimation(
                                    width: 175.w,
                                    controller: _flowerController,
                                    assets: LottieAnimation.hibiscusRight,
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
                      Positioned(
                        bottom: -10.h,
                        child: CustomLottieAnimation(
                          height: 180.h,
                          width: 270.w,
                          controller: _artiController,
                          assets: LottieAnimation.aartiAnimation,
                          onLoaded: (composition) {
                            _artiController.duration = composition.duration;
                          },
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Material(
                            color: Colors.transparent,
                            child: ValueListenableBuilder(
                              valueListenable: isMute,
                              builder: (context, val, _) {
                                return GestureDetector(
                                  onTap: () {
                                    if (val) {
                                      _playerService.unMuteAudio();
                                    } else {
                                      _playerService.muteAudio();
                                    }
                                    isMute.value = !isMute.value;
                                  },
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(15),
                                    child: BackdropFilter(
                                      filter: ImageFilter.blur(
                                          sigmaX: 10, sigmaY: 10),
                                      child: SizedBox(
                                        height: 56.h,
                                        width: 56.w,
                                        child: CustomSvgIcons(
                                          icon: val
                                              ? SvgIcons.muteIcon
                                              : SvgIcons.speakerIcon,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomSheet: Container(
        height: 90.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            PngCardButton(
              buttonIcon: AssetsPath.shankIcon,
              onPressed: () {
                _playerService.playTune(TunePath.shankSound);
              },
            ),
            PngCardButton(
              buttonIcon: AssetsPath.diyaIcon,
              onPressed: () {
                _artiController.reset();
                _artiController.forward();
              },
            ),
            PngCardButton(
              buttonIcon: AssetsPath.yMari,
              onPressed: () {
                _showFlowerBottomSheet(context);
              },
            ),
            PngCardButton(
              buttonIcon: AssetsPath.bellIcon,
              onPressed: () {
                _bellController.reset();
                _bellController.forward();
                _playerService.playTune(TunePath.bellSound);
              },
            ),
            CardButton(
              buttonIcon: SvgIcons.musicIcon,
              onPressed: () {
                _showMusicBottomSheet(context);
              },
            )
          ],
        ),
      ),
    );
  }

  _showMusicBottomSheet(BuildContext context) {
    final theme = Theme.of(context);
    final dialogBloc = TempleBloc(TempleRepoImpl())..add(GetAllArtiSongEvent());
    showModalBottomSheet(
      backgroundColor: Colors.white,
      elevation: 0,
      context: context,
      isScrollControlled: false,
      builder: (context) {
        return CustomBottomSheetContent(
          outerPadding: EdgeInsets.zero,
          widget: BlocProvider<TempleBloc>(
            create: (_) => dialogBloc,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextWidget(
                      textContent: 'Choose Aarti Song',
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
                Container(
                  height: 45.h,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        spreadRadius: 0,
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _searchMusic,
                    onChanged: (text) {
                      dialogBloc.add(SearchArtiEvent(query: text));
                    },
                    style: theme
                        .extension<TextStyleThemeExtension>()!
                        .regular12!
                        .copyWith(
                          color: const Color(0xff67687C),
                        ),
                    textAlignVertical: TextAlignVertical.top,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      focusedErrorBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      hintText: 'Search',
                      hintStyle: theme
                          .extension<TextStyleThemeExtension>()!
                          .regular12!
                          .copyWith(
                            color: const Color(0xff67687C),
                          ),
                      prefixIcon: CustomSvgIcons(
                        icon: SvgIcons.searchIcon,
                        height: 15.h,
                      ),
                    ),
                  ),
                ),
                25.hGap,
                BlocBuilder<TempleBloc, TempleState>(
                  buildWhen: (pre, cur) {
                    return (cur is AllArtiStata);
                  },
                  builder: (context, state) {
                    if (state is AllArtiStata) {
                      if (state.songs.isEmpty) {
                        return Column(
                          children: [
                            Align(
                              alignment: Alignment.center,
                              child: Image.asset(
                                  height: 200.h,
                                  width: 200.w,
                                  AssetsPath.noResultFound),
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
                          ],
                        );
                      } else {
                        return SizedBox(
                          height: 300.h,
                          child: ValueListenableBuilder(
                              valueListenable: isPlaying,
                              builder: (context, isPLayingSong, _) {
                                return ListView.builder(
                                  itemCount: state.songs.length,
                                  itemBuilder: (context, index) {
                                    return SizedBox(
                                      height: 40.h,
                                      child: Row(
                                        children: [
                                          Container(
                                            height: 33.h,
                                            width: 33.w,
                                            decoration: BoxDecoration(
                                              image: DecorationImage(
                                                image: NetworkImage(state
                                                    .songs[index]
                                                    .thumbArtiFileUrl),
                                                fit: BoxFit.fill,
                                              ),
                                            ),
                                          ),
                                          20.wGap,
                                          TextWidget(
                                            textContent:
                                                state.songs[index].title,
                                            tStyle: theme
                                                .extension<
                                                    TextStyleThemeExtension>()!
                                                .medium14!
                                                .copyWith(
                                                  color: Colors.black,
                                                ),
                                          ),
                                          const Spacer(),
                                          CustomSvgIcons(
                                            height: 15.h,
                                            touchableHeight: 20.h,
                                            touchableWidth: 20.w,
                                            icon: isPLayingSong
                                                ? (index ==
                                                        _playerService
                                                            .songIndex)
                                                    ? SvgIcons.pauseIcon
                                                    : SvgIcons.playIcon
                                                : SvgIcons.playIcon,
                                            onTap: () {
                                              if (_playerService.isPlaying) {
                                                _playerService.stopAudio();
                                                isPlaying.value = false;
                                              } else {
                                                List<String> songUrls = [];
                                                for (var i in state.songs) {
                                                  songUrls.add(i.artiFileUrl);
                                                }

                                                _playerService.playAudio(
                                                  AudioArguments(
                                                    songsUrl: songUrls,
                                                    index: index,
                                                  ),
                                                );
                                                isPlaying.value = true;
                                              }
                                            },
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                );
                              }),
                        );
                      }
                    } else {
                      return Column(
                        children: [
                          Align(
                            alignment: Alignment.center,
                            child: Image.asset(
                                height: 200.h,
                                width: 200.w,
                                AssetsPath.noResultFound),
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
                        ],
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        );
      },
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
}
