import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/module/astro/data/models/rashi_model.dart';
import 'package:daiv/module/astro/presentation/bloc/astro_bloc.dart';
import 'package:daiv/module/astro/presentation/bloc/astro_event.dart';
import 'package:daiv/module/astro/presentation/bloc/astro_state.dart';
import 'package:daiv/module/astro/presentation/widgets/panchang_text_widget.dart';
import 'package:daiv/module/home_screen/presentation/widgets/daily_dive.dart';
import 'package:daiv/module/seva/presentation/widgets/seva_category_widget.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/network/network_service.dart';
import '../../../../utils/common_widgets/custom_border_widget.dart';
import '../../domain/astro_repository_impl.dart';

class HeroScopeWidgets extends StatefulWidget {
  const HeroScopeWidgets({super.key});

  @override
  State<HeroScopeWidgets> createState() => _HeroScopeWidgetsState();
}

class _HeroScopeWidgetsState extends State<HeroScopeWidgets> {
  late AstroBloc heroBloc;

  // bool isRashiSelected = false;
  final ValueNotifier<bool> isRashiSelected = ValueNotifier<bool>(false);
  RashiModel? currSelectedRashi;
  String zodiac = 'Aries';

  String selectedDate = DateFormat('dd/MM/yyyy').format(DateTime.now());

// Assuming you have a method that selects a rashi
  void selectRashi(RashiModel rashi) {
    // setState(() {
    currSelectedRashi = rashi;
    // zodiac = rashi.rashiName; // Update the zodiac name
    zodiac = rashi.key;

    isRashiSelected.value = true; // Mark that a rashi has been selected
    // });
  }

