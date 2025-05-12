import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/module/home_screen/domain/home_repository.dart';
import 'package:daiv/module/home_screen/presentation/bloc/home_bloc.dart';
import 'package:daiv/module/temple/domain/temple_repo_impl.dart';
import 'package:daiv/module/temple/presentation/bloc/temple_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/enums.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:daiv/utils/extensions/string_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';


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
      margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      // decoration: BoxDecoration(
      //   borderRadius: BorderRadius.circular(20),
      //   border: Border.all(
      //     color: const Color(0xffAE6F29),
      //   ),
      // ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          BlocProvider(
            create: (context) => HomeBloc(HomeRepository())..add(GetCreateDaivMandirBannerEvent()),
            child: BlocBuilder<HomeBloc, HomeState>(
              builder: (context, state) {
                print('curr state $state');
                if (state is CreateYourDaivMandirState) {
                  final resp=state.madir;
                  return Column(
                    children: [
                      TextWidget(
                        textContent: 'Create Your Daiv Mandir',
                        tStyle: style.bold22!,
                        // style:TextStyle(
                        //   fontSize: 20,
                        //   fontWeight:FontWeight.w700,
                        // ),
                      ),
                      const Column(
                        children: [
                          Text(
                            'Begin your day with devotion by building a space of',
                            style:TextStyle(
                              fontSize: 12,
                              fontWeight:FontWeight.w500,
                            ),
                          ),
                          Text(
                            'your favourite Gods and seek blessings',
                            style:TextStyle(
                              fontSize: 12,
                              // fontWeight:FontWeight.w700,
                            ),
                          ),

                        ],
                      ),
                      GestureDetector(
                        child: resp.dietyBannerUrl != null
                            ? Image.network(
                          resp.dietyBannerUrl!,
                          fit: BoxFit.contain,
                          width: 600.w,
                          height: 300.h,
                        )
                            : Image.asset(
                          AssetsPath.templeBanner,
                          fit: BoxFit.contain,
                          width: 600.w,
                          height: 300.h,
                        ),
                      ),


                    ],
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
