import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/module/home_screen/domain/home_repository.dart';
import 'package:daiv/module/home_screen/presentation/bloc/home_bloc.dart';
import 'package:daiv/module/temple/domain/temple_repo_impl.dart';
import 'package:daiv/module/temple/presentation/bloc/temple_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_lottie_animation.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/enums.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:daiv/utils/extensions/string_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

class CreateTempleWidget extends StatefulWidget {
  const CreateTempleWidget({super.key});

  @override
  State<CreateTempleWidget> createState() => _CreateTempleWidgetState();
}

class _CreateTempleWidgetState extends State<CreateTempleWidget> {
  late TempleBloc _bloc;

  @override
  void initState() {
    // _bloc = TempleBloc(TempleRepoImpl())..add(CheckIfMandirSelected());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8.w, vertical: 0.h),
      // decoration: BoxDecoration(
      //   borderRadius: BorderRadius.circular(20),
      //   border: Border.all(
      //     color: const Color(0xffAE6F29),
      //   ),
      // ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          !AuthService.isLoggedIn
              ? GestureDetector(
                  onTap: () => showLoginPromptDialog(context),
                  child: MandirHeaderSection(appLocalization: appLocalization))
              : BlocProvider(
                  create: (context) => HomeBloc(HomeRepository())
                    ..add(GetCreateDaivMandirBannerEvent()),
                  child: BlocBuilder<HomeBloc, HomeState>(
                    builder: (context, state) {
                      print('curr state $state');
                      if (state is CreateYourDaivMandirState) {
                        final resp = state.madir;
                        return Padding(
                          padding: const EdgeInsets.all(0.0),
                          child: Column(
                            children: [
                              GestureDetector(
                                  onTap: !AuthService.isLoggedIn
                                      ? () {
                                          showLoginPromptDialog(context);
                                        }
                                      : () {
                                          context
                                              .push(Routes.templeScreen,
                                                  extra: resp.lighted ?? false)
                                              .then(
                                                (value) => BlocProvider.of<
                                                        HomeBloc>(context)
                                                    .add(
                                                        GetCreateDaivMandirBannerEvent()),
                                              );
                                          // if (!state.isTempleSelected) {
                                          //   final SecureStorage storage = SecureStorage();
                                          // bool val = await storage
                                          //     .read(
                                          //         key:
                                          //             SecureStorageEnum.templeShowCase.name)
                                          //     .toBool();
                                          // if (!val) {
                                          //   storage.write(
                                          //       key: SecureStorageEnum.templeShowCase.name,
                                          //       value: 'true');
                                          // }
                                          // if (context.mounted) {
                                          //   context
                                          //       .push(Routes.showCaseCreateTempleScreen,
                                          //           extra: !val)
                                          //       .then((index) =>
                                          //           _bloc.add(CheckIfMandirSelected()));
                                          // }
                                          // } else {
                                          // context.push(Routes.templeScreen).then((v) {
                                          //   _bloc.add(CheckIfMandirSelected());
                                          // });
                                          // }
                                        },
                                  child: resp.dietyBannerUrl != null
                                      ? (resp.lighted!
                                          ? Container(
                                              height: 130.h,
                                              width: 350.w,
                                              child: Stack(
                                                children: [
                                                  // Background image
                                                  Center(
                                                    child: ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12),
                                                      child: Image.asset(
                                                        AssetsPath
                                                            .poojaCompletedBanner,
                                                        fit: BoxFit.cover,
                                                        width: MediaQuery.of(
                                                                context)
                                                            .size
                                                            .width,
                                                        height: 130.h,
                                                      ),
                                                    ),
                                                  ),

                                                  // Positioned Lottie animation on the left-middle
                                                  Positioned(
                                                    left: 10,
                                                    // Align to left edge
                                                    bottom: 3,
                                                    // Adjust to vertically center (~height/2 - animation height/2)
                                                    child: Lottie.asset(
                                                      LottieAnimation
                                                          .jasmineLeft,
                                                      // width: 60,
                                                      height: 60,
                                                      fit: BoxFit.cover,
                                                      repeat: true,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            )
                                          : ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              child: Image.network(
                                                resp.dietyBannerUrl!,
                                                fit: BoxFit.cover,
                                                width: MediaQuery.of(context)
                                                    .size
                                                    .width,
                                                height: 130.h,
                                              ),
                                            ))
                                      : MandirHeaderSection(
                                          appLocalization: appLocalization)

                                  // SizedBox(
                                  //         // width: 420.w,
                                  //         height: 260.h,
                                  //         child: Column(
                                  //           crossAxisAlignment:
                                  //               CrossAxisAlignment.center,
                                  //           children: [
                                  //             // Added TextWidget at the top
                                  //             TextWidget(
                                  //               textContent: appLocalization
                                  //                   .createYourDaivMandir,
                                  //               tStyle: const TextStyle(
                                  //                 fontSize: 20,
                                  //                 fontWeight: FontWeight.w700,
                                  //                 fontFamily: 'Cabinet Grotesk',
                                  //               ),
                                  //             ),
                                  //             Padding(
                                  //               padding:
                                  //                   const EdgeInsets.only(right: 8.0),
                                  //               child: Column(
                                  //                 crossAxisAlignment:
                                  //                     CrossAxisAlignment.center,
                                  //                 children: [
                                  //                   Text(
                                  //                     appLocalization
                                  //                         .createYourMandirTagline1,
                                  //                     style: const TextStyle(
                                  //                       fontSize: 12,
                                  //                       fontWeight: FontWeight.w500,
                                  //                       fontFamily: 'Manrope',
                                  //                     ),
                                  //                   ),
                                  //                   Text(
                                  //                     appLocalization
                                  //                         .createYourMandirTagline2,
                                  //                     style: const TextStyle(
                                  //                       fontSize: 12,
                                  //                       fontWeight: FontWeight.w500,
                                  //                       fontFamily: 'Manrope',
                                  //                     ),
                                  //                   ),
                                  //                 ],
                                  //               ),
                                  //             ),
                                  //
                                  //             // Spacer or SizedBox to push Stack content if needed
                                  //             const SizedBox(height: 10),
                                  //
                                  //             // Now include the Stack as it is
                                  //             Expanded(
                                  //               child: Stack(
                                  //                 children: [
                                  //                   // Background Mandir Image
                                  //                   ClipRRect(
                                  //                     borderRadius:
                                  //                         BorderRadius.circular(12),
                                  //                     child: Image.asset(
                                  //                       AssetsPath.mandirBackground,
                                  //                       width: 400.w,
                                  //                       height: 260.h,
                                  //                       fit: BoxFit.cover,
                                  //                     ),
                                  //                   ),
                                  //
                                  //                   // Positioned Row of Deity Containers
                                  //                   Positioned(
                                  //                     bottom: -70.h,
                                  //                     left: 0,
                                  //                     right: 0,
                                  //                     child: Stack(
                                  //                       children: [
                                  //                         // Lakshmi Mata
                                  //                         Positioned(
                                  //                           left: 75,
                                  //                           top: 60,
                                  //                           child: Align(
                                  //                             alignment:
                                  //                                 Alignment.centerLeft,
                                  //                             child: Container(
                                  //                               width: 100.w,
                                  //                               height: 130.h,
                                  //                               child: Stack(
                                  //                                 alignment: Alignment
                                  //                                     .topCenter,
                                  //                                 clipBehavior:
                                  //                                     Clip.none,
                                  //                                 children: [
                                  //                                   Positioned(
                                  //                                     top: 5.h,
                                  //                                     child:
                                  //                                         Lottie.asset(
                                  //                                       LottieAnimation
                                  //                                           .dietyGlowAnimation,
                                  //                                       width: 60.w,
                                  //                                       height: 60.h,
                                  //                                       fit: BoxFit
                                  //                                           .cover,
                                  //                                       repeat: true,
                                  //                                     ),
                                  //                                   ),
                                  //                                   Positioned(
                                  //                                     child:
                                  //                                         Image.asset(
                                  //                                       AssetsPath
                                  //                                           .lakshmiMata,
                                  //                                       width: 100,
                                  //                                       height: 130,
                                  //                                       fit: BoxFit
                                  //                                           .contain,
                                  //                                     ),
                                  //                                   ),
                                  //                                 ],
                                  //                               ),
                                  //                             ),
                                  //                           ),
                                  //                         ),
                                  //
                                  //                         // Shree Rama
                                  //                         Positioned(
                                  //                           right: 73,
                                  //                           top: 60,
                                  //                           child: Align(
                                  //                             alignment:
                                  //                                 Alignment.centerLeft,
                                  //                             child: Container(
                                  //                               width: 120.w,
                                  //                               height: 110.h,
                                  //                               child: Stack(
                                  //                                 alignment: Alignment
                                  //                                     .topCenter,
                                  //                                 clipBehavior:
                                  //                                     Clip.none,
                                  //                                 children: [
                                  //                                   Positioned(
                                  //                                     top: -8.h,
                                  //                                     child:
                                  //                                         Lottie.asset(
                                  //                                       LottieAnimation
                                  //                                           .dietyGlowAnimation,
                                  //                                       width: 60.w,
                                  //                                       height: 60.h,
                                  //                                       fit: BoxFit
                                  //                                           .cover,
                                  //                                       repeat: true,
                                  //                                     ),
                                  //                                   ),
                                  //                                   Positioned(
                                  //                                     child:
                                  //                                         Image.asset(
                                  //                                       AssetsPath
                                  //                                           .shreeRama,
                                  //                                       fit: BoxFit
                                  //                                           .contain,
                                  //                                       width: 120,
                                  //                                       height: 110,
                                  //                                     ),
                                  //                                   ),
                                  //                                 ],
                                  //                               ),
                                  //                             ),
                                  //                           ),
                                  //                         ),
                                  //
                                  //                         // Hanuman Ji
                                  //                         Center(
                                  //                           heightFactor: 1.45,
                                  //                           child: Container(
                                  //                             width: 138.w,
                                  //                             height: 160.h,
                                  //                             child: Stack(
                                  //                               alignment:
                                  //                                   Alignment.topCenter,
                                  //                               clipBehavior: Clip.none,
                                  //                               children: [
                                  //                                 Positioned(
                                  //                                   top: -15.h,
                                  //                                   child: Lottie.asset(
                                  //                                     LottieAnimation
                                  //                                         .dietyGlowAnimation,
                                  //                                     width: 60.w,
                                  //                                     height: 60.h,
                                  //                                     fit: BoxFit.cover,
                                  //                                     repeat: true,
                                  //                                   ),
                                  //                                 ),
                                  //                                 Image.asset(
                                  //                                   AssetsPath
                                  //                                       .hanumanJi,
                                  //                                   fit: BoxFit.contain,
                                  //                                   width: 138,
                                  //                                   height: 138,
                                  //                                 ),
                                  //                               ],
                                  //                             ),
                                  //                           ),
                                  //                         ),
                                  //                       ],
                                  //                     ),
                                  //                   ),
                                  //                 ],
                                  //               ),
                                  //             ),
                                  //           ],
                                  //         ),
                                  //       ),
                                  ),
                            ],
                          ),
                        );
                        // return Padding(
                        //   padding: const EdgeInsets.symmetric(
                        //       horizontal: 18.0, vertical: 8),
                        //   child: Column(
                        //     children: [
                        //       10.hGap,
                        //       Text(
                        //         '"${appLocalization.dontLetDistanceStopDevotion}"',
                        //         style: theme
                        //             .extension<TextStyleThemeExtension>()
                        //             ?.bold16!
                        //             .copyWith(color: const Color(0xff904D1E)),
                        //       ),
                        //       20.hGap,
                        //       CommonElevatedButton(
                        //         onPressed: () async {
                        //           if (!state.isTempleSelected) {
                        //             final SecureStorage storage = SecureStorage();
                        //             bool val = await storage
                        //                 .read(
                        //                     key:
                        //                         SecureStorageEnum.templeShowCase.name)
                        //                 .toBool();
                        //             if (!val) {
                        //               storage.write(
                        //                   key: SecureStorageEnum.templeShowCase.name,
                        //                   value: 'true');
                        //             }
                        //             if (context.mounted) {
                        //               context
                        //                   .push(Routes.showCaseCreateTempleScreen,
                        //                       extra: !val)
                        //                   .then((index) =>
                        //                       _bloc.add(CheckIfMandirSelected()));
                        //             }
                        //           } else {
                        //             context.push(Routes.templeScreen).then((v) {
                        //               _bloc.add(CheckIfMandirSelected());
                        //             });
                        //           }
                        //         },
                        //         shadow: true,
                        //         label: state.isTempleSelected
                        //             ? appLocalization.viewYourDaivMandir
                        //             : appLocalization.createDaivMandir,
                        //         width: 200.w,
                        //         height: 45.h,
                        //         labelTStyle: const TextStyle(
                        //             color: Colors.white, fontSize: 12),
                        //       ),
                        //     ],
                        //   ),
                        // );
                      } else {
                        return const SizedBox.shrink();
                      }
                    },
                  ),
                ),
          // BlocProvider(
          //   create: (context) => _bloc,
          //   child: BlocBuilder<TempleBloc, TempleState>(
          //     builder: (context, state) {
          //       print('curr state $state');
          //       if (state is TempleSelectedState) {
          //         return Column(
          //           children: [
          //              TextWidget(
          //              textContent: 'Create Your Daiv Mandir',
          //               tStyle: style.bold22!,
          //               // style:TextStyle(
          //               //   fontSize: 20,
          //               //   fontWeight:FontWeight.w700,
          //               // ),
          //             ),
          //             const Column(
          //               children: [
          //                 Text(
          //                   'Begin your day with devotion by building a space of',
          //                   style:TextStyle(
          //                     fontSize: 12,
          //                     fontWeight:FontWeight.w500,
          //                   ),
          //                 ),
          //                 Text(
          //                   'your favourite Gods and seek blessings',
          //                   style:TextStyle(
          //                     fontSize: 12,
          //                     // fontWeight:FontWeight.w700,
          //                   ),
          //                 ),
          //
          //               ],
          //             ),
          //             GestureDetector(
          //               child: Image.asset(
          //                 AssetsPath.templeBanner,
          //                 fit: BoxFit.contain,
          //                 width: 600.w,
          //                 height: 300.h,
          //               ),
          //             ),
          //
          //           ],
          //         );
          //         // return Padding(
          //         //   padding: const EdgeInsets.symmetric(
          //         //       horizontal: 18.0, vertical: 8),
          //         //   child: Column(
          //         //     children: [
          //         //       10.hGap,
          //         //       Text(
          //         //         '"${appLocalization.dontLetDistanceStopDevotion}"',
          //         //         style: theme
          //         //             .extension<TextStyleThemeExtension>()
          //         //             ?.bold16!
          //         //             .copyWith(color: const Color(0xff904D1E)),
          //         //       ),
          //         //       20.hGap,
          //         //       CommonElevatedButton(
          //         //         onPressed: () async {
          //         //           if (!state.isTempleSelected) {
          //         //             final SecureStorage storage = SecureStorage();
          //         //             bool val = await storage
          //         //                 .read(
          //         //                     key:
          //         //                         SecureStorageEnum.templeShowCase.name)
          //         //                 .toBool();
          //         //             if (!val) {
          //         //               storage.write(
          //         //                   key: SecureStorageEnum.templeShowCase.name,
          //         //                   value: 'true');
          //         //             }
          //         //             if (context.mounted) {
          //         //               context
          //         //                   .push(Routes.showCaseCreateTempleScreen,
          //         //                       extra: !val)
          //         //                   .then((index) =>
          //         //                       _bloc.add(CheckIfMandirSelected()));
          //         //             }
          //         //           } else {
          //         //             context.push(Routes.templeScreen).then((v) {
          //         //               _bloc.add(CheckIfMandirSelected());
          //         //             });
          //         //           }
          //         //         },
          //         //         shadow: true,
          //         //         label: state.isTempleSelected
          //         //             ? appLocalization.viewYourDaivMandir
          //         //             : appLocalization.createDaivMandir,
          //         //         width: 200.w,
          //         //         height: 45.h,
          //         //         labelTStyle: const TextStyle(
          //         //             color: Colors.white, fontSize: 12),
          //         //       ),
          //         //     ],
          //         //   ),
          //         // );
          //       } else {
          //         return const SizedBox.shrink();
          //       }
          //     },
          //   ),
          // ),
        ],
      ),
    );
  }
}

