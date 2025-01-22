import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/astro/data/models/rashi_model.dart';
import 'package:daiv/module/astro/presentation/bloc/astro_bloc.dart';
import 'package:daiv/module/astro/presentation/bloc/astro_event.dart';
import 'package:daiv/module/astro/presentation/bloc/astro_state.dart';
import 'package:daiv/module/astro/presentation/widgets/panchang_text_widget.dart';
import 'package:daiv/module/astro/presentation/widgets/prediction_text_widget.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class HeroScopeWidgets extends StatefulWidget {
  const HeroScopeWidgets({super.key});

  @override
  State<HeroScopeWidgets> createState() => _HeroScopeWidgetsState();
}

class _HeroScopeWidgetsState extends State<HeroScopeWidgets> {
  bool isRashiSelected = false;
  RashiModel? currSelectedRashi;
  late String zodiac;
  String selectedDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  List<RashiModel> rashiList = [
    RashiModel(rashiName: 'Aries', icon: AssetsPath.ariesIcon),
    RashiModel(rashiName: 'Taurus', icon: AssetsPath.taurusIcon),
    RashiModel(rashiName: 'Gemini', icon: AssetsPath.geminiIcon),
    RashiModel(rashiName: 'Cancer', icon: AssetsPath.cancerIcon),
    RashiModel(rashiName: 'Leo', icon: AssetsPath.leoIcon),
    RashiModel(rashiName: 'Virgo', icon: AssetsPath.virgoIcon),
    RashiModel(rashiName: 'Libra', icon: AssetsPath.libraIcon),
    RashiModel(rashiName: 'Scorpio', icon: AssetsPath.scorpioIcon),
    RashiModel(rashiName: 'Sagittarius', icon: AssetsPath.sagittariusIcon),
    RashiModel(rashiName: 'Capricorn', icon: AssetsPath.capricornIcon),
    RashiModel(rashiName: 'Aquarius', icon: AssetsPath.aquariusIcon),
    RashiModel(rashiName: 'Pisces', icon: AssetsPath.piscesIcon),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Visibility(
            visible: !isRashiSelected && currSelectedRashi == null,
            child: Row(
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
                Text(
                  'Select your Rashi',
                  style: style.bold16,
                ),
              ],
            ),
          ),
          if (isRashiSelected && currSelectedRashi != null)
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
                      Text(
                        currSelectedRashi?.rashiName ?? '',
                        style: style.bold16,
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () => setState(() {
                          currSelectedRashi = null;
                          isRashiSelected = false;
                          context.read<AstroBloc>().add(
                                FetchAstroPredictionEvent(
                                  zodiac: zodiac,
                                  date: selectedDate,
                                ),
                              );
                        }),
                        child: Text(
                          'Want to change rashi?',
                          style: style.medium14?.copyWith(
                            color: theme.primaryColor,
                            decoration: TextDecoration.underline,
                            decorationColor: theme.primaryColor,
                          ),
                        ),
                      )