  @override
  void initState() {
    heroBloc =
        AstroBloc(astroRepository: AstroRepositoryImpl(NetworkService()));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    final appLocalization = AppLocalizations.of(context)!;

    List<RashiModel> rashiList = [
      RashiModel(
          key: 'aries',
          rashiName: appLocalization.aries,
          icon: AssetsPath.ariesIcon),
      RashiModel(
          key: 'taurus',
          rashiName: appLocalization.taurus,
          icon: AssetsPath.taurusIcon),
      RashiModel(
          key: 'gemini',
          rashiName: appLocalization.gemini,
          icon: AssetsPath.geminiIcon),
      RashiModel(
          key: 'cancer',
          rashiName: appLocalization.cancer,
          icon: AssetsPath.cancerIcon),
      RashiModel(
          key: 'leo', rashiName: appLocalization.leo, icon: AssetsPath.leoIcon),
      RashiModel(
          key: 'virgo',
          rashiName: appLocalization.virgo,
          icon: AssetsPath.virgoIcon),
      RashiModel(
          key: 'libra',
          rashiName: appLocalization.libra,
          icon: AssetsPath.libraIcon),
      RashiModel(
          key: 'scorpio',
          rashiName: appLocalization.scorpio,
          icon: AssetsPath.scorpioIcon),
      RashiModel(
          key: 'sagittarius',
          rashiName: appLocalization.sagittarius,
          icon: AssetsPath.sagittariusIcon),
      RashiModel(
          key: 'capricorn',
          rashiName: appLocalization.capricorn,
          icon: AssetsPath.capricornIcon),
      RashiModel(
          key: 'aquarius',
          rashiName: appLocalization.aquarius,
          icon: AssetsPath.aquariusIcon),
      RashiModel(
          key: 'pisces',
          rashiName: appLocalization.pisces,
          icon: AssetsPath.piscesIcon),
    ];
    double getLocalizationsWidth(AppLocalizations appLocalization) {
      String text = appLocalization.unFollow;
      double baseWidth = 80;
      double extraWidth = text.length * 5;
      return baseWidth + extraWidth;
    }

    return SingleChildScrollView(
      child: BlocProvider(
        create: (context) => heroBloc,
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // 10.hGap,
            ValueListenableBuilder(
                valueListenable: isRashiSelected,
                builder: (context, val, _) {
                  return Padding(
                    padding: EdgeInsets.only(right: 15.w, left: 15.w),
                    child: Column(
                      children: [
                        Container(
                          width: double.maxFinite,
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          // padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              10.hGap,
                              Center(
                                child: Card(
                                  child: Container(
                                    // height: 200.h,
                                    width: double.maxFinite,
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(14),
                                      image: const DecorationImage(
                                          image: AssetImage(
                                            AssetsPath.punchanBg,
                                          ),
                                          fit: BoxFit.fill),
                                      boxShadow: [
                                        // BoxShadow(
                                        //   color: const Color(0xFF000000)
                                        //       .withOpacity(0.),
                                        //   blurRadius: 1,
                                        //   spreadRadius: 1,
                                        //   offset: const Offset(0, 5),
                                        // ),
                                      ],
                                    ),
                                    child: BlocProvider(
                                      create: (context) => AstroBloc(
                                          astroRepository: AstroRepositoryImpl(
                                              NetworkService()))
                                        ..add(FetchAstroPanchangEvent(
                                            selectedDate)),
                                      child: BlocBuilder<AstroBloc, AstroState>(
                                        buildWhen: (pre, cur) {
                                          return (cur
                                                  is AstroPanchangLoadedState ||
                                              cur is AstroPanchangLoadingState);
                                        },
                                        builder: (context, state) {
                                          if (state
                                              is AstroPanchangLoadedState) {
                                            return Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      appLocalization.panchang,
                                                      style: style.bold18,
                                                    ),
                                                    GestureDetector(
                                                      onTap: () {
                                                        context.push(Routes
                                                            .panchangWidget);
                                                      },
                                                      child: Text(
                                                        appLocalization
                                                            .viewDetails,
                                                        style: style.medium14
                                                            ?.copyWith(
                                                          color: const Color(
                                                              0xff8C5E26),
                                                          decorationColor:
                                                              const Color(
                                                                  0xff8C5E26),
                                                          decoration:
                                                              TextDecoration
                                                                  .underline,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                10.hGap,

                                                Text(
                                                  appLocalization.today,
                                                  style: style.bold14,
                                                ),
                                                // PanchangText(
                                                //   textExtractor: (panchang) =>
                                                //       state.panchang.date,
                                                //   style: style.bold14,
                                                //   defaultMessage: "",
                                                // ),
                                                5.hGap,
                                                PanchangText(
                                                  textExtractor: (panchang) =>
                                                      state.panchang.paksha,
                                                  style:
                                                      style.regular14?.copyWith(
                                                    color:
                                                        const Color(0xff8C5E26),
                                                  ),
                                                  defaultMessage: "",
                                                ),
                                                10.hGap,
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceEvenly,
                                                  children: [
                                                    Center(
                                                      child: Container(
                                                        height: 75.h,
                                                        width: 150.w,
                                                        padding:
                                                            const EdgeInsets
                                                                .all(5),
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(14),
                                                          color: Colors.white,
                                                          border: Border.all(
                                                            color: theme
                                                                .disabledColor
                                                                .withOpacity(
                                                                    0.1),
                                                          ),
                                                          gradient:
                                                              LinearGradient(
                                                            begin: Alignment
                                                                .topCenter,
                                                            end: Alignment
                                                                .bottomCenter,
                                                            colors: [
                                                              const Color(
                                                                      0xFF63FF14)
                                                                  .withOpacity(
                                                                      0.1),
                                                              Colors.white
                                                                  .withOpacity(
                                                                      0.1),
                                                            ],
                                                          ),
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  left: 5),
                                                          child: Column(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .center,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Text(
                                                                appLocalization
                                                                    .shubhMuhurat,
                                                                style: style
                                                                    .bold14
                                                                    ?.copyWith(
                                                                        color: const Color(
                                                                            0xFF009945),
                                                                        fontSize:
                                                                            12),
                                                              ),
                                                              7.hGap,
                                                              // PanchangText(
                                                              //   textExtractor: (panchang) {
                                                              //     final start =
                                                              //         panchang.amritKaal?.start ??
                                                              //             "";
                                                              //     final end =
                                                              //         panchang.amritKaal?.end ?? "";
                                                              //     return (start.isNotEmpty &&
                                                              //             end.isNotEmpty)
                                                              //         ? "$start $end"
                                                              //         : start.isNotEmpty
                                                              //             ? start
                                                              //             : end;
                                                              //   },
                                                              //   style: style.regular14lightGrey,
                                                              //   defaultMessage: "",
                                                              // ),

                                                              PanchangText(
                                                                textExtractor:
                                                                    (panchang) {
                                                                  final start = panchang
                                                                          .amritKaal
                                                                          ?.start ??
                                                                      "";
                                                                  final end = panchang
                                                                          .amritKaal
                                                                          ?.end ??
                                                                      "";

                                                                  // Helper function to format time without seconds
                                                                  String formatTime(
                                                                      String
                                                                          time) {
                                                                    if (time
                                                                        .isEmpty)
                                                                      return "";
                                                                    try {
                                                                      final parsedTime = DateFormat(
                                                                              "hh:mm:ss a")
                                                                          .parse(
                                                                              time); // Parse time with seconds
                                                                      return DateFormat(
                                                                              "hh:mm a")
                                                                          .format(
                                                                              parsedTime); // Format without seconds
                                                                    } catch (e) {
                                                                      return time; // Return the original if parsing fails
                                                                    }
                                                                  }

                                                                  final formattedStart =
                                                                      formatTime(
                                                                          start);
                                                                  final formattedEnd =
                                                                      formatTime(
                                                                          end);

                                                                  return (formattedStart
                                                                              .isNotEmpty &&
                                                                          formattedEnd
                                                                              .isNotEmpty)
                                                                      ? "$formattedStart - $formattedEnd" // Add "-" between start and end
                                                                      : formattedStart
                                                                              .isNotEmpty
                                                                          ? formattedStart
                                                                          : formattedEnd;
                                                                },
                                                                style: style
                                                                    .regularGrey14!
                                                                    .copyWith(
                                                                        fontSize:
                                                                            10),
                                                                defaultMessage:
                                                                    "",
                                                              )
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    10.wGap,
                                                    Container(
                                                      height: 75.h,
                                                      width: 150.w,
                                                      padding:
                                                          const EdgeInsets.all(
                                                              5),
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(14),
                                                        color: Colors.white,
                                                        border: Border.all(
                                                          color: theme
                                                              .disabledColor
                                                              .withOpacity(0.1),
                                                        ),
                                                        gradient:
                                                            LinearGradient(
                                                          begin: Alignment
                                                              .topCenter,
                                                          end: Alignment
                                                              .bottomCenter,
                                                          colors: [
                                                            Colors.red
                                                                .withOpacity(
                                                                    0.1),
                                                            Colors.white
                                                                .withOpacity(
                                                                    0.1),
                                                          ],
                                                        ),
                                                      ),
                                                      child: Center(
                                                        child: Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              appLocalization
                                                                  .rahuKaal,
                                                              style: style
                                                                  .bold14
                                                                  ?.copyWith(
                                                                      color: Colors
                                                                          .red,
                                                                      fontSize:
                                                                          12),
                                                            ),
                                                            7.hGap,
                                                            // PanchangText(
                                                            //   textExtractor: (panchang) =>
                                                            //       panchang.rahuKaal,
                                                            //   style: style.regularGrey14,
                                                            //   defaultMessage: "",
                                                            // ),
                                                            PanchangText(
                                                              textExtractor:
                                                                  (panchang) {
                                                                final rahuKaal =
                                                                    panchang.rahuKaal ??
                                                                        "";
                                                                return rahuKaal
                                                                    .replaceAll(
                                                                        "to",
                                                                        "-")
                                                                    .trim();
                                                              },
                                                              style: style
                                                                  .regularGrey14!
                                                                  .copyWith(
                                                                      fontSize:
                                                                          12),
                                                              defaultMessage:
                                                                  "",
                                                            )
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
                                  ),
                                ),
                              ),
                              1.hGap,
                            ],
                          ),
                        ),
                        10.hGap,
                        Visibility(
                          visible: !val && currSelectedRashi == null,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color:
                                            theme.primaryColor.withOpacity(0.1),
                                        spreadRadius: 1,
                                        blurRadius: 9,
                                      ),
                                    ],
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.only(bottom: 7),
                                    child: Image.asset(AssetsPath.deepImage),
                                  )
                                  // CustomSvgIcons(
                                  //   icon: SvgIcons.layerIcon,
                                  //   height: 65,
                                  // ),
                                  ),
                              Text(
                                appLocalization.selectYourRashi,
                                style: style.bold16,
                              ),
                            ],
                          ),
                        ),
                        if (val && currSelectedRashi != null)
                          Card(
                            child: Container(
                              width: double.maxFinite,
                              decoration: BoxDecoration(
                                image: const DecorationImage(
                                    image: AssetImage(
                                      AssetsPath.punchanBg,
                                    ),
                                    fit: BoxFit.fill),
                                borderRadius: BorderRadius.circular(14),
                                color: Colors.white,
                                boxShadow: [
                                  // BoxShadow(
                                  //   color:
                                  //       const Color(0xFF000000).withOpacity(0.14),
                                  //   blurRadius: 3,
                                  //   spreadRadius: 1,
                                  //   offset: const Offset(0, 5),
                                  // ),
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
                                              color: theme.primaryColor
                                                  .withOpacity(0.1),
                                              spreadRadius: 1,
                                              blurRadius: 9,
                                            ),
                                          ],
                                        ),
                                        child: SizedBox(
                                            width: 30,
                                            height: 30,
                                            child: Image.asset(
                                              AssetsPath.deepImage,
                                              fit: BoxFit.cover,
                                            )),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            top: 4, left: 4),
                                        child: Text(
                                          currSelectedRashi?.rashiName ?? '',
                                          style: style.bold16,
                                        ),
                                      ),
                                      const Spacer(),
                                      GestureDetector(
                                        onTap: () {
                                          // setState(() {
                                          // print('Want to change rashi?');
                                          currSelectedRashi = null;
                                          isRashiSelected.value = false;
                                          heroBloc.add(
                                            FetchAstroPredictionEvent(
                                              zodiac: zodiac,
                                              date: selectedDate,
                                            ),
                                          );
                                          // heroBloc.add(FetchAstroPanchangEvent(
                                          //     selectedDate));
                                          // });
                                        },
                                        child: Text(
                                          appLocalization.wantToChangeRashi,
                                          style: style.medium14?.copyWith(
                                            color: const Color(0xff8C5E26),
                                            decoration:
                                                TextDecoration.underline,
                                            decorationColor:
                                                const Color(0xff8C5E26),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                  20.hGap,
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      if (val)
                                        // CustomSvgIcons(
                                        //   icon: currSelectedRashi?.icon ?? '', // fallback icon
                                        //   height: 100,
                                        //   width: 100,
                                        // ),

                                        Image.asset(
                                          currSelectedRashi?.icon ??
                                              'assets/png/default_icon.png',
                                          // Provide a default image path
                                          height: 75,
                                          width: 75,
                                          fit: BoxFit.contain,
                                        ),
                                      20.wGap,
                                      Expanded(
                                        child:
                                            BlocBuilder<AstroBloc, AstroState>(
                                          buildWhen: (pre, cur) {
                                            return (cur
                                                    is AstroPredictionLoadedState ||
                                                cur is AstroLoadingState);
                                          },
                                          builder: (context, state) {
                                            if (state
                                                is AstroPredictionLoadedState) {
                                              final prediction =
                                                  state.prediction;
                                              return Text(
                                                prediction.totalScoreText,
                                                style: style.medium12!,
                                              );
                                            } else if (state
                                                is AstroLoadingState) {
                                              return const Center(
                                                child: Text(""),
                                              );
                                              // return loadingWidget ?? CircularProgressIndicator();
                                            } else {
                                              return const Text(
                                                '',
                                              );
                                            }
                                          },
                                        ),
                                      )
                                    ],
                                  ),
                                  20.hGap,
                                  GestureDetector(
                                    onTap: () => context.push(
                                      Routes.astroDetailsScreen,
                                      extra: {
                                        'zodiac': (currSelectedRashi?.key ?? '')
                                            .toUpperCase(),
                                        'icon': (currSelectedRashi?.icon ?? ''),
                                        // Pass the icon name here
                                      },
                                    ).whenComplete(() {
                                      currSelectedRashi = null;
                                      isRashiSelected.value = false;
                                      heroBloc.add(
                                        FetchAstroPredictionEvent(
                                          zodiac: (currSelectedRashi?.key ?? '')
                                              .toUpperCase(),
                                          date:
                                              selectedDate, // Pass the desired date
                                        ),
                                      );
                                      // heroBloc.add(
                                      //     FetchAstroPanchangEvent(selectedDate));
                                    }),
                                    child: GradientBorderContainer(
                                      padding: EdgeInsets.zero,
                                      width: MediaQuery.of(context).size.width -
                                          80,
                                      height: 52,
                                      borderRadius: 7,
                                      gradientColors: const [
                                        Color(0xFFFFEAAE),
                                        Color(0xFFCD9738)
                                      ],
                                      child: Text(appLocalization.viewDetails),
                                    ),

                                    // Container(
                                    //   alignment: Alignment.center,
                                    //   width: double.maxFinite,
                                    //   decoration: BoxDecoration(
                                    //     color: Colors.white,
                                    //     borderRadius: BorderRadius.circular(12),
                                    //     boxShadow: [
                                    //       BoxShadow(
                                    //         color: Colors.black.withOpacity(0.14),
                                    //         blurRadius: 2,
                                    //         spreadRadius: 2,
                                    //         offset: const Offset(1, 3),
                                    //       ),
                                    //     ],
                                    //   ),
                                    //   padding: const EdgeInsets.all(15),
                                    //   child: Text(
                                    //     appLocalization.viewDetails,
                                    //     style: style.bold14,
                                    //   ),
                                    // ),
                                  ),
                                  10.hGap,
                                ],
                              ),
                            ),
                          )
                        else
                          SizedBox(
                            height: size.height * 0.45,
                            child: GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: rashiList.length,
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 4,
                                  crossAxisSpacing: 5,
                                  mainAxisSpacing: 5,
                                  childAspectRatio: 0.7,
                                ),
                                itemBuilder: (ctx, idx) => GestureDetector(
                                      onTap: () {
                                        // setState(() {
                                        currSelectedRashi = rashiList[idx];
                                        isRashiSelected.value = true;
                                        selectRashi(rashiList[idx]);
                                        // });

                                        // Dispatch FetchAstroPredictionEvent using the common AstroBloc
                                        heroBloc.add(
                                          FetchAstroPredictionEvent(
                                            zodiac:
                                                (currSelectedRashi?.key ?? '')
                                                    .toUpperCase(),
                                            // Convert zodiac to uppercase
                                            date:
                                                selectedDate, // Pass the desired date
                                          ),
                                        );
                                        // heroBloc.add(FetchAstroPanchangEvent(
                                        //     selectedDate));
                                      },
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Card(
                                            child: Container(
                                              width: 85,
                                              height: 75,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                color: Colors.white,
                                                boxShadow: [
                                                  // BoxShadow(
                                                  //   color: Colors.black
                                                  //       .withOpacity(0.14),
                                                  //   blurRadius: 2,
                                                  //   spreadRadius: 2,
                                                  //   offset: const Offset(1, 3),
                                                  // ),
                                                ],
                                              ),
                                              child: Image.asset(
                                                rashiList[idx].icon,
                                                height: 20,
                                                width: 20,
                                                // fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                          // 3.hGap,
                                          Text(
                                            rashiList[idx].rashiName,
                                            style: style.medium14,
                                          ),
                                        ],
                                      ),
                                    )),
                          ),
                      ],
                    ),
                  );
                }),

            Padding(
              padding: const EdgeInsets.only(
                left: 15,
                right: 10,
              ),
              child: CommonSeeMoreListTile(
                txt: "Know your day",
                // appLocalization.exploreTemple,
                seeMoreText: appLocalization.showMore,
                isSeeMore: false,
                onTap: () {},
              ),
            ),
            10.hGap,
            Padding(
              padding: EdgeInsets.only(right: 17.w, left: 17.w),
              child: AstroDashboard(
                items: [
                  DashboardItem(
                    title: "Panchanga",
                    description:
                        "Your daily guide to cosmic timings and rituals!",
                    iconPath: AssetsPath.calender_icon,
                    bg: AssetsPath.daily_left_top,
                    isTopIcon: false,
                    isRightSide: false,
                    onTap: () {
                      context.push(Routes.panchangWidget);
                    },
                  ),
                  DashboardItem(
                    title: "Daiv Patra",
                    description: "Reveal your destiny through ancient wisdom!",
                    iconPath: AssetsPath.pathra_icon,
                    bg: AssetsPath.daily_right_top,
                    isTopIcon: false,
                    isRightSide: true,
                    onTap: () => !AuthService.isLoggedIn
                        ? showLoginPromptDialog(context)
                        : context.push(Routes.tarotCardScreen),
                  ),
                  DashboardItem(
                      title: "Bhagya Chakra",
                      description:
                          "Spin the sacred wheel and uncover your future!",
                      iconPath: AssetsPath.bhagya_Chakra_Icon,
                      bg: AssetsPath.daily_left_bottom,
                      isTopIcon: true,
                      isRightSide: false,
                      onTap: () => !AuthService.isLoggedIn
                          ? showLoginPromptDialog(context)
                          : context.push(Routes.bhagyaChakraLandingPage)),
                  DashboardItem(
                    title: "Ask a Question",
                    description: "Divine answers to life's biggest questions!",
                    iconPath: AssetsPath.qustion_icon,
                    bg: AssetsPath.daily_right_bottom,
                    isTopIcon: true,
                    isRightSide: true,
                    onTap: () => !AuthService.isLoggedIn
                        ? showLoginPromptDialog(context)
                        : null,
                  ),
                ],
              ),
            ),
            30.hGap,

            // Row(
            //   children: [
            //     Container(
            //       decoration: BoxDecoration(
            //         shape: BoxShape.circle,
            //         boxShadow: [
            //           BoxShadow(
            //             color: theme.primaryColor.withOpacity(0.1),
            //             spreadRadius: 1,
            //             blurRadius: 9,
            //           ),
            //         ],
            //       ),
            //       child: CustomSvgIcons(
            //         icon: SvgIcons.layerIcon,
            //         height: 65,
            //       ),
            //     ),
            //     Text(
            //       appLocalization.exploreSacredSigns,
            //       style: style.bold16,
            //     ),
            //   ],
            // ),
            // Row(
            //   children: [
            //     Expanded(
            //       child: Container(
            //         height: size.height * 0.35,
            //         decoration: BoxDecoration(
            //           color: Colors.white,
            //           borderRadius: BorderRadius.circular(10),
            //         ),
            //         padding: const EdgeInsets.all(14),
            //         child: Column(
            //           crossAxisAlignment: CrossAxisAlignment.start,
            //           children: [
            //             SizedBox(
            //               height: size.height * 0.1,
            //               child: Row(
            //                 children: [
            //                   Image.asset(
            //                     GifPath.chakraImage,
            //                     height: 40,
            //                     fit: BoxFit.fitHeight,
            //                     width: 35,
            //                   ),
            //                   8.wGap,
            //                   Expanded(
            //                     child: Text(
            //                       appLocalization.spinBhagyaChakra,
            //                       style: style.bold14,
            //                     ),
            //                   ),
            //                 ],
            //               ),
            //             ),
            //             8.hGap,
            //             SizedBox(
            //               height: size.height * 0.13,
            //               child: Text(
            //                 appLocalization.unlockRewards,
            //                 style: style.regular12Grey?.copyWith(),
            //                 maxLines: 6,
            //                 overflow: TextOverflow.ellipsis,
            //               ),
            //             ),
            //             12.hGap,
            //             CommonElevatedButton(
            //               onPressed: () =>
            //                   context.push(Routes.bhagyaChakraLandingPage),
            //               label: appLocalization.tryYourLuck,
            //               // width: 90,
            //               height: 40,
            //               width: getLocalizationsWidth(appLocalization),
            //               labelTStyle: style.regular12?.copyWith(
            //                 color: Colors.white,
            //               ),
            //             ),
            //             8.hGap,
            //           ],
            //         ),
            //       ),
            //     ),
            //     10.wGap,
            //     Expanded(
            //       child: Container(
            //         height: size.height * 0.35,
            //         decoration: BoxDecoration(
            //           color: Colors.white,
            //           borderRadius: BorderRadius.circular(10),
            //         ),
            //         padding: const EdgeInsets.all(14),
            //         child: Column(
            //           crossAxisAlignment: CrossAxisAlignment.start,
            //           children: [
            //             SizedBox(
            //               height: size.height * 0.1,
            //               child: Row(
            //                 children: [
            //                   Image.asset(
            //                     GifPath.tarotCard,
            //                     height: 40,
            //                     fit: BoxFit.cover,
            //                     width: 25,
            //                   ),
            //                   8.wGap,
            //                   Expanded(
            //                     child: Text(
            //                       appLocalization.getDivineMessage,
            //                       style: style.bold14,
            //                     ),
            //                   ),
            //                 ],
            //               ),
            //             ),
            //             8.hGap,
            //             SizedBox(
            //               height: size.height * 0.13,
            //               child: Text(
            //                 '"${appLocalization.chooseCardOrNumber}"',
            //                 style: style.regular12Grey?.copyWith(),
            //                 overflow: TextOverflow.ellipsis,
            //                 maxLines: 6,
            //               ),
            //             ),
            //             12.hGap,
            //             CommonElevatedButton(
            //               onPressed: () => context.push(Routes.tarotCardScreen),
            //               label: appLocalization.tryYourLuck,
            //               height: 40,
            //               // width: 120,
            //
            //               width: getLocalizationsWidth(appLocalization),
            //
            //               labelTStyle: style.regular12?.copyWith(
            //                 color: Colors.white,
            //               ),
            //             ),
            //             8.hGap,
            //           ],
            //         ),
            //       ),
            //     ),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }
}