class UnicornOutlineButton extends StatelessWidget {
  final _GradientPainter _painter;
  final Widget _child;
  final VoidCallback? _callback;
  final double _radius;

  UnicornOutlineButton({
    super.key,
    required double strokeWidth,
    required double radius,
    required Gradient gradient,
    required Widget child,
    required VoidCallback? onPressed,
  })  : _painter = _GradientPainter(
            strokeWidth: strokeWidth, radius: radius, gradient: gradient),
        _child = child,
        _callback = onPressed,
        _radius = radius;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _painter,
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: _callback,
        child: InkWell(
          borderRadius: BorderRadius.circular(_radius),
          onTap: _callback,
          child: Container(
            decoration: const BoxDecoration(
              // color: Colors.white,
              boxShadow: [
                //  BoxShadow(
                //   color: Colors.black.withOpacity(0.3),
                //   spreadRadius: 4,
                //   blurRadius: 10,
                //   offset: Offset(0, 3),
                // ),
              ],
            ),
            constraints: const BoxConstraints(minWidth: 128, minHeight: 48),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                _child,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GradientPainter extends CustomPainter {
  final Paint _paint = Paint();
  final double radius;
  final double strokeWidth;
  final Gradient gradient;

  _GradientPainter(
      {required double strokeWidth,
      required double radius,
      required Gradient gradient})
      : strokeWidth = strokeWidth,
        radius = radius,
        gradient = gradient;

  @override
  void paint(Canvas canvas, Size size) {
    // create outer rectangle equals size
    Rect outerRect = Offset.zero & size;
    var outerRRect =
        RRect.fromRectAndRadius(outerRect, Radius.circular(radius));

    // create inner rectangle smaller by strokeWidth
    Rect innerRect = Rect.fromLTWH(strokeWidth, strokeWidth,
        size.width - strokeWidth * 2, size.height - strokeWidth * 2);
    var innerRRect = RRect.fromRectAndRadius(
        innerRect, Radius.circular(radius - strokeWidth));

    // apply gradient shader
    _paint.shader = gradient.createShader(outerRect);

    // create difference between outer and inner paths and draw it
    Path path1 = Path()..addRRect(outerRRect);
    Path path2 = Path()..addRRect(innerRRect);
    var path = Path.combine(PathOperation.difference, path1, path2);
    canvas.drawPath(path, _paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => oldDelegate != this;
}

class MandirHeaderSection extends StatelessWidget {
  final AppLocalizations appLocalization;

  const MandirHeaderSection({super.key, required this.appLocalization});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8, left: 8),
      child: Container(
        // color: Colors.red,
        height: 370.h,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Title
            TextWidget(
              textContent: appLocalization.createYourDaivMandir,
              tStyle: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                fontFamily: 'Cabinet Grotesk',
              ),
            ),

            // Subtext
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    appLocalization.createYourMandirTagline1,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Manrope',
                    ),
                  ),
                  Text(
                    appLocalization.createYourMandirTagline2,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Manrope',
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // Stack with Mandir image and Deity Row
            SizedBox(
              height: 250.h,
              child: Stack(
                children: [
                  // Mandir Background
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        AssetsPath.mandirBackground,
                        width: 400.w,
                        // height:400.h,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),

                  // Deities Positioned Row
                  Positioned(
                    bottom: -55.h,
                    left: 0,
                    right: 0,
                    child: Stack(
                      children: [
                        // Lakshmi Mata
                        Positioned(
                          left: 65.w,
                          top: 60,
                          child: deityAvatar(
                            image: AssetsPath.lakshmiMata,
                            width: 100.w,
                            height: 130,
                            glowTop: 5.h,
                          ),
                        ),

                        // Shree Rama
                        Positioned(
                          right: 53.w,
                          top: 60,
                          child: deityAvatar(
                            image: AssetsPath.shreeRama,
                            width: 120.w,
                            height: 110,
                            glowTop: -8.h,
                          ),
                        ),

                        // Hanuman Ji (Center)
                        Center(
                          heightFactor: 1.45,
                          child: deityAvatar(
                            image: AssetsPath.hanumanJi,
                            width: 138,
                            height: 138,
                            containerHeight: 160.h,
                            glowTop: -15.h,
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
    );
  }

  Widget deityAvatar({
    required String image,
    required double width,
    required double height,
    double? containerHeight,
    required double glowTop,
  }) {
    return Container(
      width: width.w,
      height: containerHeight ?? height.h,
      child: Stack(
        alignment: Alignment.topCenter,
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: glowTop,
            child: Lottie.asset(
              LottieAnimation.dietyGlowAnimation,
              width: 60.w,
              height: 60.h,
              fit: BoxFit.cover,
              repeat: true,
            ),
          ),
          Image.asset(
            image,
            fit: BoxFit.contain,
            width: width,
            height: height,
          ),
        ],
      ),
    );
  }
}
