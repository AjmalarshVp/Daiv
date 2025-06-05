import 'dart:math';

import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/astro/data/models/astro_details_model.dart';
import 'package:daiv/module/astro/presentation/bloc/astro_bloc.dart';
import 'package:daiv/module/astro/presentation/bloc/astro_state.dart';
import 'package:daiv/module/astro/presentation/widgets/prediction_text_widget.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:daiv/utils/extensions/string_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:gif/gif.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/common_widgets/custom_border_widget.dart';

class AstroDetailsCard extends StatefulWidget {
  const AstroDetailsCard(
      {super.key,
      required this.zodiac,
      required this.icon,
      this.firstAstroDetail});

  final AstroDetailsModel? firstAstroDetail;

  final String zodiac;
  final String icon;

  @override
  State<AstroDetailsCard> createState() => _AstroDetailsCardState();
}

class _AstroDetailsCardState extends State<AstroDetailsCard> {
  AstroDetailsModel? currAstroDetail;

  int selectedAstro = 0;

  Map<String, String> getZodiacLocalization(AppLocalizations appLocalization) {
    return {
      'aries': appLocalization.aries,
      'taurus': appLocalization.taurus,
      'gemini': appLocalization.gemini,
      'cancer': appLocalization.cancer,
      'leo': appLocalization.leo,
      'virgo': appLocalization.virgo,
      'libra': appLocalization.libra,
      'scorpio': appLocalization.scorpio,
      'sagittarius': appLocalization.sagittarius,
      'capricorn': appLocalization.capricorn,
      'aquarius': appLocalization.aquarius,
      'pisces': appLocalization.pisces,
    };
  }

  String getLocalizedZodiac(String zodiac, AppLocalizations appLocalization) {
    final zodiacMap = getZodiacLocalization(appLocalization);
    return zodiacMap[zodiac.toLowerCase()] ?? zodiac;
  }

