// import 'dart:io';
// import 'dart:math';
// import 'dart:ui';
// import 'package:daiv/common_import.dart';
// import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
// import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
// import 'package:daiv/core/local_storage/secure_storage.dart';
// import 'package:daiv/module/temple/domain/temple_repo_impl.dart';
// import 'package:daiv/module/temple/presentation/bloc/temple_bloc.dart';
// import 'package:daiv/module/temple/presentation/screens/create_temple/presentation/screens/create_temple_screen.dart';
// import 'package:daiv/module/temple/presentation/widgets/png_card_button.dart';
// import 'package:daiv/module/temple/presentation/screens/tooltip.dart';
// import 'package:daiv/utils/audio_common_service.dart';
// import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
// import 'package:daiv/utils/common_widgets/custom_bottom_sheet.dart';
// import 'package:daiv/utils/common_widgets/custom_lottie_animation.dart';
// import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
// import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
// import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
// import 'package:daiv/utils/constants/assets_path.dart';
// import 'package:daiv/utils/constants/enums.dart';
// import 'package:daiv/utils/constants/routes_name.dart';
// import 'package:daiv/utils/constants/tune_assets.dart';
// import 'package:daiv/utils/extensions/num_extensions.dart';
// import 'package:daiv/utils/extensions/string_extensions.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
// import 'package:go_router/go_router.dart';
// import 'package:lottie/lottie.dart';
// import 'package:showcaseview/showcaseview.dart';
//
// import '../../../../custom_avathar.dart';
//
// class TempleScreen extends StatefulWidget {
//   const TempleScreen({super.key});
//
//   @override
//   State<TempleScreen> createState() => _TempleScreenState();
// }
//
// class _TempleScreenState extends State<TempleScreen>
//     with TickerProviderStateMixin {
//   final ScrollController _scrollController = ScrollController();
//   final AudioPlayerService _playerService = AudioPlayerService();
//   final ValueNotifier<bool> isPlaying = ValueNotifier<bool>(false);
//   final ValueNotifier<int> indexController = ValueNotifier<int>(0);
//
//   late TempleBloc _bloc;
//   final TextEditingController _searchMusic = TextEditingController();
//   final List<String> selectedIndex = [];
//   final ValueNotifier<int> selectedFlower = ValueNotifier<int>(0);
//   final ValueNotifier<bool> isMute = ValueNotifier<bool>(false);
//   final ValueNotifier<String> sholokaBeej = ValueNotifier<String>('');
//   late AnimationController _bellController;
//   late AnimationController _artiController;
//   late AnimationController _flowerController;
//   bool isTutorialComplete = false;
//   final GlobalKey _shankKey = GlobalKey();
//   final GlobalKey _aartiKey = GlobalKey();
//   final GlobalKey _flowerKey = GlobalKey();
//   final GlobalKey _bellKey = GlobalKey();
//
//   late PageController _pageController;
//   double currentPage = 2.0;
//
//   final List<String> avatarImages = [
//     AssetsPath.god1,
//     AssetsPath.god2,
//     AssetsPath.god3,
//     AssetsPath.god1,
//     AssetsPath.god2,
//   ];
//
//   @override
//   void initState() {
//     _bellController = AnimationController(vsync: this);
//     _artiController = AnimationController(vsync: this);
//     _flowerController = AnimationController(vsync: this);
//     _bloc = TempleBloc(TempleRepoImpl())..add(GetTempleGodEvent());
//     _scrollController.addListener(
//       () => indexController.value = (_scrollController.offset / 345.w).round(),
//     );
//
//     _pageController = PageController(
//       initialPage: currentPage.toInt(),
//       viewportFraction: 0.35, // Show some of left/right
//     );
//     _pageController.addListener(() {
//       setState(() {
//         currentPage = _pageController.page ?? currentPage;
//       });
//     });
//
//     super.initState();
//   }
//
//   @override
//   void dispose() {
//     _pageController.dispose();
//     _searchMusic.dispose();
//     _bellController.dispose();
//     _artiController.dispose();
//     _flowerController.dispose();
//     selectedFlower.dispose();
//     isMute.dispose();
//     _playerService.stopAudio();
//     super.dispose();
//   }
//
//   Future<File?> getLocalImageFile(String name) async {
//     final path = await getLocalImagePath(name);
//     final file = File(path);
//     return file.existsSync() ? file : null;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final avatarSpacing = 40.0;
//
//     List<int> sortedIndices = List.generate(avatarImages.length, (i) => i);
//     sortedIndices.sort((a, b) {
//       double da = (a - currentPage).abs();
//       double db = (b - currentPage).abs();
//       return db.compareTo(da);
//     });
//     final appLocalizations = AppLocalizations.of(context)!;
//     final style = Theme.of(context).extension<TextStyleThemeExtension>()!;
//     return ShowCaseWidget(
//       builder: (BuildContext context) {
//         return CustomScaffold(
//             resizeToAvoidBottomInset: false,
//             backgroundColor: Colors.black,
//             // appBar: CustomAppBar(
//             //   title: appLocalizations.daivMandir,
//             //   action: [
//             //     ClipRRect(
//             //       borderRadius: BorderRadius.circular(15),
//             //       child: Material(
//             //         color: Colors.white12,
//             //         child: BackdropFilter(
//             //           filter: ImageFilter.blur(
//             //             sigmaX: 10,
//             //             sigmaY: 10,
//             //           ),
//             //           child: SizedBox(
//             //             height: 40.h,
//             //             width: 40.w,
//             //             child: CustomSvgIcons(
            //               onTap: () async {
            //                 final SecureStorage storage = SecureStorage();
            //                 bool val = await storage
            //                     .read(
            //                         key: SecureStorageEnum.templeShowCase.name)
            //                     .toBool();
            //                 if (!val) {
            //                   storage.write(
            //                       key: SecureStorageEnum.templeShowCase.name,
            //                       value: 'true');
            //                 }
            //                 if (context.mounted) {
            //                   _playerService.stopAudio();
            //                   isPlaying.value = false;
            //                   sholokaBeej.value = '';
            //                   context
            //                       .push(Routes.showCaseCreateTempleScreen,
            //                           extra: !val)
            //                       .then((index) {
            //                     _bloc.add(GetTempleGodEvent());
            //                   });
            //                 }
            //               },
