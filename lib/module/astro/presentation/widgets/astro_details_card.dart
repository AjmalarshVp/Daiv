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
import 'package:go_router/go_router.dart';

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
          Container(
            width: double.maxFinite,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF000000).withOpacity(0.14),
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
                            color: theme.primaryColor.withOpacity(0.1),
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
                      height: 100,
                      width: 100,
                      fit: BoxFit.contain,
                    ),
                    10.wGap,
                    Expanded(
                      child: PredictionText(
                        textExtractor: (prediction) => prediction.totalScoreText,
                        style: style.medium14,
                      ),
                    ),
                  ],
                ),
                10.hGap,
                Row(
                  children: [
                    Container(
                      width: 110.w,
                      height: 85.h,
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(13),
                        gradient: LinearGradient(
                          colors: [
                            const Color(0xFF63FF14).withOpacity(0.1),
                            Colors.white.withOpacity(0.1),
                          ],
                        ),
                        border: Border.all(
                          color: theme.disabledColor.withOpacity(0.3),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            appLocalization.luckyColor,
                            maxLines: 1,
                            style: style.regular14,
                          ),
                          PredictionText(
                            textExtractor: (prediction) => prediction.luckyColor,
                            // For displaying the text
                            colorExtractor: (prediction) =>
                                prediction.luckyColorCode.toColor(),
                            // Extract color from color code
                            style: style.bold14,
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
                          colors: [
                            const Color(0xFF63FF14).withOpacity(0.1),
                            Colors.white.withOpacity(0.1),
                          ],
                        ),
                        border: Border.all(
                          color: theme.disabledColor.withOpacity(0.3),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            appLocalization.luckyNumber,
                            maxLines: 1,
                            style: style.regular14,
                          ),
                          PredictionText(
                            textExtractor: (prediction) =>
                                prediction.luckyNumbers.join(','),
                            style: style.bold18,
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
                          colors: [
                            const Color(0xFF63FF14).withOpacity(0.1),
                            Colors.white.withOpacity(0.1),
                          ],
                        ),
                        border: Border.all(
                          color: theme.disabledColor.withOpacity(0.3),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            appLocalization.luckyGem,
                            maxLines: 1,
                            style: style.regular14,
                          ),
                          PredictionText(
                            textExtractor: (prediction) => prediction.luckyGem,
                            colorExtractor: (prediction) =>
                                prediction.luckyGemColorCode.toColor(),
                            style: style.bold14,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          10.hGap,
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF000000).withOpacity(0.14),
                  blurRadius: 3,
                  spreadRadius: 1,
                  offset: const Offset(0, 5),
                ),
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
                        children: List.generate(
                          astroDetails.length,
                          (idx) => Expanded(
                            child: GestureDetector(
                              onTap: () {
                                // Update selected details
                                setState(() {
                                  currAstroDetail = astroDetails[idx];
                                  selectedAstro = idx;
                                });
                              },
                              child: Column(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(
                                        1.5), // Space for the border
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.1),
                                          blurRadius: 10,
                                          spreadRadius: 2,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                      // Apply gradient border only when selected
                                      gradient: idx == selectedAstro
                                          ? LinearGradient(
                                              colors: const [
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
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        color: Colors
                                            .white, // Inner content background color
                                      ),
                                      padding: const EdgeInsets.all(10),
                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          // Increased size of the CircularProgressIndicator
                                          Padding(
                                            padding: const EdgeInsets.all(8),
                                            child: SizedBox(
                                              width: 50,
                                              // Increase width for larger circle
                                              height: 50,
                                              // Increase height for larger circle
                                              child: CircularProgressIndicator(
                                                value: astroDetails[idx].value /
                                                    100.0,
                                                strokeWidth: 6,
                                                // Increase stroke width for thicker border
                                                color: astroDetails[idx].value <
                                                        25
                                                    ? Color(0xFFEB3434)
                                                    : (astroDetails[idx].value >=
                                                                25 &&
                                                            astroDetails[idx]
                                                                    .value <
                                                                60
                                                        ? Color(0xFFF2CF66)
                                                        : Color(0xFF06CC34)),
                                                strokeCap: StrokeCap.round,
                                              ),
                                            ),
                                          ),
                                          Positioned(
                                            top: 15,
                                            // Adjust this to ensure the text stays properly positioned
                                            child: Padding(
                                              padding: const EdgeInsets.all(10.0),
                                              child: Text(
                                                "${astroDetails[idx].value.toInt()}%",
                                                style: style.boldGrey14,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
      
                                    // Container(
                                    //
                                    //   decoration: BoxDecoration(
                                    //     borderRadius: BorderRadius.circular(
                                    //         20),
                                    //     color: Colors
                                    //         .white, // Inner content background color
                                    //   ),
                                    //   padding: const EdgeInsets.all(10),
                                    //   child: Stack(
                                    //     alignment: Alignment.center,
                                    //     children: [
                                    //       Padding(
                                    //         padding: const EdgeInsets.all(8),
                                    //         child: CircularProgressIndicator(
                                    //           value:
                                    //               astroDetails[idx].value / 100.0,
                                    //           strokeWidth: 5,
                                    //           color: astroDetails[idx].value < 25
                                    //               ? Color(0xFFEB3434)
                                    //               : (astroDetails[idx].value >=
                                    //                           25 &&
                                    //                       astroDetails[idx]
                                    //                               .value <
                                    //                           60
                                    //                   ? Color(0xFFF2CF66)
                                    //                   : Color(0xFF06CC34)),
                                    //           strokeCap: StrokeCap.round,
                                    //         ),
                                    //       ),
                                    //       Padding(
                                    //         padding: const EdgeInsets.all(10.0),
                                    //         child: Text(
                                    //           "${astroDetails[idx].value.toInt()}%",
                                    //           style: style.boldGrey14,
                                    //         ),
                                    //       ),
                                    //     ],
                                    //   ),
                                    // ),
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
                          Image.asset(currAstroDetail?.image ?? ''),
                        ],
                      ),
                    ),
                    10.wGap,
                    SizedBox(
                      width: 245.w,
                      child: PredictionText(
                        textExtractor: (prediction) {
                          final appLocalization = AppLocalizations.of(context)!;
      
                          final categoryMap = {
                            appLocalization.health.toLowerCase(): 'health',
                            appLocalization.money.toLowerCase(): 'money',
                            appLocalization.love.toLowerCase(): 'love',
                            appLocalization.career.toLowerCase(): 'career',
                          };
                          final key =
                              categoryMap[currAstroDetail?.name.toLowerCase()] ??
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
                        style: style.medium14,
                      ),
                    ),
                  ],
                ),
                15.hGap,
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
        ],
      ),
    );
  }
}