  @override
  void initState() {
    currAstroDetail = widget.firstAstroDetail;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    final appLocalization = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      child: Column(
        children: [
          10.hGap,
          Card(
            child: Container(
              width: double.maxFinite,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                image: DecorationImage(
                    image: AssetImage(
                      AssetsPath.punchanBg,
                    ),
                    fit: BoxFit.fill),
                color: Colors.white,
                boxShadow: [
                  // BoxShadow(
                  //   color: const Color(0xFF000000).withOpacity(0.14),
                  //   blurRadius: 3,
                  //   spreadRadius: 1,
                  //   offset: const Offset(0, 5),
                  // ),
                ],
              ),
              padding: const EdgeInsets.all(5),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: theme.primaryColor.withOpacity(0.1),
                                spreadRadius: 1,
                                blurRadius: 9,
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Image.asset(
                              AssetsPath.deepImage,
                              fit: BoxFit.contain,
                            ),
                          )),
                      // Text(
                      //   widget.zodiac,
                      //   style: style.bold16,
                      // ),
                      // Text(
                      //   widget.zodiac.length > 0
                      //       ? widget.zodiac[0].toUpperCase() +
                      //           widget.zodiac.substring(1).toLowerCase()
                      //       : '',
                      //   style: style.bold16,
                      // ),

                      Text(
                        getLocalizedZodiac(widget.zodiac, appLocalization),
                        style: style.bold16,
                      ),

                      const Spacer(),
                      GestureDetector(
                        onTap: () => context.pop(),
                        child: Text(
                          appLocalization.wantToChangeRashi,
                          style: style.medium14?.copyWith(
                            color: theme.primaryColor,
                            decoration: TextDecoration.underline,
                            decorationColor: theme.primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // CustomSvgIcons(
                      //   icon: widget.icon,
                      //   // icon: SvgIcons.leoIcon,
                      //   height: 40,
                      // ),

                      Image.asset(
                        widget.icon ?? 'assets/png/default_icon.png',
                        // Provide a default image path
                        height: 75.w,
                        width: 75.w,
                        fit: BoxFit.contain,
                      ),
                      20.wGap,
                      Expanded(
                        child: PredictionText(
                          textExtractor: (prediction) =>
                              prediction.totalScoreText,
                          style: style.medium12,
                        ),
                      ),
                    ],
                  ),
                  15.hGap,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        width: 110.w,
                        height: 85.h,
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(13),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              const Color(0xFFFFAD25).withOpacity(0.4),
                              Colors.white.withOpacity(0.1),
                            ],
                          ),
                          // border: Border.all(
                          //   color: theme.disabledColor.withOpacity(0.3),
                          // ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              appLocalization.luckyColor,
                              maxLines: 1,
                              style: style.regular12,
                            ),
                            4.hGap,
                            PredictionText(
                              isLuckyWidget: true,
                              textExtractor: (prediction) =>
                                  prediction.luckyColor,
                              // For displaying the text
                              colorExtractor: (prediction) =>
                                  prediction.luckyColorCode.toColor(),
                              // Extract color from color code
                              style: style.bold10!.copyWith(fontSize: 11),
                            ),
                          ],
                        ),
                      ),
                      5.wGap,
                      Container(
                        width: 110.w,
                        height: 85.h,
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(13),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              const Color(0xFFFFAD25).withOpacity(0.4),
                              Colors.white.withOpacity(0.1),
                            ],
                          ),
                          // border: Border.all(
                          //   color: theme.disabledColor.withOpacity(0.3),
                          // ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            10.hGap,
                            Text(
                              appLocalization.luckyNumber,
                              maxLines: 1,
                              style: style.regular12,
                            ),
                            PredictionText(
                              textExtractor: (prediction) =>
                                  prediction.luckyNumbers.join(','),
                              style: style.bold14,
                            ),
                          ],
                        ),
                      ),
                      5.wGap,
                      Container(
                        width: 105.w,
                        height: 85.h,
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(13),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              const Color(0xFFFFAD25).withOpacity(0.4),
                              Colors.white.withOpacity(0.1),
                            ],
                          ),
                          // border: Border.all(
                          //   color: theme.disabledColor.withOpacity(0.3),
                          // ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              appLocalization.luckyGem,
                              maxLines: 1,
                              style: style.regular12,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  AssetsPath.ruby,
                                  fit: BoxFit.fill,
                                ),
                                2.wGap,
                                PredictionText(
                                  textExtractor: (prediction) =>
                                      prediction.luckyGem,
                                  colorExtractor: (prediction) =>
                                      prediction.luckyGemColorCode.toColor(),
                                  style: style.bold10,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  15.hGap,
                ],
              ),
            ),
          ),
          10.hGap,
          Card(
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(
                      AssetsPath.punchanBg,
                    ),
                    fit: BoxFit.fill),
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  // BoxShadow(
                  //   color: const Color(0xFF000000).withOpacity(0.14),
                  //   blurRadius: 3,
                  //   spreadRadius: 1,
                  //   offset: const Offset(0, 5),
                  // ),
                ],
              ),
              child: Column(
                children: [
                  BlocBuilder<AstroBloc, AstroState>(
                    builder: (context, state) {
                      if (state is AstroPredictionLoadedState) {
                        final prediction =
                            state.prediction; // Extract the prediction data

                        // Dynamically create astroDetails based on prediction
                        final astroDetails = [
                          AstroDetailsModel(
                              name: appLocalization.health,
                              value: prediction.health.score.toDouble(),
                              image: GifPath.health),
                          AstroDetailsModel(
                              name: appLocalization.money,
                              value: prediction.money.score.toDouble(),
                              image: GifPath.moneyIcon),
                          AstroDetailsModel(
                              name: appLocalization.love,
                              value: prediction.love.score.toDouble(),
                              image: GifPath.loveIcon),
                          AstroDetailsModel(
                              name: appLocalization.career,
                              value: prediction.career.score.toDouble(),
                              image: GifPath.careerIcon),
                        ];

                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: List.generate(
                            astroDetails.length,
                            (idx) => GestureDetector(
                              onTap: () {
                                // Update selected details
                                setState(() {
                                  currAstroDetail = astroDetails[idx];
                                  selectedAstro = idx;
                                });
                              },
                              child: Padding(
                                padding: EdgeInsets.only(left: 4.w, top: 10),
                                child: Column(
                                  children: [
                                    Card(
                                      child: Container(
                                        padding: EdgeInsets.all(
                                            0.w), // Space for the border
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          boxShadow: [
                                            // BoxShadow(
                                            //   color: Colors.black.withOpacity(0.1),
                                            //   blurRadius: 10,
                                            //   spreadRadius: 2,
                                            //   offset: const Offset(0, 4),
                                            // ),
                                          ],
                                          // Apply gradient border only when selected
                                          gradient: idx == selectedAstro
                                              ? const LinearGradient(
                                                  colors: [
                                                    Color(0xFFCD9738),
                                                    Color(0xFFFFEAAE),
                                                    Color(0xFFCD9738),
                                                    Color(0xFFFFEAAE),
                                                    Color(0xFFFFEAAE),
                                                    Color(0xFFCD9738),
                                                  ],
                                                  begin: Alignment.topLeft,
                                                  end: Alignment.bottomRight,
                                                )
                                              : null, // No gradient if not selected
                                        ),
                                        child:
                                            // Container(
                                            //   decoration: BoxDecoration(
                                            //     borderRadius: BorderRadius.circular(20),
                                            //     color: Colors
                                            //         .white, // Inner content background color
                                            //   ),
                                            //   padding: const EdgeInsets.all(10),
                                            //   child: Stack(
                                            //     alignment: Alignment.center,
                                            //     children: [
                                            //       // Increased size of the CircularProgressIndicator
                                            //       Padding(
                                            //         padding: const EdgeInsets.all(8),
                                            //         child: SizedBox(
                                            //           width: 50,
                                            //           // Increase width for larger circle
                                            //           height: 50,
                                            //           // Increase height for larger circle
                                            //           child: AnimatedGradientProgress(
                                            //             targetValue:
                                            //                 astroDetails[idx].value /
                                            //                     100.0,
                                            //             strokeWidth: 5,
                                            //             gradientColors: astroDetails[
                                            //                             idx]
                                            //                         .value <
                                            //                     25
                                            //                 ? [
                                            //                     const Color(0xFFEB3434),
                                            //                     Color(0xFFFF6B6B)
                                            //                   ]
                                            //                 : (astroDetails[idx].value <
                                            //                         60
                                            //                     ? [
                                            //                         Color(0xFFF2CF66),
                                            //                         Color(0xFFF2CF66)
                                            //                             .withOpacity(
                                            //                                 0.6),
                                            //                         Color(0xFFF2CF66),
                                            //                       ]
                                            //                     : [
                                            //                         Color(0xFF06CC34),
                                            //                         Color(0xFF06CC34)
                                            //                             .withOpacity(
                                            //                                 0.6),
                                            //
                                            //                         // Color(0xFF9CFFAC)
                                            //                       ]),
                                            //           ),
                                            //
                                            //           // GradientCircularProgressIndicator(
                                            //           //   value: astroDetails[idx].value / 100.0,
                                            //           //   strokeWidth: 6,
                                            //           //   gradientColors: astroDetails[idx].value < 25
                                            //           //       ? [Colors.red, Colors.redAccent]
                                            //           //       : (astroDetails[idx].value < 60
                                            //           //       ? [Colors.orange, Colors.yellow]
                                            //           //       : [Colors.green, Colors.lightGreenAccent]),
                                            //           // ),
                                            //
                                            //           // CircularProgressIndicator(
                                            //           //   value: astroDetails[idx].value /
                                            //           //       100.0,
                                            //           //   strokeWidth: 6,
                                            //           //   // Increase stroke width for thicker border
                                            //           //   color: astroDetails[idx].value <
                                            //           //           25
                                            //           //       ? Color(0xFFEB3434)
                                            //           //       : (astroDetails[idx]
                                            //           //                       .value >=
                                            //           //                   25 &&
                                            //           //               astroDetails[idx]
                                            //           //                       .value <
                                            //           //                   60
                                            //           //           ? Color(0xFFF2CF66)
                                            //           //           : Color(0xFF06CC34)),
                                            //           //   strokeCap: StrokeCap.round,
                                            //           // ),
                                            //         ),
                                            //       ),
                                            //       Positioned(
                                            //         top: 15,
                                            //         // Adjust this to ensure the text stays properly positioned
                                            //         child: Padding(
                                            //           padding:
                                            //               const EdgeInsets.all(10.0),
                                            //           child: Text(
                                            //             "${astroDetails[idx].value.toInt()}%",
                                            //             style: style.boldGrey14,
                                            //           ),
                                            //         ),
                                            //       ),
                                            //     ],
                                            //   ),
                                            // ),

                                            Padding(
                                          padding: EdgeInsets.all(2.w),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                              color: Colors
                                                  .white, // Inner content background color
                                            ),
                                            padding: EdgeInsets.all(8.w),
                                            child: Stack(
                                              alignment: Alignment.center,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8),
                                                  child:
                                                      CircularProgressIndicator(
                                                    value: astroDetails[idx]
                                                            .value /
                                                        100.0,
                                                    strokeWidth: 5,
                                                    color: astroDetails[idx]
                                                                .value <
                                                            25
                                                        ? Color(0xFFEB3434)
                                                        : (astroDetails[idx]
                                                                        .value >=
                                                                    25 &&
                                                                astroDetails[
                                                                            idx]
                                                                        .value <
                                                                    60
                                                            ? Color(0xFFF2CF66)
                                                            : Color(
                                                                0xFF06CC34)),
                                                    strokeCap: StrokeCap.round,
                                                  ),
                                                ),
                                                Padding(
                                                  padding: const EdgeInsets.all(
                                                      10.0),
                                                  child: Text(
                                                    "${astroDetails[idx].value.toInt()}%",
                                                    style: style.boldGrey14,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    5.hGap,
                                    Text(astroDetails[idx].name),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      } else if (state is AstroLoadingState) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state is AstroErrorState) {
                        return Center(
                            child: Text(
                                '${appLocalization.error}: ${state.message}',
                                style: style.medium14));
                      } else {
                        return Center(
                            child: Text(appLocalization.selectRashi,
                                style: style.medium14));
                      }
                    },
                  ),
                  25.hGap,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: theme.disabledColor,
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 15,
                        ),
                        child: Column(
                          children: [
                            Text('${currAstroDetail?.name}'),
                            10.hGap,
                            Gif(
                              autostart: Autostart.loop,
                              height: 50,
                              width: 50,
                              image: AssetImage(
                                currAstroDetail?.image ?? '',
                              ),
                            ),
                            // Image.asset(currAstroDetail?.image ?? ''),
                          ],
                        ),
                      ),
                      10.wGap,
                      SizedBox(
                        width: 237.w,
                        child: PredictionText(
                          textExtractor: (prediction) {
                            final appLocalization =
                                AppLocalizations.of(context)!;

                            final categoryMap = {
                              appLocalization.health.toLowerCase(): 'health',
                              appLocalization.money.toLowerCase(): 'money',
                              appLocalization.love.toLowerCase(): 'love',
                              appLocalization.career.toLowerCase(): 'career',
                            };
                            final key = categoryMap[
                                    currAstroDetail?.name.toLowerCase()] ??
                                '';

                            // switch (currAstroDetail?.name.toLowerCase()) {

                            switch (key) {
                              case 'health':
                                return prediction.health.splitResponse;
                              case 'money':
                                return prediction.money.splitResponse;
                              case 'love':
                                return prediction.love.splitResponse;
                              case 'career':
                                return prediction.career.splitResponse;
                              default:
                                // Fetch the localized fallback message for 'no prediction available'
                                return '${AppLocalizations.of(context)?.noPrediction ?? 'No prediction available for'} ${currAstroDetail?.name}.';
                            }
                          },
                          style: style.medium12,
                        ),
                      ),
                    ],
                  ),
                  20.hGap,

                  /// keep this for next build
                  // GradientBorderContainer(
                  //   padding: EdgeInsets.zero,
                  //   width: MediaQuery.of(context).size.width - 50,
                  //   height: 55,
                  //   borderRadius: 7,
                  //   gradientColors: const [
                  //     Color(0xFFFFEAAE),
                  //     Color(0xFFCD9738)
                  //   ],
                  //   child: Row(
                  //     crossAxisAlignment: CrossAxisAlignment.center,
                  //     mainAxisAlignment: MainAxisAlignment.center,
                  //     children: [
                  //       const Text(
                  //         "See Remedies ",
                  //         style: TextStyle(fontSize: 17),
                  //       ),
                  //       5.wGap,
                  //       Padding(
                  //         padding: const EdgeInsets.only(top: 4),
                  //         child: CustomSvgIcons(
                  //           icon: SvgIcons.forward_arow,
                  //           height: 15,
                  //         ),
                  //       )
                  //     ],
                  //   ),
                  // ),
                  // 15.hGap,

                  //////////
                  // CommonElevatedButton(
                  //   label: 'S',
                  //   bgColor: Colors.white,
                  //   shadow: true,
                  //   buttonWidget: Padding(
                  //     padding: const EdgeInsets.symmetric(horizontal: 15),
                  //     child: Row(
                  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //       children: [
                  //         const Text('See remedies'),
                  //         CustomSvgIcons(icon: SvgIcons.forward_arow),
                  //
                  //     // context.push(Routes.profileLandingPage);
                  //
                  //     ],
                  //     ),
                  //   ),
                  //     onPressed: () => context.push(Routes.sacredSolutionsScreen),
                  // )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AnimatedGradientProgress extends StatelessWidget {
  final double targetValue; // Between 0.0 and 1.0
  final double strokeWidth;
  final List<Color> gradientColors;

  const AnimatedGradientProgress({
    super.key,
    required this.targetValue,
    required this.strokeWidth,
    required this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0.0, end: targetValue),
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return GradientCircularProgressIndicator(
          value: value,
          strokeWidth: strokeWidth,
          gradientColors: gradientColors,
        );
      },
    );
  }
}

class GradientCircularProgressIndicator extends StatelessWidget {
  final double value;
  final double strokeWidth;
  final List<Color> gradientColors;

  const GradientCircularProgressIndicator({
    super.key,
    required this.value, // Expected between 0.0 and 1.0
    required this.strokeWidth,
    required this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(100, 100), // Customize as needed
      painter: _GradientCircularPainter(
        value: value,
        strokeWidth: strokeWidth,
        gradientColors: gradientColors,
      ),
    );
  }
}

class _GradientCircularPainter extends CustomPainter {
  final double value;
  final double strokeWidth;
  final List<Color> gradientColors;

  _GradientCircularPainter({
    required this.value,
    required this.strokeWidth,
    required this.gradientColors,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = (min(size.width, size.height) - strokeWidth) / 2;

    // Background circle
    final backgroundPaint = Paint()
      ..color = Colors.grey.shade300
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawCircle(center, radius, backgroundPaint);

    // Gradient arc
    final rect = Rect.fromCircle(center: center, radius: radius);
    final gradient = SweepGradient(
      startAngle: -pi / 2,
      endAngle: 3 * pi / 2,
      colors: gradientColors,
    );

    final progressPaint = Paint()
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = strokeWidth;

    final angle = 2 * pi * value;
    canvas.drawArc(rect, -pi / 2, angle, false, progressPaint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