//             //               icon: SvgIcons.editIcon,
//             //               color: Colors.white,
//             //             ),
//             //           ),
//             //         ),
//             //       ),
//             //     ),
//             //     15.wGap,
//             //     ClipRRect(
//             //       borderRadius: BorderRadius.circular(15),
//             //       child: Material(
//             //         color: Colors.white12,
//             //         child: ValueListenableBuilder(
//             //           valueListenable: isMute,
//             //           builder: (context, val, _) {
//             //             return GestureDetector(
//             //               onTap: () {
//             //                 if (val) {
//             //                   _playerService.unMuteAudio();
//             //                 } else {
//             //                   _playerService.muteAudio();
//             //                 }
//             //                 isMute.value = !isMute.value;
//             //               },
//             //               child: BackdropFilter(
//             //                 filter: ImageFilter.blur(
//             //                   sigmaX: 10,
//             //                   sigmaY: 10,
//             //                 ),
//             //                 child: SizedBox(
//             //                   height: 40.h,
//             //                   width: 40.w,
//             //                   child: CustomSvgIcons(
//             //                     color: Colors.white,
//             //                     icon: val
//             //                         ? SvgIcons.muteIcon
//             //                         : SvgIcons.speakerIcon,
//             //                   ),
//             //                 ),
//             //               ),
//             //             );
//             //           },
//             //         ),
//             //       ),
//             //     ),
//             //     15.wGap,
//             //   ],
//             // ),
//             appBar: PreferredSize(
//               preferredSize: const Size.fromHeight(90),
//               child: LayoutBuilder(
//                 builder: (context, constraints) {
//                   return Material(
//                     elevation: 0,
//                     color: Colors.transparent,
//                     child: LayoutBuilder(
//                       builder: (context, constraints) {
//                         final screenWidth = constraints.maxWidth;
//
//                         return Stack(
//                           clipBehavior: Clip.none,
//                           children: [
//                             AnimatedBuilder(
//                               animation: _pageController,
//                               builder: (context, child) {
//                                 double currentPage = _pageController
//                                             .hasClients &&
//                                         _pageController.page != null
//                                     ? _pageController.page!
//                                     : _pageController.initialPage.toDouble();
//
//                                 List<int> sortedIndices = List.generate(
//                                     avatarImages.length, (i) => i);
//                                 sortedIndices.sort((a, b) =>
//                                     ((a - currentPage).abs())
//                                         .compareTo((b - currentPage).abs()));
//
//                                 return Stack(
//                                   children: sortedIndices.map((index) {
//                                     double dx =
//                                         (index - currentPage) * avatarSpacing;
//                                     double scale = 1 -
//                                         (0.2 * (index - currentPage).abs())
//                                             .clamp(0.0, 0.2);
//                                     double opacity = 1 -
//                                         (0.5 * (index - currentPage).abs())
//                                             .clamp(0.0, 0.5);
//
//                                     return Positioned(
//                                       top: 50,
//                                       left: screenWidth / 2 - 40 + dx,
//                                       child: Opacity(
//                                         opacity: opacity,
//                                         child: Transform.scale(
//                                           scale: scale,
//                                           child: _buildAvatar(index),
//                                         ),
//                                       ),
//                                     );
//                                   }).toList(),
//                                 );
//                               },
//                             ),
//                             Positioned.fill(
//                               child: PageView.builder(
//                                 controller: _pageController,
//                                 itemCount: avatarImages.length,
//                                 itemBuilder: (context, index) =>
//                                     const SizedBox(),
//                               ),
//                             ),
//                           ],
//                         );
//                       },
//                     ),
//                   );
//                   ;
//                 },
//               ),
//             ),
//             body: Container(
//               decoration: const BoxDecoration(
//                 image: DecorationImage(
//                   image: AssetImage(
//                     AssetsPath.templeImg,
//                   ),
//                   fit: BoxFit.fill,
//                 ),
//               ),
//               child: Stack(
//                 children: [
//                   Padding(
//                     padding: EdgeInsets.symmetric(horizontal: 15.w),
//                     child: BlocProvider(
//                       create: (_) => _bloc,
//                       child: Column(
//                         children: [
//                           SizedBox(
//                             height: 260.h,
//                             width: 90.w,
//                             child: CustomLottieAnimation(
//                               assets: LottieAnimation.bellAnimation,
//                               controller: _bellController,
//                               onLoaded: (composition) {
//                                 _bellController.duration = composition.duration;
//                               },
//                             ),
//                           ),
//                           10.hGap,
//                           SizedBox(
//                             height: 510.h,
//                             child: Stack(
//                               alignment: Alignment.bottomCenter,
//                               children: [
//                                 ///up one one
//
//                                 BlocBuilder<TempleBloc, TempleState>(
//                                   buildWhen: (pre, cur) {
//                                     return (cur is TempleGodState);
//                                   },
//                                   builder: (context, state) {
//                                     if (state is TempleGodState) {
//                                       return Positioned(
//                                         top: 0,
//                                         child: SizedBox(
//                                           height: 420.h,
//                                           width: 345.w,
//                                           child: ListView.builder(
//                                             physics: const PageScrollPhysics(),
//                                             scrollDirection: Axis.horizontal,
//                                             controller: _scrollController,
//                                             itemCount: state.gods.length,
//                                             itemBuilder: (context, index) {
//                                               final item = state.gods[index];
//                                               return SizedBox(
//                                                 width: 345.w,
//                                                 child: Image.file(
//                                                   File(item.dietyUrl),
//                                                   fit: BoxFit.contain,
//                                                 ),
//                                               );
//                                             },
//                                           ),
//                                         ),
//                                       );
//                                     } else {
//                                       return const SizedBox.shrink();
//                                     }
//                                   },
//                                 ),
//                                 BlocBuilder<TempleBloc, TempleState>(
//                                   buildWhen: (prev, cur) {
//                                     return (cur is FlowerShowerState);
//                                   },
//                                   builder: (context, state) {
//                                     if (state is FlowerShowerState) {
//                                       return Positioned(
//                                         top: 260.h,
//                                         left: 0.w,
//                                         child: Row(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.spaceBetween,
//                                           children: [
//                                             CustomLottieAnimation(
//                                               width: 175.w,
//                                               controller: _flowerController,
//                                               assets: state.leftAssets,
//                                               onLoaded: (composition) {
//                                                 _flowerController.duration =
//                                                     composition.duration;
//                                               },
//                                             ),
//                                             CustomLottieAnimation(
//                                               width: 175.w,
//                                               controller: _flowerController,
//                                               assets: state.rightAssets,
//                                               onLoaded: (composition) {
//                                                 _flowerController.duration =
//                                                     composition.duration;
//                                               },
//                                             ),
//                                           ],
//                                         ),
//                                       );
//                                     } else {
//                                       return Positioned(
//                                         top: 70.h,
//                                         left: 0.w,
//                                         child: Row(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.spaceBetween,
//                                           children: [
//                                             CustomLottieAnimation(
//                                               width: 175.w,
//                                               controller: _flowerController,
//                                               assets:
//                                                   LottieAnimation.hibiscusLeft,
//                                               onLoaded: (composition) {
//                                                 _flowerController.duration =
//                                                     composition.duration;
//                                               },
//                                             ),
//                                             CustomLottieAnimation(
//                                               width: 175.w,
//                                               controller: _flowerController,
//                                               assets:
//                                                   LottieAnimation.hibiscusRight,
//                                               onLoaded: (composition) {
//                                                 _flowerController.duration =
//                                                     composition.duration;
//                                               },
//                                             ),
//                                           ],
//                                         ),
//                                       );
//                                     }
//                                   },
//                                 ),
//
//                                 ///down one
//                                 CustomLottieAnimation(
//                                   height: 180.h,
//                                   width: 270.w,
//                                   controller: _artiController,
//                                   assets: LottieAnimation.aartiAnimation,
//                                   onLoaded: (composition) {
//                                     _artiController.duration =
//                                         composition.duration;
//                                   },
//                                 ),
//
//                                 // Positioned(
//                                 //   bottom: 20.h,
//                                 //   child: CustomLottieAnimation(
//                                 //     height: 180.h,
//                                 //     width: 270.w,
//                                 //     controller: _artiController,
//                                 //     assets: LottieAnimation.aartiAnimation,
//                                 //     onLoaded: (composition) {
//                                 //       _artiController.duration = composition.duration;
//                                 //     },
//                                 //   ),
//                                 // ),
//                                 BlocBuilder<TempleBloc, TempleState>(
//                                   buildWhen: (pre, cur) {
//                                     return (cur is TempleGodState);
//                                   },
//                                   builder: (context, state) {
//                                     if (state is TempleGodState) {
//                                       return ValueListenableBuilder(
//                                           valueListenable: sholokaBeej,
//                                           builder: (context, val, _) {
//                                             return Row(
//                                               mainAxisAlignment:
//                                                   MainAxisAlignment
//                                                       .spaceBetween,
//                                               children: [
//                                                 GestureDetector(
//                                                   onTap: () {
//                                                     if (_playerService
//                                                         .isPlaying) {
//                                                       _playerService
//                                                           .stopAudio();
//                                                       isPlaying.value = false;
//                                                       sholokaBeej.value = '';
//                                                     } else {
//                                                       _playerService.playAudio(
//                                                         AudioArguments(
//                                                           songsUrl: [
//                                                             state
//                                                                 .gods[
//                                                                     indexController
//                                                                         .value]
//                                                                 .stotraUrl
//                                                           ],
//                                                           index: 0,
//                                                         ),
//                                                       );
//                                                       isPlaying.value = true;
//                                                       sholokaBeej.value =
//                                                           appLocalizations
//                                                               .shloka;
//                                                     }
//                                                   },
//                                                   child: DecoratedBox(
//                                                     decoration: BoxDecoration(
//                                                       gradient: (val ==
//                                                               appLocalizations
//                                                                   .shloka)
//                                                           ? const LinearGradient(
//                                                               begin: Alignment
//                                                                   .topLeft,
//                                                               end: Alignment
//                                                                   .bottomRight,
//                                                               colors: [
//                                                                 Color(
//                                                                     0xffCD9738),
//                                                                 Color(
//                                                                     0xffFFEAAE),
//                                                                 Color(
//                                                                     0xffF2CF66),
//                                                                 Color(
//                                                                     0xffAE6F29),
//                                                               ],
//                                                             )
//                                                           : null,
//                                                       borderRadius:
//                                                           BorderRadius.circular(
//                                                               15),
//                                                     ),
//                                                     child: Container(
//                                                       margin:
//                                                           const EdgeInsets.all(
//                                                               1.0),
//                                                       decoration: BoxDecoration(
//                                                         color: Colors.black54,
//                                                         borderRadius:
//                                                             BorderRadius
//                                                                 .circular(15),
//                                                       ),
//                                                       child: ClipRRect(
//                                                         borderRadius:
//                                                             BorderRadius
//                                                                 .circular(15),
//                                                         child: Material(
//                                                           color: Colors.white12,
//                                                           child: BackdropFilter(
//                                                             filter: ImageFilter
//                                                                 .blur(
//                                                                     sigmaX: 10,
//                                                                     sigmaY: 10),
//                                                             child: SizedBox(
//                                                               height: 60.h,
//                                                               width: 90.w,
//                                                               child: Column(
//                                                                 mainAxisAlignment:
//                                                                     MainAxisAlignment
//                                                                         .spaceEvenly,
//                                                                 children: [
//                                                                   CustomSvgIcons(
//                                                                     icon: SvgIcons
//                                                                         .shlokaIcon,
//                                                                   ),
//                                                                   TextWidget(
//                                                                     textContent:
//                                                                         appLocalizations
//                                                                             .shloka,
//                                                                     tStyle: style
//                                                                         .medium12!
//                                                                         .copyWith(
//                                                                             color:
//                                                                                 Colors.white),
//                                                                   )
//                                                                 ],
//                                                               ),
//                                                             ),
//                                                           ),
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 GestureDetector(
//                                                   onTap: () {
//                                                     if (_playerService
//                                                         .isPlaying) {
//                                                       _playerService
//                                                           .stopAudio();
//                                                       isPlaying.value = false;
//                                                       sholokaBeej.value = '';
//                                                     } else {
//                                                       _playerService.playAudio(
//                                                         AudioArguments(
//                                                           songsUrl: [
//                                                             state
//                                                                 .gods[
//                                                                     indexController
//                                                                         .value]
//                                                                 .beejMantraUrl
//                                                           ],
//                                                           index: 0,
//                                                         ),
//                                                       );
//                                                       isPlaying.value = true;
//                                                       sholokaBeej.value =
//                                                           appLocalizations
//                                                               .beejMantra;
//                                                     }
//                                                   },
//                                                   child: DecoratedBox(
//                                                     decoration: BoxDecoration(
//                                                       gradient: (val ==
//                                                               appLocalizations
//                                                                   .beejMantra)
//                                                           ? const LinearGradient(
//                                                               begin: Alignment
//                                                                   .topLeft,
//                                                               end: Alignment
//                                                                   .bottomRight,
//                                                               colors: [
//                                                                 Color(
//                                                                     0xffCD9738),
//                                                                 Color(
//                                                                     0xffFFEAAE),
//                                                                 Color(
//                                                                     0xffF2CF66),
//                                                                 Color(
//                                                                     0xffAE6F29),
//                                                               ],
//                                                             )
//                                                           : null,
//                                                       borderRadius:
//                                                           BorderRadius.circular(
//                                                               15),
//                                                     ),
//                                                     child: Container(
//                                                       margin:
//                                                           const EdgeInsets.all(
//                                                               1.0),
//                                                       decoration: BoxDecoration(
//                                                         color: Colors.black54,
//                                                         borderRadius:
//                                                             BorderRadius
//                                                                 .circular(15),
//                                                       ),
//                                                       child: ClipRRect(
//                                                         borderRadius:
//                                                             BorderRadius
//                                                                 .circular(15),
//                                                         child: Material(
//                                                           color: Colors.white12,
//                                                           child: BackdropFilter(
//                                                             filter: ImageFilter
//                                                                 .blur(
//                                                                     sigmaX: 10,
//                                                                     sigmaY: 10),
//                                                             child: SizedBox(
//                                                               height: 60.h,
//                                                               width: 90.w,
//                                                               child: Column(
//                                                                 mainAxisAlignment:
//                                                                     MainAxisAlignment
//                                                                         .spaceEvenly,
//                                                                 children: [
//                                                                   CustomSvgIcons(
//                                                                     icon: SvgIcons
//                                                                         .beejMantraIcon,
//                                                                   ),
//                                                                   TextWidget(
//                                                                     textContent:
//                                                                         appLocalizations
//                                                                             .beejMantra,
//                                                                     tStyle: style
//                                                                         .medium12!
//                                                                         .copyWith(
//                                                                             color:
//                                                                                 Colors.white),
//                                                                   )
//                                                                 ],
//                                                               ),
//                                                             ),
//                                                           ),
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ],
//                                             );
//                                           });
//                                     } else {
//                                       return const SizedBox.shrink();
//                                     }
//                                   },
//                                 )
//                               ],
//                             ),
//                           ),
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               SizedBox(
//                                 height: 20.h,
//                                 child: BlocBuilder<TempleBloc, TempleState>(
//                                     buildWhen: (pre, cur) {
//                                   return (cur is TempleGodState);
//                                 }, builder: (context, state) {
//                                   if (state is TempleGodState) {
//                                     return ValueListenableBuilder(
//                                       valueListenable: indexController,
//                                       builder: (context, val, _) {
//                                         _playerService.stopAudio();
//                                         return Row(
//                                           children: List.generate(
//                                             state.gods.length,
//                                             (index) {
//                                               return Container(
//                                                 margin: EdgeInsets.symmetric(
//                                                     horizontal: 2.w),
//                                                 height: 8.h,
//                                                 width: 8.w,
//                                                 decoration: BoxDecoration(
//                                                   shape: BoxShape.circle,
//                                                   color: val == index
//                                                       ? const Color(0xff5E3516)
//                                                       : Colors.white,
//                                                 ),
//                                               );
//                                             },
//                                           ),
//                                         );
//                                       },
//                                     );
//                                   } else {
//                                     return const SizedBox.shrink();
//                                   }
//                                 }),
//                               ),
//                             ],
//                           )
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             bottomSheet: Container(
//               height: 100.h,
//               decoration: BoxDecoration(
//                 gradient: const LinearGradient(
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                   colors: [Colors.grey, Colors.black87],
//                 ),
//                 borderRadius: BorderRadius.circular(0),
//               ),
//               child: ClipRRect(
//                 child: BackdropFilter(
//                   filter: ImageFilter.blur(sigmaX: 10, sigmaY: 1),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: [
//
//                       Showcase(
//                         key: _shankKey,
//                         title: 'Tap on this to play Shankh',
//                         description: '',
//                         disposeOnTap: true,
//                         titleTextStyle: const TextStyle(fontSize: 13),
//                         onTargetClick: () {
//                           // Optional: play sound
//                           //_playerService.playTune(TunePath.shankSound);
//                         },
//                         child: PngCardButton(
//                           buttonIcon: AssetsPath.shankIcon,
//                           onPressed: () {
//                             _playerService.playTune(TunePath.shankSound);
//                           },
//                         ),
//                       ),
//                       Showcase(
//                         key: _aartiKey,
//                         title: 'Tap on this to do Aarti',
//                         description: '',
//                         disposeOnTap: true,
//                         titleTextStyle: const TextStyle(fontSize: 13),
//                         onTargetClick: () {
//                           // Optional: play sound
//                           //_playerService.playTune(TunePath.shankSound);
//                         },
//                         child: Stack(
//                           children: [
//                             PngCardButton(
//                               buttonIcon: AssetsPath.diyaIcon,
//                               onPressed: () {
//                                 _artiController.reset();
//                                 _artiController.forward();
//                               },
//                             ),
//                           ],
//                         ),
//                       ),
//                       Showcase(
//                         key: _flowerKey,
//                         title: 'Tap on this to offer flowers',
//                         description: '',
//                         disposeOnTap: true,
//                         titleTextStyle: const TextStyle(fontSize: 13),
//                         onTargetClick: () {
//                           // Optional: play sound
//                           //_playerService.playTune(TunePath.shankSound);
//                         },
//                         child: PngCardButton(
//                           buttonIcon: AssetsPath.yMari,
//                           onPressed: () {
//                             _showFlowerBottomSheet(context);
//                           },
//                         ),
//                       ),
//                       Showcase(
//                         key: _bellKey,
//                         titleTextStyle: const TextStyle(fontSize: 13),
//                         title: 'Tap on this to play the bell',
//                         description: '',
//                         disposeOnTap: true,
//                         onTargetClick: () {
//                           // Optional: play sound
//                           //_playerService.playTune(TunePath.shankSound);
//                         },
//                         child: PngCardButton(
//                           buttonIcon: AssetsPath.bellIcon,
//                           onPressed: () {
//                             _bellController.reset();
//                             _bellController.forward();
//                             _playerService.playTune(TunePath.bellSound);
//                           },
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             )
//
//             // isTutorialComplete
//             //     ? Container(
//             //         height: 100.h,
//             //         decoration: BoxDecoration(
//             //           gradient: const LinearGradient(
//             //             begin: Alignment.topCenter,
//             //             end: Alignment.bottomCenter,
//             //             colors: [
//             //               Colors.grey,
//             //               Colors.black87,
//             //             ],
//             //           ),
//             //           borderRadius: BorderRadius.circular(0),
//             //         ),
//             //         child: ClipRRect(
//             //           child: BackdropFilter(
//             //             filter: ImageFilter.blur(sigmaX: 10, sigmaY: 1),
//             //             child: Row(
//             //               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             //               children: [
//             //                 PngCardButton(
//             //                   buttonIcon: AssetsPath.shankIcon,
//             //                   onPressed: () {
//             //                     _playerService.playTune(TunePath.shankSound);
//             //                   },
//             //                 ),
//             //                 PngCardButton(
//             //                   buttonIcon: AssetsPath.diyaIcon,
//             //                   onPressed: () {
//             //                     _artiController.reset();
//             //                     _artiController.forward();
//             //                   },
//             //                 ),
//             //                 PngCardButton(
//             //                   buttonIcon: AssetsPath.yMari,
//             //                   onPressed: () {
//             //                     _showFlowerBottomSheet(context);
//             //                   },
//             //                 ),
//             //                 PngCardButton(
//             //                   buttonIcon: AssetsPath.bellIcon,
//             //                   onPressed: () {
//             //                     _bellController.reset();
//             //                     _bellController.forward();
//             //                     _playerService.playTune(TunePath.bellSound);
//             //                   },
//             //                 ),
//             //                 // CardButton(
//             //                 //   buttonIcon: SvgIcons.musicIcon,
//             //                 //   onPressed: () {
//             //                 //     _showMusicBottomSheet(context);
//             //                 //   },
//             //                 // )
//             //               ],
//             //             ),
//             //           ),
//             //         ),
//             //       )
//             //     : SizedBox(),
//             );
//       },
//     );
//   }
//
//   _showMusicBottomSheet(BuildContext context) {
//     final theme = Theme.of(context);
//     final dialogBloc = TempleBloc(TempleRepoImpl())..add(GetAllArtiSongEvent());
//     showModalBottomSheet(
//       backgroundColor: Colors.white,
//       elevation: 0,
//       context: context,
//       isScrollControlled: false,
//       builder: (context) {
//         return CustomBottomSheetContent(
//           outerPadding: EdgeInsets.zero,
//           widget: BlocProvider<TempleBloc>(
//             create: (_) => dialogBloc,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     TextWidget(
//                       textContent: 'Choose',
//                       tStyle: theme
//                           .extension<TextStyleThemeExtension>()!
//                           .semiBold16!
//                           .copyWith(
//                             color: Colors.black,
//                           ),
//                     ),
//                     CustomSvgIcons(
//                       height: 15.h,
//                       icon: SvgIcons.closeIcon,
//                       onTap: () {
//                         context.pop();
//                       },
//                     ),
//                   ],
//                 ),
//                 24.hGap,
//                 Container(
//                   height: 45.h,
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(8),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.grey.withOpacity(0.5),
//                         spreadRadius: 0,
//                         blurRadius: 10,
//                         offset: const Offset(0, 5),
//                       ),
//                     ],
//                   ),
//                   child: TextField(
//                     controller: _searchMusic,
//                     onChanged: (text) {
//                       dialogBloc.add(SearchArtiEvent(query: text));
//                     },
//                     style: theme
//                         .extension<TextStyleThemeExtension>()!
//                         .regular12!
//                         .copyWith(
//                           color: const Color(0xff67687C),
//                         ),
//                     textAlignVertical: TextAlignVertical.top,
//                     decoration: InputDecoration(
//                       border: InputBorder.none,
//                       focusedErrorBorder: InputBorder.none,
//                       focusedBorder: InputBorder.none,
//                       contentPadding: const EdgeInsets.only(top: 8),
//                       enabledBorder: InputBorder.none,
//                       errorBorder: InputBorder.none,
//                       hintText: 'Search',
//                       isDense: true,
//                       hintStyle: theme
//                           .extension<TextStyleThemeExtension>()!
//                           .regular12!
//                           .copyWith(
//                             color: const Color(0xff67687C),
//                           ),
//                       prefixIcon: CustomSvgIcons(
//                         icon: SvgIcons.searchIcon,
//                         height: 15.h,
//                       ),
//                     ),
//                   ),
//                 ),
//                 25.hGap,
//                 BlocBuilder<TempleBloc, TempleState>(
//                   buildWhen: (pre, cur) {
//                     return (cur is AllArtiStata);
//                   },
//                   builder: (context, state) {
//                     if (state is AllArtiStata) {
//                       if (state.songs.isEmpty) {
//                         return Column(
//                           children: [
//                             Align(
//                               alignment: Alignment.center,
//                               child: Image.asset(
//                                   height: 200.h,
//                                   width: 200.w,
//                                   AssetsPath.noResultFound),
//                             ),
//                             Align(
//                               alignment: Alignment.center,
//                               child: TextWidget(
//                                 textContent: 'No Result Found',
//                                 tStyle: theme
//                                     .extension<TextStyleThemeExtension>()!
//                                     .semiBold16!
//                                     .copyWith(
//                                       color: Colors.black,
//                                     ),
//                               ),
//                             )
//                           ],
//                         );
//                       } else {
//                         return SizedBox(
//                           height: 300.h,
//                           child: ValueListenableBuilder(
//                               valueListenable: isPlaying,
//                               builder: (context, isPLayingSong, _) {
//                                 return ListView.builder(
//                                   itemCount: state.songs.length,
//                                   itemBuilder: (context, index) {
//                                     return Container(
//                                       margin: EdgeInsets.only(bottom: 3.h),
//                                       height: 40.h,
//                                       child: Row(
//                                         children: [
//                                           Container(
//                                             height: 33.h,
//                                             width: 33.w,
//                                             decoration: BoxDecoration(
//                                               image: DecorationImage(
//                                                 image: NetworkImage(state
//                                                     .songs[index]
//                                                     .thumbArtiFileUrl),
//                                                 fit: BoxFit.fill,
//                                               ),
//                                             ),
//                                           ),
//                                           20.wGap,
//                                           TextWidget(
//                                             textContent:
//                                                 state.songs[index].title,
//                                             tStyle: theme
//                                                 .extension<
//                                                     TextStyleThemeExtension>()!
//                                                 .medium14!
//                                                 .copyWith(
//                                                   color: Colors.black,
//                                                 ),
//                                           ),
//                                           const Spacer(),
//                                           CustomSvgIcons(
//                                             height: 15.h,
//                                             touchableHeight: 20.h,
//                                             touchableWidth: 20.w,
//                                             icon: isPLayingSong
//                                                 ? (index ==
//                                                         _playerService
//                                                             .songIndex)
//                                                     ? SvgIcons.pauseIcon
//                                                     : SvgIcons.playIcon
//                                                 : SvgIcons.playIcon,
//                                             onTap: () {
//                                               if (_playerService.isPlaying) {
//                                                 _playerService.stopAudio();
//                                                 isPlaying.value = false;
//                                               } else {
//                                                 List<String> songUrls = [];
//                                                 for (var i in state.songs) {
//                                                   songUrls.add(i.artiFileUrl);
//                                                 }
//
//                                                 _playerService.playAudio(
//                                                   AudioArguments(
//                                                     songsUrl: songUrls,
//                                                     index: index,
//                                                   ),
//                                                 );
//                                                 isPlaying.value = true;
//                                               }
//                                             },
//                                           ),
//                                         ],
//                                       ),
//                                     );
//                                   },
//                                 );
//                               }),
//                         );
//                       }
//                     } else {
//                       return Column(
//                         children: [
//                           Align(
//                             alignment: Alignment.center,
//                             child: Image.asset(
//                                 height: 200.h,
//                                 width: 200.w,
//                                 AssetsPath.noResultFound),
//                           ),
//                           Align(
//                             alignment: Alignment.center,
//                             child: TextWidget(
//                               textContent: 'No Result Found',
//                               tStyle: theme
//                                   .extension<TextStyleThemeExtension>()!
//                                   .semiBold16!
//                                   .copyWith(
//                                     color: Colors.black,
//                                   ),
//                             ),
//                           )
//                         ],
//                       );
//                     }
//                   },
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   _showFlowerBottomSheet(BuildContext context) {
//     List flower = [
//       AssetsPath.wRose,
//       AssetsPath.rRose,
//       AssetsPath.hibiscus,
//       AssetsPath.lotus,
//       AssetsPath.rLily,
//       AssetsPath.spring,
//       AssetsPath.neriuem,
//       AssetsPath.lavender,
//       AssetsPath.rMari,
//       AssetsPath.yMari,
//       AssetsPath.wLily,
//       AssetsPath.jasmine,
//     ];
//     final theme = Theme.of(context);
//
//     showModalBottomSheet(
//       backgroundColor: Colors.white,
//       elevation: 0,
//       context: context,
//       isScrollControlled: false,
//       builder: (context) {
//         return CustomBottomSheetContent(
//           outerPadding: EdgeInsets.zero,
//           widget: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   TextWidget(
//                     textContent: 'Choose Flower',
//                     tStyle: theme
//                         .extension<TextStyleThemeExtension>()!
//                         .semiBold16!
//                         .copyWith(
//                           color: Colors.black,
//                         ),
//                   ),
//                   CustomSvgIcons(
//                     height: 15.h,
//                     icon: SvgIcons.closeIcon,
//                     onTap: () {
//                       context.pop();
//                     },
//                   ),
//                 ],
//               ),
//               24.hGap,
//               if (flower.isEmpty) ...[
//                 Align(
//                   alignment: Alignment.center,
//                   child: Image.asset(
//                       height: 200.h, width: 200.w, AssetsPath.noResultFound),
//                 ),
//                 Align(
//                   alignment: Alignment.center,
//                   child: TextWidget(
//                     textContent: 'No Result Found',
//                     tStyle: theme
//                         .extension<TextStyleThemeExtension>()!
//                         .semiBold16!
//                         .copyWith(
//                           color: Colors.black,
//                         ),
//                   ),
//                 )
//               ] else
//                 SizedBox(
//                   height: 350.h,
//                   child: ValueListenableBuilder(
//                     valueListenable: selectedFlower,
//                     builder: (context, val, _) {
//                       return GridView.builder(
//                         itemCount: flower.length,
//                         gridDelegate:
//                             const SliverGridDelegateWithFixedCrossAxisCount(
//                           crossAxisCount: 4,
//                           childAspectRatio: 1.0,
//                           crossAxisSpacing: 5,
//                           mainAxisSpacing: 5,
//                         ),
//                         itemBuilder: (BuildContext context, int index) {
//                           return GestureDetector(
//                             onTap: () {
//                               selectedFlower.value = index;
//                               context.pop();
//                               _bloc.add(
//                                   FlowerShowerEvent(assetName: flower[index]));
//                               _flowerController.reset();
//                               _flowerController.forward();
//                             },
//                             child: Container(
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(12),
//                                 color: val == index
//                                     ? const Color(0xffCD9738)
//                                     : null,
//                               ),
//                               child: DecoratedBox(
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(12),
//                                   gradient: val == index
//                                       ? theme
//                                           .extension<CustomCardTheme>()!
//                                           .outLineBorderGradient
//                                       : theme
//                                           .extension<CustomCardTheme>()!
//                                           .outLineDisableBorderGradient,
//                                 ),
//                                 child: Container(
//                                   height: 74.h,
//                                   width: 74.w,
//                                   margin: const EdgeInsets.all(2),
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(12),
//                                     color: Colors.white,
//                                   ),
//                                   child: Image.asset(
//                                     flower[index],
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           );
//                         },
//                       );
//                     },
//                   ),
//                 )
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   Widget _buildAvatar(int index) {
//     final double diff = index - currentPage;
//     final bool isCenter = diff.abs() < 0.5;
//     final double scale = 1.0 - min(diff.abs() * 0.3, 0.3);
//     final double radius = isCenter ? 34 : 46;
//
//     return Transform.scale(
//       scale: scale,
//       child: GestureDetector(
//         onTap: () {
//           HapticFeedback.selectionClick();
//           print('Tapped $index');
//         },
//         child: AnimatedContainer(
//           duration: Duration(milliseconds: 200),
//           padding: EdgeInsets.all(isCenter ? 3 : 1),
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             border: isCenter ? Border.all(color: Colors.amber, width: 3) : null,
//             boxShadow: isCenter
//                 ? [
//                     BoxShadow(
//                       color: Colors.amber.withOpacity(0.6),
//                       blurRadius: 10,
//                       spreadRadius: 2,
//                     )
//                   ]
//                 : [],
//           ),
//           child: CircleAvatar(
//             radius: isCenter ? 35 : 40,
//             backgroundImage: AssetImage(avatarImages[index]),
//           ),
//         ),
//       ),
//     );
//   }
// }



// import 'dart:io';
// import 'dart:ui';
// import 'package:daiv/common_import.dart';
// import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
// import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
// import 'package:daiv/config/ui_themes/theme.dart';
// import 'package:daiv/core/local_storage/secure_storage.dart';
// import 'package:daiv/module/temple/domain/temple_repo_impl.dart';
// import 'package:daiv/module/temple/model/get_configured_temple.dart';
// import 'package:daiv/module/temple/model/local_temple.dart';
// import 'package:daiv/module/temple/presentation/bloc/temple_bloc.dart';
// import 'package:daiv/module/temple/presentation/screens/create_temple/presentation/bloc/create_temple_bloc.dart';
// import 'package:daiv/module/temple/presentation/screens/create_temple/presentation/screens/create_temple_screen.dart';
// import 'package:daiv/module/temple/presentation/widgets/png_card_button.dart';
// import 'package:daiv/module/temple/presentation/screens/tooltip.dart';
// import 'package:daiv/utils/audio_common_service.dart';
// import 'package:daiv/utils/common_widgets/custom_bottom_sheet.dart';
// import 'package:daiv/utils/common_widgets/custom_lottie_animation.dart';
// import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
// import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
// import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
// import 'package:daiv/utils/constants/assets_path.dart';
// import 'package:daiv/utils/constants/enums.dart';
// import 'package:daiv/utils/constants/routes_name.dart';
// import 'package:daiv/utils/constants/tune_assets.dart';
// import 'package:daiv/utils/extensions/num_extensions.dart';
// import 'package:daiv/utils/extensions/string_extensions.dart';
// import 'package:dio/dio.dart';
// import 'package:flutter/rendering.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
// import 'package:go_router/go_router.dart';
// import 'package:lottie/lottie.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:showcaseview/showcaseview.dart';
// import 'package:daiv/module/temple/presentation/usecase/hive_helper.dart';
//
// class TempleScreen extends StatefulWidget {
//   const TempleScreen({super.key});
//
//   @override
//   State<TempleScreen> createState() => _TempleScreenState();
// }
//
// class _TempleScreenState extends State<TempleScreen>
//     with TickerProviderStateMixin {
//   final ScrollController _scrollController = ScrollController();
//   final AudioPlayerService _playerService = AudioPlayerService();
//   final ValueNotifier<bool> isPlaying = ValueNotifier<bool>(false);
//   final ValueNotifier<int> indexController = ValueNotifier<int>(0);
//   late TempleBloc _bloc;
//   late CreateTempleBloc _createTempleBloc;
//   final TextEditingController _searchMusic = TextEditingController();
//   final List<String> selectedIndex = [];
//   final ValueNotifier<int> selectedFlower = ValueNotifier<int>(0);
//   final ValueNotifier<bool> isMute = ValueNotifier<bool>(false);
//   final ValueNotifier<String> sholokaBeej = ValueNotifier<String>('');
//   late AnimationController _bellController;
//   late AnimationController _artiController;
//   late AnimationController _flowerController;
//   bool isDownloading = false;
//   bool isTutorialComplete = false;
//   final GlobalKey _shankKey = GlobalKey();
//   final GlobalKey _aartiKey = GlobalKey();
//   final GlobalKey _flowerKey = GlobalKey();
//   final GlobalKey _bellKey = GlobalKey();
//   String downloadPercentageWithMessage = '';
//   bool _showFlowerAnimation = false;
//   bool _isLottieLoaded = false;
//   int _currentPage = 1000;
//
//   int currentHorizontalPage = 1000;
//   static const int initialPage = 1000;
//   final PageController _pageController = PageController(
//     viewportFraction: 1,
//     initialPage: 1000,
//   );
//
//   final PageController _horizontalController =
//   PageController(initialPage: 1000, viewportFraction: 1);
//   final SecureStorage prefs = SecureStorage();
//
//   Future<bool> checkOnboard() async {
//     String? isOnboard =
//     await SecureStorage().read(key: SecureStorageEnum.isTempleOnboard.name);
//     if (isOnboard!.isNotEmpty) {
//       isTutorialComplete = true;
//     } else {
//       isTutorialComplete = false;
//     }
//
//     setState(() {});
//     return isTutorialComplete;
//   }
//
//   @override
//   void initState() {
//     checkOnboard();
//     _createTempleBloc = CreateTempleBloc(repository: TempleRepoImpl());
//     // ..add(GetAllDeity());
//     _bellController = AnimationController(vsync: this);
//     _artiController = AnimationController(vsync: this);
//     _flowerController = AnimationController(vsync: this);
//     _bloc = TempleBloc(TempleRepoImpl())..add(GetTempleGodEvent());
//     _scrollController.addListener(
//           () => indexController.value = (_scrollController.offset / 345.w).round(),
//     );
//
//     _horizontalController.addListener(() {
//       final page = _horizontalController.page?.round() ?? 0;
//       if (page != currentHorizontalPage) {
//         setState(() {
//           currentHorizontalPage = page;
//         });
//         WidgetsBinding.instance.addPostFrameCallback((_) {
//           _scrollToAvatar(page);
//         });
//       }
//     });
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _pageController.addListener(() {
//         if (_pageController.page != null) {
//           setState(() {
//             _currentPage = _pageController.page!.round();
//           });
//         }
//       });
//     });
//     _flowerController.addStatusListener((status) {
//       if (status == AnimationStatus.completed) {
//         setState(() {
//           _showFlowerAnimation = false;
//         });
//       }
//     });
//     super.initState();
//   }
//
//   void _scrollToAvatar(int index) {
//     if (!_pageController.hasClients) return;
//
//     double offset =
//         (index * 80.0) - (MediaQuery.of(context).size.width / 2) + 40;
//     if (offset < 0) offset = 0;
//
//     final maxScroll = _pageController.position.maxScrollExtent;
//     if (offset > maxScroll) offset = maxScroll;
//
//     _pageController.animateToPage(
//       index,
//       duration: const Duration(milliseconds: 300),
//       curve: Curves.easeInOut,
//     );
//   }
//
//   int _getWrappedIndex(int index, int imageLength) {
//     final int len = imageLength;
//     return (index % len + len) % len;
//   }
//
//   @override
//   void dispose() {
//     _pageController.dispose();
//     _searchMusic.dispose();
//     _bellController.dispose();
//     _artiController.dispose();
//     _flowerController.dispose();
//     selectedFlower.dispose();
//     isMute.dispose();
//     _playerService.stopAudio();
//     super.dispose();
//   }
//
//   Future<File?> getLocalImageFile(String name) async {
//     final path = await getLocalImagePath(name);
//     final file = File(path);
//     return file.existsSync() ? file : null;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     const avatarSpacing = 40.0;
//     final appLocalizations = AppLocalizations.of(context)!;
//     final style = Theme.of(context).extension<TextStyleThemeExtension>()!;
//     return MultiBlocProvider(
//       providers: [
//         BlocProvider(
//           create: (_) => _bloc,
//         ),
//         BlocProvider.value(
//           value: _createTempleBloc,
//         ),
//       ],
//       child: BlocListener<CreateTempleBloc, CreateTempleState>(
//         listener: (context, state) async {
//           if (state is GetDeityState) {
//             for (var i in state.allDeity) {
//               isDownloading = true;
//
//               selectedIndex
//                   .addAll(state.allDeity.map((e) => e.parentId.toString()));
//               await downloadAndSaveFile(
//                   i.beejMantraUrl,
//                   '${i.parentId}-beejMantra.mp3',
//                   i.parentId,
//                   i.parentDietyUrl,
//                   i.deityData);
//               await downloadAndSaveFile(i.stotraUrl, '${i.parentId}-stotra.mp3',
//                   i.parentId, i.parentDietyUrl, i.deityData);
//             }
//
//             HiveHelper.saveSelectedDeities(
//                 selectedIndex.map((e) => int.parse(e)).toList());
//
//             isDownloading = false;
//             // _createTempleBloc.add(ConfigTemple(ids: selectedIndex));
//           }
//         },
//         child: ShowCaseWidget(
//           builder: (BuildContext context) {
//             return CustomScaffold(
//                 resizeToAvoidBottomInset: false,
//                 backgroundColor: Colors.black,
//                 appBar: isDownloading
//                     ? null
//                     : PreferredSize(
//                     preferredSize: const Size.fromHeight(90),
//                     child: BlocBuilder<TempleBloc, TempleState>(
//                         buildWhen: (pre, cur) {
//                           return (cur is TempleGodState);
//                         }, builder: (context, state) {
//                       if (state is TempleGodState) {
//                         return LayoutBuilder(
//                             builder: (context, constraints) {
//                               final screenWidth = constraints.maxWidth;
//                               final double currentPage =
//                               _pageController.hasClients &&
//                                   _pageController.page != null
//                                   ? _pageController.page!
//                                   : initialPage.toDouble();
//
//                               int centerIndex = currentPage.round();
//
//                               List<Widget> avatarWidgets = [];
//
//                               for (int i = -2; i <= 2; i++) {
//                                 int offsetFromCenter = i;
//                                 int actualIndex = _getWrappedIndex(
//                                     centerIndex + offsetFromCenter,
//                                     state.gods.length);
//
//                                 double dx = offsetFromCenter * avatarSpacing;
//                                 double scale = 1 -
//                                     (0.2 * offsetFromCenter.abs())
//                                         .clamp(0.0, 0.2);
//                                 double opacity = 1 -
//                                     (0.5 * offsetFromCenter.abs())
//                                         .clamp(0.0, 0.5);
//
//                                 Widget avatar = Positioned(
//                                   top: 50,
//                                   left: screenWidth / 2 - 40 + dx,
//                                   child: Opacity(
//                                     opacity: opacity,
//                                     child: Transform.scale(
//                                       scale: scale,
//                                       child: _buildAvatar(actualIndex,
//                                           offsetFromCenter == 0, state.gods),
//                                     ),
//                                   ),
//                                 );
//
//                                 if (offsetFromCenter == 0) {
//                                   avatarWidgets.add(avatar); // center on top
//                                 } else {
//                                   avatarWidgets.insert(0, avatar); // behind
//                                 }
//                               }
//
//                               return GestureDetector(
//                                 onTap: () async {
//                                   final SecureStorage storage = SecureStorage();
//                                   bool val = await storage
//                                       .read(
//                                       key: SecureStorageEnum
//                                           .templeShowCase.name)
//                                       .toBool();
//                                   if (!val) {
//                                     storage.write(
//                                         key: SecureStorageEnum
//                                             .templeShowCase.name,
//                                         value: 'true');
//                                   }
//                                   if (context.mounted) {
//                                     _playerService.stopAudio();
//                                     isPlaying.value = false;
//                                     sholokaBeej.value = '';
//                                     context
//                                         .push(Routes.showCaseCreateTempleScreen,
//                                         extra: !val)
//                                         .then((index) {
//                                       _bloc.add(GetTempleGodEvent());
//                                     });
//                                   }
//                                 },
//                                 child: ClipRRect(
//                                     borderRadius: BorderRadius.circular(20.0),
//                                     child: BackdropFilter(
//                                       filter: ImageFilter.blur(
//                                           sigmaX: 10.0, sigmaY: 10.0),
//                                       child: Padding(
//                                         padding: const EdgeInsets.only(top: 20),
//                                         child: Container(
//                                           color: Colors.transparent
//                                               .withOpacity(0.1),
//                                           child: Stack(
//                                             clipBehavior: Clip.none,
//                                             children: [
//                                               Padding(
//                                                 padding: const EdgeInsets.only(
//                                                     left: 15),
//                                                 child: Stack(
//                                                     children: avatarWidgets),
//                                               ),
//                                               Positioned.fill(
//                                                 child: PageView.builder(
//                                                   controller: _pageController,
//                                                   onPageChanged: (int) {
//                                                     _horizontalController
//                                                         .animateToPage(
//                                                       int,
//                                                       duration: const Duration(
//                                                           milliseconds: 300),
//                                                       curve: Curves.easeInOut,
//                                                     );
//                                                   },
//                                                   itemBuilder: (_, __) =>
//                                                       GestureDetector(
//                                                         behavior: HitTestBehavior
//                                                             .translucent,
//                                                         child: Container(),
//                                                         // Placeholder, invisible but interactive
//                                                       ),
//                                                 ),
//                                               ),
//                                               Positioned.fill(
//                                                 top: 15,
//                                                 child: Padding(
//                                                   padding:
//                                                   const EdgeInsets.only(
//                                                       left: 15,
//                                                       right: 15,
//                                                       top: 15),
//                                                   child: Row(
//                                                     crossAxisAlignment:
//                                                     CrossAxisAlignment
//                                                         .center,
//                                                     mainAxisAlignment:
//                                                     MainAxisAlignment
//                                                         .spaceBetween,
//                                                     children: [
//                                                       _buildGlassButton(
//                                                         icon: SvgIcons
//                                                             .backArrowIcon,
//                                                         iconColor: Colors.white,
//                                                         onTap: () {
//                                                           context.pop();
//                                                         },
//                                                       ),
//                                                       ValueListenableBuilder<
//                                                           bool>(
//                                                         valueListenable: isMute,
//                                                         builder: (context,
//                                                             muteValue, _) {
//                                                           return _buildGlassButton(
//                                                             icon: muteValue
//                                                                 ? SvgIcons
//                                                                 .muteIcon
//                                                                 : SvgIcons
//                                                                 .speakerIcon,
//                                                             iconColor:
//                                                             Colors.white,
//                                                             onTap: () async {
//                                                               isMute.value =
//                                                               !muteValue;
//                                                               if (isMute
//                                                                   .value) {
//                                                                 _playerService
//                                                                     .muteAudio();
//                                                               } else {
//                                                                 _playerService
//                                                                     .unMuteAudio();
//                                                               }
//                                                               //
//                                                               // // Control volume based on mute toggle
//                                                               // await _playerService.setVolume(isMute.value ? 0.0 : 1.0);
//                                                             },
//                                                           );
//                                                         },
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                       ),
//                                     )),
//                               );
//                             });
//                       } else {
//                         return const SizedBox();
//                       }
//                     })),
//                 body: isTutorialComplete && isDownloading
//                     ? CustomScaffold(
//                   body: Container(
//                     height: MediaQuery.of(context).size.height,
//                     width: MediaQuery.of(context).size.width,
//                     decoration: const BoxDecoration(
//                         image: DecorationImage(
//                             image: AssetImage(AssetsPath.daityBg),
//                             fit: BoxFit.fill)),
//                     child: Center(
//                       child: Text(
//                         downloadPercentageWithMessage,
//                         style: themeData
//                             .extension<TextStyleThemeExtension>()!
//                             .bold26!
//                             .copyWith(
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                   ),
//                 )
//                     : Stack(
//                   children: [
//                     Padding(
//                       padding: EdgeInsets.symmetric(horizontal: 0.w),
//                       child: BlocProvider(
//                         create: (_) => _bloc,
//                         child: Stack(
//                           children: [
//                             Column(
//                               children: [
//                                 10.hGap,
//                                 Container(
//                                   color: Colors.transparent,
//                                   height:
//                                   MediaQuery.of(context).size.height -
//                                       100,
//                                   width:
//                                   MediaQuery.of(context).size.width,
//                                   child: Stack(
//                                     alignment: Alignment.bottomCenter,
//                                     children: [
//                                       BlocBuilder<TempleBloc,
//                                           TempleState>(
//                                         builder: (context, state) {
//                                           if (state is TempleGodState) {
//                                             final length =
//                                                 state.gods.length;
//                                             int currentWrappedPage =
//                                                 currentHorizontalPage %
//                                                     length;
//                                             return SizedBox.expand(
//                                               child: PageView.builder(
//                                                 controller:
//                                                 _horizontalController,
//                                                 itemCount: null,
//                                                 itemBuilder:
//                                                     (context, hIndex) {
//                                                   int wrappedIndex =
//                                                       hIndex % length;
//                                                   final isActive =
//                                                       wrappedIndex ==
//                                                           currentWrappedPage;
//                                                   final item = state
//                                                       .gods[wrappedIndex];
//
//                                                   return SizedBox.expand(
//                                                     child: Stack(
//                                                       children: [
//                                                         Offstage(
//                                                           offstage:
//                                                           !isActive,
//                                                           child: PageView
//                                                               .builder(
//                                                             scrollDirection:
//                                                             Axis.vertical,
//                                                             itemCount: item
//                                                                 .deityData
//                                                                 .length,
//                                                             itemBuilder:
//                                                                 (context,
//                                                                 vIndex) {
//                                                               final imagePath = vIndex == 0
//                                                                   ? item
//                                                                   .parentDietyUrl
//                                                                   : item.deityData[
//                                                               vIndex];
//
//                                                               return Container(
//                                                                 width: double
//                                                                     .infinity,
//                                                                 height: double
//                                                                     .infinity,
//                                                                 color: Colors
//                                                                     .black,
//                                                                 child: Image
//                                                                     .file(
//                                                                   File(
//                                                                       imagePath),
//                                                                   fit: BoxFit
//                                                                       .cover,
//                                                                 ),
//                                                               );
//                                                             },
//                                                           ),
//                                                         ),
//                                                         if (!isActive)
//                                                           Container(
//                                                             width: double
//                                                                 .infinity,
//                                                             height: double
//                                                                 .infinity,
//                                                             color: Colors
//                                                                 .transparent,
//                                                           ),
//                                                       ],
//                                                     ),
//                                                   );
//                                                 },
//                                               ),
//                                             );
//                                           }
//                                           return const SizedBox.shrink();
//                                         },
//                                       ),
//
//                                       ///down one
//
//                                       Padding(
//                                         padding: const EdgeInsets.only(
//                                             right: 20),
//                                         child: CustomLottieAnimation(
//                                           // height: 400.h,
//                                           // width: 290.w,
//                                           controller: _artiController,
//                                           assets: LottieAnimation
//                                               .aartiAnimation,
//                                           onLoaded: (composition) {
//                                             _artiController.duration =
//                                                 composition.duration;
//                                           },
//                                         ),
//                                       ),
//
//                                       BlocBuilder<TempleBloc,
//                                           TempleState>(
//                                         buildWhen: (pre, cur) {
//                                           return (cur is TempleGodState);
//                                         },
//                                         builder: (context, state) {
//                                           if (state is TempleGodState) {
//                                             return ValueListenableBuilder(
//                                                 valueListenable:
//                                                 sholokaBeej,
//                                                 builder:
//                                                     (context, val, _) {
//                                                   return Padding(
//                                                     padding:
//                                                     const EdgeInsets
//                                                         .only(
//                                                         bottom: 25,
//                                                         right: 5,
//                                                         left: 5),
//                                                     child: Row(
//                                                       mainAxisAlignment:
//                                                       MainAxisAlignment
//                                                           .spaceBetween,
//                                                       children: [
//                                                         GestureDetector(
//                                                           onTap: () {
//                                                             if (_playerService
//                                                                 .isPlaying) {
//                                                               _playerService
//                                                                   .stopAudio();
//                                                               isPlaying
//                                                                   .value =
//                                                               false;
//                                                               sholokaBeej
//                                                                   .value = '';
//                                                             } else {
//                                                               _playerService
//                                                                   .playAudio(
//                                                                 AudioArguments(
//                                                                   songsUrl: [
//                                                                     state
//                                                                         .gods[indexController.value]
//                                                                         .stotraUrl
//                                                                   ],
//                                                                   index:
//                                                                   0,
//                                                                 ),
//                                                               );
//                                                               isPlaying
//                                                                   .value =
//                                                               true;
//                                                               sholokaBeej
//                                                                   .value =
//                                                                   appLocalizations
//                                                                       .shloka;
//                                                             }
//                                                           },
//                                                           child:
//                                                           DecoratedBox(
//                                                             decoration:
//                                                             BoxDecoration(
//                                                               border: Border.all(
//                                                                   color: (val ==
//                                                                       appLocalizations.shloka)
//                                                                       ? const Color(0xffCD9738)
//                                                                       : Colors.transparent),
//                                                               gradient:
//                                                               const LinearGradient(
//                                                                 begin: Alignment
//                                                                     .topLeft,
//                                                                 end: Alignment
//                                                                     .bottomRight,
//                                                                 colors: [
//                                                                   Colors
//                                                                       .black54,
//                                                                   Colors
//                                                                       .black87,
//                                                                   Colors
//                                                                       .black,
//                                                                 ],
//                                                               ),
//                                                               borderRadius:
//                                                               BorderRadius.circular(
//                                                                   15),
//                                                             ),
//                                                             child:
//                                                             Container(
//                                                               margin:
//                                                               const EdgeInsets
//                                                                   .all(
//                                                                   1.0),
//                                                               decoration:
//                                                               BoxDecoration(
//                                                                 color: Colors
//                                                                     .black54,
//                                                                 borderRadius:
//                                                                 BorderRadius.circular(
//                                                                     15),
//                                                               ),
//                                                               child:
//                                                               ClipRRect(
//                                                                 borderRadius:
//                                                                 BorderRadius.circular(
//                                                                     15),
//                                                                 child:
//                                                                 Material(
//                                                                   color: Colors
//                                                                       .white12,
//                                                                   child:
//                                                                   BackdropFilter(
//                                                                     filter: ImageFilter.blur(
//                                                                         sigmaX: 10,
//                                                                         sigmaY: 10),
//                                                                     child:
//                                                                     SizedBox(
//                                                                       height:
//                                                                       60.h,
//                                                                       width:
//                                                                       90.w,
//                                                                       child:
//                                                                       Column(
//                                                                         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                                                                         children: [
//                                                                           CustomSvgIcons(
//                                                                             icon: SvgIcons.shlokaIcon,
//                                                                           ),
//                                                                           TextWidget(
//                                                                             textContent: appLocalizations.shloka,
//                                                                             tStyle: style.medium12!.copyWith(color: Colors.white),
//                                                                           )
//                                                                         ],
//                                                                       ),
//                                                                     ),
//                                                                   ),
//                                                                 ),
//                                                               ),
//                                                             ),
//                                                           ),
//                                                         ),
//                                                         GestureDetector(
//                                                           onTap: () {
//                                                             if (_playerService
//                                                                 .isPlaying) {
//                                                               _playerService
//                                                                   .stopAudio();
//                                                               isPlaying
//                                                                   .value =
//                                                               false;
//                                                               sholokaBeej
//                                                                   .value = '';
//                                                             } else {
//                                                               _playerService
//                                                                   .playAudio(
//                                                                 AudioArguments(
//                                                                   songsUrl: [
//                                                                     state
//                                                                         .gods[indexController.value]
//                                                                         .beejMantraUrl
//                                                                   ],
//                                                                   index:
//                                                                   0,
//                                                                 ),
//                                                               );
//                                                               isPlaying
//                                                                   .value =
//                                                               true;
//                                                               sholokaBeej
//                                                                   .value =
//                                                                   appLocalizations
//                                                                       .beejMantra;
//                                                             }
//                                                           },
//                                                           child:
//                                                           DecoratedBox(
//                                                             decoration:
//                                                             BoxDecoration(
//                                                               border: Border.all(
//                                                                   color: (val ==
//                                                                       appLocalizations.beejMantra)
//                                                                       ? const Color(0xffCD9738)
//                                                                       : Colors.transparent),
//                                                               gradient:
//                                                               const LinearGradient(
//                                                                 begin: Alignment
//                                                                     .topLeft,
//                                                                 end: Alignment
//                                                                     .bottomRight,
//                                                                 colors: [
//                                                                   Colors
//                                                                       .black54,
//                                                                   Colors
//                                                                       .black87,
//                                                                   Colors
//                                                                       .black,
//                                                                 ],
//                                                               ),
//                                                               borderRadius:
//                                                               BorderRadius.circular(
//                                                                   15),
//                                                             ),
//                                                             child:
//                                                             Container(
//                                                               margin:
//                                                               const EdgeInsets
//                                                                   .all(
//                                                                   1.0),
//                                                               decoration:
//                                                               BoxDecoration(
//                                                                 color: Colors
//                                                                     .black54,
//                                                                 borderRadius:
//                                                                 BorderRadius.circular(
//                                                                     15),
//                                                               ),
//                                                               child:
//                                                               ClipRRect(
//                                                                 borderRadius:
//                                                                 BorderRadius.circular(
//                                                                     15),
//                                                                 child:
//                                                                 Material(
//                                                                   color: Colors
//                                                                       .white12,
//                                                                   child:
//                                                                   BackdropFilter(
//                                                                     filter: ImageFilter.blur(
//                                                                         sigmaX: 10,
//                                                                         sigmaY: 10),
//                                                                     child:
//                                                                     SizedBox(
//                                                                       height:
//                                                                       60.h,
//                                                                       width:
//                                                                       90.w,
//                                                                       child:
//                                                                       Column(
//                                                                         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                                                                         children: [
//                                                                           CustomSvgIcons(
//                                                                             icon: SvgIcons.beejMantraIcon,
//                                                                           ),
//                                                                           TextWidget(
//                                                                             textContent: appLocalizations.beejMantra,
//                                                                             tStyle: style.medium12!.copyWith(color: Colors.white),
//                                                                           )
//                                                                         ],
//                                                                       ),
//                                                                     ),
//                                                                   ),
//                                                                 ),
//                                                               ),
//                                                             ),
//                                                           ),
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   );
//                                                 });
//                                           } else {
//                                             return const SizedBox
//                                                 .shrink();
//                                           }
//                                         },
//                                       )
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             Positioned(
//                               top: 110,
//                               child: SizedBox(
//                                 height: 250.h,
//                                 // width: 290.w,
//                                 child: CustomLottieAnimation(
//                                   assets: LottieAnimation.bellAnimation,
//                                   controller: _bellController,
//                                   onLoaded: (composition) {
//                                     _bellController.duration =
//                                         composition.duration;
//                                   },
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     !isTutorialComplete
//                         ? SwipeTutorialPage(
//                       onSwipeUpCompleted: () {
//                         ShowCaseWidget.of(context).startShowCase([
//                           _shankKey,
//                           _aartiKey,
//                           _flowerKey,
//                           _bellKey,
//                         ]);
//                         setState(() {
//                           isTutorialComplete = true;
//                         });
//                       },
//                     )
//                         : const SizedBox(),
//                     Visibility(
//                       visible: _showFlowerAnimation,
//                       child: Padding(
//                         padding: EdgeInsets.zero,
//                         child: Lottie.asset(
//                           "assets/lottie/Flower-2.json",
//                           fit: BoxFit.contain,
//                           controller: _flowerController,
//                           onLoaded: (composition) {
//                             _flowerController.duration =
//                                 composition.duration;
//                             _isLottieLoaded = true;
//                             if (_showFlowerAnimation) {
//                               _flowerController.reset();
//                               _flowerController.forward();
//                             }
//                           },
//                         ),
//                       ),
//                     )
//                   ],
//                 ),
//                 bottomSheet: BlocBuilder<CreateTempleBloc, CreateTempleState>(
//                   builder: (context, state) {
//                     return !isTutorialComplete
//                         ? const SizedBox()
//                         : Container(
//                       height: 100.h,
//                       decoration: BoxDecoration(
//                         gradient: const LinearGradient(
//                           begin: Alignment.topCenter,
//                           end: Alignment.bottomCenter,
//                           colors: [
//                             Colors.black54,
//                             Colors.black87,
//                             Colors.black,
//                           ],
//                         ),
//                         borderRadius: BorderRadius.circular(0),
//                       ),
//                       child: ClipRRect(
//                         child: BackdropFilter(
//                           filter: ImageFilter.blur(sigmaX: 10, sigmaY: 1),
//                           child: Row(
//                             mainAxisAlignment:
//                             MainAxisAlignment.spaceEvenly,
//                             children: [
//                               Showcase(
//                                 key: _shankKey,
//                                 title: 'Tap on this to play Shankh',
//                                 description: '',
//                                 disposeOnTap: true,
//                                 titleTextStyle:
//                                 const TextStyle(fontSize: 13),
//                                 onTargetClick: () {},
//                                 child: PngCardButton(
//                                   buttonIcon: AssetsPath.shankIcon,
//                                   onPressed: () {
//                                     _playerService
//                                         .playTune(TunePath.shankSound);
//                                   },
//                                 ),
//                               ),
//                               Showcase(
//                                 key: _aartiKey,
//                                 title: 'Tap on this to do Aarti',
//                                 description: '',
//                                 disposeOnTap: true,
//                                 titleTextStyle:
//                                 const TextStyle(fontSize: 13),
//                                 onTargetClick: () {
//                                   // Optional: play sound
//                                   //_playerService.playTune(TunePath.shankSound);
//                                 },
//                                 child: Stack(
//                                   children: [
//                                     PngCardButton(
//                                       buttonIcon: AssetsPath.diyaIcon,
//                                       onPressed: () {
//                                         _artiController.reset();
//                                         _artiController.forward();
//                                       },
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               Showcase(
//                                 key: _flowerKey,
//                                 title: 'Tap on this to offer flowers',
//                                 description: '',
//                                 disposeOnTap: true,
//                                 titleTextStyle:
//                                 const TextStyle(fontSize: 13),
//                                 onTargetClick: () {
//                                   // Optional: play sound
//                                   //_playerService.playTune(TunePath.shankSound);
//                                 },
//                                 child: PngCardButton(
//                                   buttonIcon: AssetsPath.yMari,
//                                   onPressed: () {
//                                     setState(() {
//                                       _showFlowerAnimation = true;
//                                     });
//                                     if (_isLottieLoaded) {
//                                       _flowerController.reset();
//                                       _flowerController.forward();
//                                     }
//                                     // _flowerController.reset();
//                                     // _flowerController.forward();
//                                   },
//                                 ),
//                               ),
//                               Showcase(
//                                 key: _bellKey,
//                                 titleTextStyle:
//                                 const TextStyle(fontSize: 13),
//                                 title: 'Tap on this to play the bell',
//                                 onBarrierClick: () async {
//                                   await prefs.write(
//                                       key: SecureStorageEnum
//                                           .isTempleOnboard.name,
//                                       value: "true");
//                                 },
//                                 onToolTipClick: () async {
//                                   await prefs.write(
//                                       key: SecureStorageEnum
//                                           .isTempleOnboard.name,
//                                       value: "true");
//                                 },
//                                 description: '',
//                                 disposeOnTap: true,
//                                 onTargetClick: () async {
//                                   await prefs.write(
//                                       key: SecureStorageEnum
//                                           .isTempleOnboard.name,
//                                       value: "true");
//                                 },
//                                 child: PngCardButton(
//                                   buttonIcon: AssetsPath.bellIcon,
//                                   onPressed: () {
//                                     _bellController.reset();
//                                     _bellController.forward();
//                                     _playerService
//                                         .playTune(TunePath.bellSound);
//                                   },
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                 ));
//           },
//         ),
//       ),
//     );
//   }
//
//   Widget _buildGlassButton({
//     required String icon,
//     required Color iconColor,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(2),
//         child: BackdropFilter(
//           filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
//           child: Container(
//             height: 40,
//             width: 40,
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.15),
//               borderRadius: BorderRadius.circular(10),
//               border: Border.all(
//                 color: Colors.white.withOpacity(0.3),
//               ),
//             ),
//             child: Center(
//               child: CustomSvgIcons(
//                 icon: icon,
//                 color: iconColor,
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   _showFlowerBottomSheet(BuildContext context) {
//     List flower = [
//       AssetsPath.wRose,
//       AssetsPath.rRose,
//       AssetsPath.hibiscus,
//       AssetsPath.lotus,
//       AssetsPath.rLily,
//       AssetsPath.spring,
//       AssetsPath.neriuem,
//       AssetsPath.lavender,
//       AssetsPath.rMari,
//       AssetsPath.yMari,
//       AssetsPath.wLily,
//       AssetsPath.jasmine,
//     ];
//     final theme = Theme.of(context);
//
//     showModalBottomSheet(
//       backgroundColor: Colors.white,
//       elevation: 0,
//       context: context,
//       isScrollControlled: false,
//       builder: (context) {
//         return CustomBottomSheetContent(
//           outerPadding: EdgeInsets.zero,
//           widget: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   TextWidget(
//                     textContent: 'Choose Flower',
//                     tStyle: theme
//                         .extension<TextStyleThemeExtension>()!
//                         .semiBold16!
//                         .copyWith(
//                       color: Colors.black,
//                     ),
//                   ),
//                   CustomSvgIcons(
//                     height: 15.h,
//                     icon: SvgIcons.closeIcon,
//                     onTap: () {
//                       context.pop();
//                     },
//                   ),
//                 ],
//               ),
//               24.hGap,
//               if (flower.isEmpty) ...[
//                 Align(
//                   alignment: Alignment.center,
//                   child: Image.asset(
//                       height: 200.h, width: 200.w, AssetsPath.noResultFound),
//                 ),
//                 Align(
//                   alignment: Alignment.center,
//                   child: TextWidget(
//                     textContent: 'No Result Found',
//                     tStyle: theme
//                         .extension<TextStyleThemeExtension>()!
//                         .semiBold16!
//                         .copyWith(
//                       color: Colors.black,
//                     ),
//                   ),
//                 )
//               ] else
//                 SizedBox(
//                   height: 350.h,
//                   child: ValueListenableBuilder(
//                     valueListenable: selectedFlower,
//                     builder: (context, val, _) {
//                       return GridView.builder(
//                         itemCount: flower.length,
//                         gridDelegate:
//                         const SliverGridDelegateWithFixedCrossAxisCount(
//                           crossAxisCount: 4,
//                           childAspectRatio: 1.0,
//                           crossAxisSpacing: 5,
//                           mainAxisSpacing: 5,
//                         ),
//                         itemBuilder: (BuildContext context, int index) {
//                           return GestureDetector(
//                             onTap: () {
//                               selectedFlower.value = index;
//                               context.pop();
//                               _bloc.add(
//                                   FlowerShowerEvent(assetName: flower[index]));
//                               _flowerController.reset();
//                               _flowerController.forward();
//                             },
//                             child: Container(
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(12),
//                                 color: val == index
//                                     ? const Color(0xffCD9738)
//                                     : null,
//                               ),
//                               child: DecoratedBox(
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(12),
//                                   gradient: val == index
//                                       ? theme
//                                       .extension<CustomCardTheme>()!
//                                       .outLineBorderGradient
//                                       : theme
//                                       .extension<CustomCardTheme>()!
//                                       .outLineDisableBorderGradient,
//                                 ),
//                                 child: Container(
//                                   height: 74.h,
//                                   width: 74.w,
//                                   margin: const EdgeInsets.all(2),
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(12),
//                                     color: Colors.white,
//                                   ),
//                                   child: Image.asset(
//                                     flower[index],
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           );
//                         },
//                       );
//                     },
//                   ),
//                 )
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   Widget _buildAvatar(
//       int index, bool isCenter, List<FrameDietyUrlMapList> images) {
//     return GestureDetector(
//       onTap: () {},
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         padding: EdgeInsets.all(isCenter ? 1.5 : 1),
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           border: isCenter
//               ? Border.all(color: Theme.of(context).primaryColor, width: 1)
//               : null,
//           boxShadow: isCenter
//               ? [
//             // BoxShadow(
//             //   color: Colors.amber.withOpacity(0.6),
//             //   blurRadius: 1,
//             //   spreadRadius: 1,
//             // )
//           ]
//               : [],
//         ),
//         child: CircleAvatar(
//           radius: isCenter ? 25 : 27,
//           backgroundImage: FileImage(File(images[index].parentDietyUrl)),
//         ),
//       ),
//     );
//   }
//
//   Future<(String, String)> downloadAndSaveFile(
//       String audioUrl,
//       String fileName,
//       int deityId,
//       String imageUrl,
//       List<String> imageList,
//       ) async {
//     LocalTemple? existingFile = HiveHelper.getFileByDeityId(deityId);
//
//     if (existingFile != null &&
//         ((fileName.contains("beejMantra") &&
//             existingFile.beejMantraPath.isNotEmpty) ||
//             (fileName.contains("stotra") &&
//                 existingFile.stotraPath.isNotEmpty))) {
//       print("$fileName already exists in Hive. Skipping download.");
//       return fileName.contains("beejMantra")
//           ? (existingFile.beejMantraPath, existingFile.imagePath)
//           : (existingFile.stotraPath, existingFile.imagePath);
//     }
//
//     Directory appDocDir = await getApplicationDocumentsDirectory();
//     String audioPath = "${appDocDir.path}/$fileName";
//     String mainImagePath = '${appDocDir.path}/$deityId.jpg';
//     List<String> downloadedImagePaths = [];
//
//     try {
//       // Download audio file
//       var response = await Dio().download(audioUrl, audioPath,
//           onReceiveProgress: (received, total) {
//             if (total <= 0) {
//               downloadPercentageWithMessage = '';
//               return;
//             }
//             final percentage = (received / total * 100).toStringAsFixed(0);
//             print('percentage: $percentage');
//             setState(() {
//               if (fileName.contains('beejMantra')) {
//                 downloadPercentageWithMessage =
//                 'Setting up Beej Mantra $percentage%';
//               } else if (fileName.contains('stotra')) {
//                 downloadPercentageWithMessage = 'Setting up Stotra $percentage%';
//               } else {
//                 downloadPercentageWithMessage = 'Creating your temple $percentage%';
//               }
//             });
//           });
//
//       // Download main image
//       var imageRes = await Dio().download(imageUrl, mainImagePath);
//
//       // Download additional images
//       for (int i = 0; i < imageList.length; i++) {
//         final imageUrl = imageList[i];
//         final localPath = '${appDocDir.path}/$deityId-extra-$i.jpg';
//         final extraRes = await Dio().download(imageUrl, localPath);
//         if (extraRes.statusCode == 200) {
//           downloadedImagePaths.add(localPath);
//         } else {
//           print('Failed to download extra image: $imageUrl');
//         }
//       }
//
//       if (response.statusCode == 200 && imageRes.statusCode == 200) {
//         print("$fileName downloaded successfully!");
//         print("downloadedImagePaths");
//         print(downloadedImagePaths.length);
//         print(downloadedImagePaths.first);
//         print(downloadedImagePaths);
//         LocalTemple newFile = LocalTemple(
//           id: deityId,
//           beejMantraPath: fileName.contains("beejMantra")
//               ? audioPath
//               : (existingFile?.beejMantraPath ?? ""),
//           stotraPath: fileName.contains("stotra")
//               ? audioPath
//               : (existingFile?.stotraPath ?? ""),
//           imagePath: mainImagePath,
//           extraImagePaths: downloadedImagePaths,
//         );
//         await HiveHelper.saveFile(newFile);
//         return (audioPath, mainImagePath);
//       } else {
//         throw Exception("Failed to download $fileName or image");
//       }
//     } catch (e) {
//       print("Error downloading $fileName: $e");
//       return ("", "");
//     }
//   }
// }