                      // GestureDetector(
                      //   onTap: () => setState(() {
                      //     currSelectedRashi = null;
                      //     isRashiSelected = false;
                      //     context
                      //         .read<
                      //             AstroPredictionBloc>()
                      //         .add(
                      //             FetchAstroPrediction(
                      //           zodiac: zodiac,
                      //           date: selectedDate,
                      //         ));
                      //   }),
                      //   child: Text(
                      //     'Want to change rashi?',
                      //     style: style.medium14
                      //         ?.copyWith(
                      //       color:
                      //           theme.primaryColor,
                      //       decoration:
                      //           TextDecoration
                      //               .underline,
                      //       decorationColor:
                      //           theme.primaryColor,
                      //     ),
                      //   ),
                      // ),
                    ],
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomSvgIcons(
                        icon: currSelectedRashi?.icon ?? '',
                        height: 40,
                      ),
                      10.wGap,

                      Expanded(
                        child: PredictionText(
                          textExtractor: (prediction) =>
                              prediction.totalScoreText,
                          // Example
                          style: style.medium14,
                        ),
                      )
                      // Expanded(
                      //   child: BlocConsumer<AstroPredictionBloc, AstroPredictionState>(
                      //     listener: (context, state) {
                      //       if (state is AstroPredictionErrorState) {
                      //         ScaffoldMessenger.of(context).showSnackBar(
                      //           SnackBar(content: Text(state.message)),
                      //         );
                      //       }
                      //     },
                      //     builder: (context, state) {
                      //       if (state is AstroPredictionLoadedState) {
                      //         return Text(
                      //           state.prediction.totalScoreText,
                      //           style: style.medium14,
                      //         );
                      //       } else if (state is AstroPredictionLoadingState) {
                      //         return CircularProgressIndicator();
                      //       } else if (state is AstroPredictionErrorState) {
                      //         return Text(
                      //           'Error: ${state.message}',
                      //           style: style.medium14?.copyWith(color: Colors.red),
                      //         );
                      //       } else {
                      //         return Text(
                      //           'Select a Rashi to view predictions.',
                      //           style: style.medium14,
                      //         );
                      //       }
                      //     },
                      //   ),
                      // ),
                    ],
                  ),
                  10.hGap,
                  GestureDetector(
                    onTap: () => context.push(
                      Routes.astroDetailsScreen,
                      extra: {
                        'zodiac':
                            (currSelectedRashi?.rashiName ?? '').toUpperCase(),
                        'icon': (currSelectedRashi?.icon ?? ''),
                        // Pass the icon name here
                      },
                    ).whenComplete(() => setState(() {
                          currSelectedRashi = null;
                          isRashiSelected = false;
                          context.read<AstroBloc>().add(
                                FetchAstroPredictionEvent(
                                  zodiac: (currSelectedRashi?.rashiName ?? '')
                                      .toUpperCase(),
                                  // Convert zodiac to uppercase
                                  date: selectedDate, // Pass the desired date
                                ),
                              );
                        })),
                    child: Container(
                      alignment: Alignment.center,
                      width: double.maxFinite,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.14),
                            blurRadius: 2,
                            spreadRadius: 2,
                            offset: const Offset(1, 3),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(15),
                      child: Text(
                        'View Details',
                        style: style.bold14,
                      ),
                    ),
                  ),
                  10.hGap,
                ],
              ),
            )
          else
            SizedBox(
              height: size.height * 0.47,
              child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: rashiList.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.7,
                  ),
                  itemBuilder: (ctx, idx) =>
                      //     GestureDetector(
                      //   onTap: () {
                      //     setState(() {
                      //       currSelectedRashi =
                      //           rashiList[idx];
                      //       isRashiSelected = true;
                      //     });
                      //
                      //     context
                      //         .read<AstroPredictionBloc>()
                      //         .add(
                      //           FetchAstroPrediction(
                      //             zodiac: (currSelectedRashi
                      //                         ?.rashiName ??
                      //                     '')
                      //                 .toUpperCase(),
                      //             // Convert zodiac to uppercase
                      //             date:
                      //                 selectedDate, // Pass the desired date
                      //           ),
                      //         );
                      //
                      //     print(currSelectedRashi
                      //             ?.rashiName ??
                      //         '');
                      //
                      //     print((currSelectedRashi
                      //             ?.rashiName ??
                      //         ''));
                      //     print(selectedDate);
                      //     print("rashi selected");
                      //   },
                      //   child: BlocListener<
                      //       AstroPredictionBloc,
                      //       AstroPredictionState>(
                      //     listener: (context, state) {
                      //       if (state
                      //           is AstroPredictionLoadedState) {
                      //         // Access and print the fetched response
                      //         final prediction =
                      //             state.prediction;
                      //         print(
                      //             "Fetched Prediction:");
                      //         print(
                      //             "Total Score Text: ${prediction.totalScoreText}");
                      //         print(
                      //             "Lucky Color: ${prediction.luckyColor}");
                      //         print(
                      //             "Lucky Numbers: ${prediction.luckyNumbers}");
                      //         print(
                      //             "Health Aspect: ${prediction.health.splitResponse}");
                      //         // Add other details to print as required
                      //       } else if (state
                      //           is AstroPredictionErrorState) {
                      //         print(
                      //             "Error fetching prediction: ${state.message}");
                      //       }
                      //     },
                      //     child: Column(
                      //       mainAxisSize:
                      //           MainAxisSize.min,
                      //       children: [
                      //         Container(
                      //           width: 85,
                      //           height: 85,
                      //           decoration: BoxDecoration(
                      //             borderRadius:
                      //                 BorderRadius
                      //                     .circular(15),
                      //             color: Colors.white,
                      //             boxShadow: [
                      //               BoxShadow(
                      //                 color: Colors.black
                      //                     .withOpacity(
                      //                         0.14),
                      //                 blurRadius: 2,
                      //                 spreadRadius: 2,
                      //                 offset:
                      //                     const Offset(
                      //                         1, 3),
                      //               ),
                      //             ],
                      //           ),
                      //           child: Image.asset(
                      //             rashiList[idx].icon,
                      //             height: 20,
                      //             fit: BoxFit.contain,
                      //           ),
                      //         ),
                      //         5.hGap,
                      //         Text(rashiList[idx]
                      //             .rashiName),
                      //       ],
                      //     ),
                      //   ),
                      // ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            currSelectedRashi = rashiList[idx];
                            isRashiSelected = true;
                          });

                          // Dispatch FetchAstroPredictionEvent using the common AstroBloc
                          context.read<AstroBloc>().add(
                                FetchAstroPredictionEvent(
                                  zodiac: (currSelectedRashi?.rashiName ?? '')
                                      .toUpperCase(),
                                  // Convert zodiac to uppercase
                                  date: selectedDate, // Pass the desired date
                                ),
                              );
                        },
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 85,
                              height: 85,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.14),
                                    blurRadius: 2,
                                    spreadRadius: 2,
                                    offset: const Offset(1, 3),
                                  ),
                                ],
                              ),
                              child: Image.asset(
                                rashiList[idx].icon,
                                height: 20,
                                fit: BoxFit.contain,
                              ),
                            ),
                            5.hGap,
                            Text(rashiList[idx].rashiName),
                          ],
                        ),
                      )),
            ),
          10.hGap,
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
              Text(
                'Explore Sacred Signs',
                style: style.bold16,
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            GifPath.chakraImage,
                            height: 25,
                            fit: BoxFit.cover,
                            width: 25,
                          ),
                          8.wGap,
                          Expanded(
                            child: Text(
                              'Spin the Bhagya chakra',
                              style: style.bold12,
                            ),
                          ),
                        ],
                      ),
                      8.hGap,
                      Text(
                        '"Unlock Mudras & Coupons or reveal what the day holds for you with divine guidance & blessigns."',
                        style: style.regular14lightGrey?.copyWith(
                          fontSize: 13,
                        ),
                      ),
                      12.hGap,
                      CommonElevatedButton(
                        onPressed: () => context.push(Routes.spinningScreen),
                        label: 'Try your luck!',
                        // width: 90,
                        height: 35.h,
                        labelTStyle: style.medium12?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      8.hGap,
                    ],
                  ),
                ),
              ),
              10.wGap,
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            GifPath.tarotCard,
                            height: 25,
                            fit: BoxFit.cover,
                            width: 25,
                          ),
                          8.wGap,
                          Expanded(
                            child: Text(
                              'Get a Divine Message',
                              style: style.bold12,
                            ),
                          ),
                        ],
                      ),
                      8.hGap,
                      Text(
                        '"Choose a card or number to uncover the guidance, blessings, or insights the universe has for you"',
                        style: style.regular14lightGrey?.copyWith(
                          fontSize: 13,
                        ),
                      ),
                      12.hGap,
                      CommonElevatedButton(
                        onPressed: () => context.push(Routes.tarotCardScreen),
                        label: 'Try your luck!',
                        // width: 90,
                        height: 30,
                        labelTStyle: style.medium12?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      8.hGap,
                    ],
                  ),
                ),
              ),
            ],
          ),
          10.hGap,
          Container(
            width: double.maxFinite,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                10.hGap,
                Container(
                  width: double.maxFinite,
                  padding: const EdgeInsets.all(10),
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
                  child: BlocBuilder<AstroBloc, AstroState>(
                    buildWhen: (pre, cur) {
                      return (cur is AstroPanchangLoadedState);
                    },
                    builder: (context, state) {
                      if (state is AstroPanchangLoadedState) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Panchang',
                                  style: style.bold16,
                                ),
                                const Icon(CupertinoIcons.forward),
                              ],
                            ),
                            10.hGap,
                            PanchangText(
                              textExtractor: (panchang) => state.panchang.date,
                              style: style.bold14,
                              defaultMessage: "",
                            ),
                            5.hGap,
                            PanchangText(
                              textExtractor: (panchang) =>
                                  state.panchang.paksha,
                              style: style.regular14?.copyWith(
                                color: theme.primaryColor,
                              ),
                              defaultMessage: "",
                            ),
                            10.hGap,
                            Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(14),
                                      color: Colors.white,
                                      border: Border.all(
                                        color: theme.disabledColor
                                            .withOpacity(0.3),
                                      ),
                                      gradient: LinearGradient(
                                        begin: Alignment.centerLeft,
                                        end: Alignment.center,
                                        colors: [
                                          const Color(0xFF63FF14)
                                              .withOpacity(0.1),
                                          Colors.white.withOpacity(0.3),
                                        ],
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Shubh Muhurat',
                                          style: style.bold14?.copyWith(
                                            color: const Color(0xFF63FF14),
                                          ),
                                        ),
                                        7.hGap,
                                        PanchangText(
                                          textExtractor: (panchang) {
                                            final start =
                                                panchang.amritKaal?.start ?? "";
                                            final end =
                                                panchang.amritKaal?.end ?? "";
                                            return (start.isNotEmpty &&
                                                    end.isNotEmpty)
                                                ? "$start $end"
                                                : start.isNotEmpty
                                                    ? start
                                                    : end;
                                          },
                                          style: style.regular14lightGrey,
                                          defaultMessage: "",
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                10.wGap,
                                Expanded(
                                  child: Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(14),
                                      color: Colors.white,
                                      border: Border.all(
                                        color: theme.disabledColor
                                            .withOpacity(0.3),
                                      ),
                                      gradient: LinearGradient(
                                        begin: Alignment.centerLeft,
                                        end: Alignment.center,
                                        colors: [
                                          Colors.red.withOpacity(0.1),
                                          Colors.white.withOpacity(0.3),
                                        ],
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Rahu Kaal',
                                          style: style.bold14?.copyWith(
                                            color: Colors.red,
                                          ),
                                        ),
                                        7.hGap,
                                        PanchangText(
                                          textExtractor: (panchang) =>
                                              panchang.rahuKaal,
                                          style: style.regular14lightGrey,
                                          defaultMessage: "",
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                      } else {
                        return const SizedBox.shrink();
                      }
                    },
                  ),
                ),
                15.hGap,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
