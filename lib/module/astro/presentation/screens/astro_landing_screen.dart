import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/astro/data/models/rashi_model.dart';
import 'package:daiv/module/astro/domain/i_astro_panchang_repository.dart';
import 'package:daiv/module/astro/presentation/screens/bloc/astro_prediction_bloc.dart';
import 'package:daiv/module/astro/presentation/screens/bloc/astro_prediction_state.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../../core/network/network_service.dart';
import '../../../../utils/constants/routes_name.dart';
import '../../data/models/astro_event_calender_model.dart';
import '../../data/models/astro_panchang_model.dart';
import '../../data/models/astro_prediction_model.dart';
import '../../domain/astro_panchang_repository_impl.dart';
import '../../domain/astro_prediction_repository_impl.dart';

import '../../domain/calendar_event_repository_impl.dart';
import 'bloc/astro_panchang_bloc.dart';
import 'bloc/astro_panchang_event.dart';
import 'bloc/astro_panchang_state.dart';
import 'bloc/astro_prediction_event.dart';
import 'bloc/calendar_event_bloc.dart';
import 'bloc/calendar_event_event.dart';
import 'bloc/calendar_event_state.dart';

class AstroLandingScreen extends StatefulWidget {
  const AstroLandingScreen({super.key});

  @override
  State<AstroLandingScreen> createState() => _AstroLandingScreenState();
}

class _AstroLandingScreenState extends State<AstroLandingScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final tabs = ['Horoscope', 'Panchang', 'Calendar'];
  List<RashiModel> rashiList = [
    RashiModel(rashiName: 'Aries', icon: SvgIcons.ariesIcon),
    RashiModel(rashiName: 'Taurus', icon: SvgIcons.taurusIcon),
    RashiModel(rashiName: 'Gemini', icon: SvgIcons.geminiIcon),
    RashiModel(rashiName: 'Cancer', icon: SvgIcons.cancerIcon),
    RashiModel(rashiName: 'Leo', icon: SvgIcons.leoIcon),
    RashiModel(rashiName: 'Virgo', icon: SvgIcons.virgoIcon),
    RashiModel(rashiName: 'Libra', icon: SvgIcons.libraIcon),
    RashiModel(rashiName: 'Scorpio', icon: SvgIcons.scorpioIcon),
    RashiModel(rashiName: 'Sagittarius', icon: SvgIcons.sagittariusIcon),
    RashiModel(rashiName: 'Capricorn', icon: SvgIcons.capricornIcon),
    RashiModel(rashiName: 'Aquarius', icon: SvgIcons.aquariusIcon),
    RashiModel(rashiName: 'Pisces', icon: SvgIcons.piscesIcon),
  ];

  bool isRashiSelected = false;
  RashiModel? currSelectedRashi;
  late String zodiac;

  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  String selectedDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  String DateYMDFormat = DateFormat('yyyy-MM-dd').format(DateTime.now());

  final Set<DateTime> _markedDays = {
    DateTime(2024, 12, 5),
    DateTime(2024, 12, 10),
    DateTime(2024, 12, 28),
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: tabs.length, vsync: this);
  }

  // @override
  // build(BuildContext context) {
  //   zodiac = currSelectedRashi?.rashiName ?? '';
  //
  //   final theme = Theme.of(context);
  //   final style = theme.extension<TextStyleThemeExtension>()!;
  //   final size = MediaQuery.sizeOf(context);
  //
  //   return BlocProvider(
  //     create: (context) => AstroPredictionBloc(
  //       AstroPredictionRepositoryImpl(
  //         NetworkService(),
  //       ),
  //     ),
  //     child: BlocConsumer<AstroPredictionBloc, AstroPredictionState>(
  //       listener: (context, state) {
  //         if (state is AstroPredictionErrorState) {
  //           ScaffoldMessenger.of(context).showSnackBar(
  //             SnackBar(content: Text(state.message)),
  //           );
  //         }
  //       },
  //       builder: (context, state) {
  //         return CustomScaffold(

  @override
  Widget build(BuildContext context) {
    zodiac = currSelectedRashi?.rashiName ?? '';

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);

    return MultiBlocProvider(
        providers: [
          BlocProvider<AstroPredictionBloc>(
            create: (context) => AstroPredictionBloc(
              AstroPredictionRepositoryImpl(
                NetworkService(),
              ),
            ),
          ),
          BlocProvider<AstroPanchangBloc>(
            create: (context) => AstroPanchangBloc(
              AstroPanchangRepositoryImpl(
                NetworkService(),
              ),
            ),
          ),
          BlocProvider<AstroCalendarBloc>(
            create: (context) => AstroCalendarBloc(
              AstroCalendarRepositoryImpl(
                NetworkService(),
              ),
            ),
          ),
        ],
        child: BlocBuilder<AstroPredictionBloc, AstroPredictionState>(
            builder: (context, predictionState) {
          // Access AstroPredictionBloc state here
          return BlocBuilder<AstroPanchangBloc, AstroPanchangState>(
              builder: (context, panchangState) {
            return BlocBuilder<AstroPanchangBloc, AstroPanchangState>(
                builder: (context, panchangState) {
              return BlocBuilder<AstroCalendarBloc, AstroCalendarState>(
                builder: (context, calendarState) {
                  return CustomScaffold(
                    appBar: CustomAppBar(
                      title: 'Hi, Ashwika!!',
                      leadingWidget: Container(
                        width: 44,
                        height: 44,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: NetworkImage(
                              'https://engineering.unl.edu/images/staff/Kayla-Person.jpg',
                            ),
                          ),
                        ),
                      ),
                      action: [
                        CustomSvgIcons(icon: SvgIcons.searchIcon),
                        15.wGap,
                        CustomSvgIcons(icon: SvgIcons.notificationIcon),
                        15.wGap,
                      ],
                    ),
                    backgroundColor: Colors.white,
                    body: Stack(
                      children: [
                        Image.asset(
                          AssetsPath.signUpCover,
                          fit: BoxFit.cover,
                          width: double.maxFinite,
                          height: size.height,
                        ),
                        SafeArea(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                // Container(
                                //   alignment: Alignment.center,
                                //   decoration: BoxDecoration(
                                //     color: Colors.white54,
                                //     borderRadius: BorderRadius.circular(10),
                                //   ),
                                //   padding: const EdgeInsets.all(3),
                                //   child: TabBar(
                                //     tabAlignment: TabAlignment.fill,
                                //     controller: _tabController,
                                //     dividerColor:
                                //         const Color(0xffF7F7F7).withOpacity(0.02),
                                //     labelColor: theme.primaryColor,
                                //     // isScrollable: true,
                                //     labelStyle: theme
                                //         .extension<TextStyleThemeExtension>()!
                                //         .bold14,
                                //     unselectedLabelStyle: theme
                                //         .extension<TextStyleThemeExtension>()!
                                //         .bold14
                                //         ?.copyWith(
                                //           color: const Color(0xFF8D8E9F),
                                //         ),
                                //     unselectedLabelColor: theme
                                //         .extension<BottomNavigationBarThemeData>()
                                //         ?.unselectedItemColor,
                                //     indicatorWeight: 0,
                                //     indicator: BoxDecoration(
                                //       border: Border.all(
                                //         color: const Color(0xffF7F7F7),
                                //       ),
                                //       borderRadius: BorderRadius.circular(10),
                                //       color: Colors.white,
                                //       boxShadow: [
                                //         BoxShadow(
                                //           color:
                                //               const Color(0xFF000000).withOpacity(0.14),
                                //           blurRadius: 3,
                                //           spreadRadius: 1,
                                //           offset: const Offset(0, 5),
                                //         ),
                                //       ],
                                //     ),
                                //     indicatorSize: TabBarIndicatorSize.tab,
                                //     indicatorColor: Colors.grey,
                                //     indicatorPadding: EdgeInsets.zero,
                                //     padding: EdgeInsets.zero,
                                //     labelPadding: EdgeInsets.zero,
                                //     onTap: (index) {},
                                //     tabs: List.generate(
                                //       tabs.length,
                                //       (index) => Tab(
                                //         text: tabs[index],
                                //       ),
                                //     ),
                                //   ),
                                // ),

                                Container(
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: Colors.white54,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  padding: const EdgeInsets.all(3),
                                  child: TabBar(
                                    tabAlignment: TabAlignment.fill,
                                    controller: _tabController,
                                    dividerColor: const Color(0xffF7F7F7)
                                        .withOpacity(0.02),
                                    labelColor: theme.primaryColor,
                                    labelStyle: theme
                                        .extension<TextStyleThemeExtension>()!
                                        .bold14,
                                    unselectedLabelStyle: theme
                                        .extension<TextStyleThemeExtension>()!
                                        .bold14
                                        ?.copyWith(
                                            color: const Color(0xFF8D8E9F)),
                                    unselectedLabelColor: theme
                                        .extension<
                                            BottomNavigationBarThemeData>()
                                        ?.unselectedItemColor,
                                    indicatorWeight: 0,
                                    indicator: BoxDecoration(
                                      border: Border.all(
                                          color: const Color(0xffF7F7F7)),
                                      borderRadius: BorderRadius.circular(10),
                                      color: Colors.white,
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xFF000000)
                                              .withOpacity(0.14),
                                          blurRadius: 3,
                                          spreadRadius: 1,
                                          offset: const Offset(0, 5),
                                        ),
                                      ],
                                    ),
                                    indicatorSize: TabBarIndicatorSize.tab,
                                    indicatorColor: Colors.grey,
                                    indicatorPadding: EdgeInsets.zero,
                                    padding: EdgeInsets.zero,
                                    labelPadding: EdgeInsets.zero,
                                    onTap: (index) {
                                      if (index == 1) {
                                        // Check if the second tab is selected
                                        final date =
                                            selectedDate; // Ensure this is available in the scope
                                        print(
                                            "Fetching Panchang data for date: $date");

                                        // Dispatch event to AstroPanchangBloc
                                        context
                                            .read<AstroPanchangBloc>()
                                            .add(FetchAstroPanchangEvent(date));
                                      }

                                      if (index == 2) {
                                        final date = DateYMDFormat;
                                        print("Fetching calendar date  $date");

                                        context
                                            .read<AstroCalendarBloc>()
                                            .add(FetchAstroCalendarEvent(date));
                                      }
                                    },
                                    tabs: List.generate(
                                      tabs.length,
                                      (index) => Tab(
                                        text: tabs[index],
                                      ),
                                    ),
                                  ),
                                ),

                                10.hGap,
                                Expanded(
                                  child: TabBarView(
                                    controller: _tabController,
                                    children: [
                                      SingleChildScrollView(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Visibility(
                                              visible: !isRashiSelected &&
                                                  currSelectedRashi == null,
                                              child: Row(
                                                children: [
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color: theme
                                                              .primaryColor
                                                              .withOpacity(0.1),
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
                                            if (isRashiSelected &&
                                                currSelectedRashi != null)
                                              Container(
                                                width: double.maxFinite,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(14),
                                                  color: Colors.white,
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: const Color(
                                                              0xFF000000)
                                                          .withOpacity(0.14),
                                                      blurRadius: 3,
                                                      spreadRadius: 1,
                                                      offset:
                                                          const Offset(0, 5),
                                                    ),
                                                  ],
                                                ),
                                                padding:
                                                    const EdgeInsets.all(8),
                                                child: Column(
                                                  children: [
                                                    Row(
                                                      children: [
                                                        Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            shape:
                                                                BoxShape.circle,
                                                            boxShadow: [
                                                              BoxShadow(
                                                                color: theme
                                                                    .primaryColor
                                                                    .withOpacity(
                                                                        0.1),
                                                                spreadRadius: 1,
                                                                blurRadius: 9,
                                                              ),
                                                            ],
                                                          ),
                                                          child: CustomSvgIcons(
                                                            icon: SvgIcons
                                                                .layerIcon,
                                                            height: 65,
                                                          ),
                                                        ),
                                                        Text(
                                                          currSelectedRashi
                                                                  ?.rashiName ??
                                                              '',
                                                          style: style.bold16,
                                                        ),
                                                        const Spacer(),
                                                        GestureDetector(
                                                          onTap: () =>
                                                              setState(() {
                                                            currSelectedRashi =
                                                                null;
                                                            isRashiSelected =
                                                                false;
                                                            context
                                                                .read<
                                                                    AstroPredictionBloc>()
                                                                .add(
                                                                    FetchAstroPrediction(
                                                                  zodiac:
                                                                      zodiac,
                                                                  date:
                                                                      selectedDate,
                                                                ));
                                                          }),
                                                          child: Text(
                                                            'Want to change rashi?',
                                                            style: style
                                                                .medium14
                                                                ?.copyWith(
                                                              color: theme
                                                                  .primaryColor,
                                                              decoration:
                                                                  TextDecoration
                                                                      .underline,
                                                              decorationColor: theme
                                                                  .primaryColor,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    Row(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        CustomSvgIcons(
                                                          icon:
                                                              currSelectedRashi
                                                                      ?.icon ??
                                                                  '',
                                                          height: 40,
                                                        ),
                                                        10.wGap,

                                                        Expanded(
                                                          child: PredictionText(
                                                            textExtractor:
                                                                (prediction) =>
                                                                    prediction
                                                                        .totalScoreText, // Example
                                                            style:
                                                                style.medium14,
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
                                                        Routes
                                                            .astroDetailsScreen,
                                                        extra: {
                                                          'zodiac':
                                                              (currSelectedRashi
                                                                          ?.rashiName ??
                                                                      '')
                                                                  .toUpperCase(),
                                                          'icon': (currSelectedRashi
                                                                  ?.icon ??
                                                              ''), // Pass the icon name here
                                                        },
                                                      ),
                                                      child: Container(
                                                        alignment:
                                                            Alignment.center,
                                                        width: double.maxFinite,
                                                        decoration: BoxDecoration(
                                                            color: Colors.white,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        12),
                                                            boxShadow: [
                                                              BoxShadow(
                                                                color: Colors
                                                                    .black
                                                                    .withOpacity(
                                                                        0.14),
                                                                blurRadius: 2,
                                                                spreadRadius: 2,
                                                                offset:
                                                                    const Offset(
                                                                        1, 3),
                                                              ),
                                                            ]),
                                                        padding:
                                                            const EdgeInsets
                                                                .all(15),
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
                                                  physics:
                                                      const NeverScrollableScrollPhysics(),
                                                  itemCount: rashiList.length,
                                                  gridDelegate:
                                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                                    crossAxisCount: 4,
                                                    crossAxisSpacing: 10,
                                                    mainAxisSpacing: 10,
                                                    childAspectRatio: 0.7,
                                                  ),
                                                  itemBuilder: (ctx, idx) =>
                                                      GestureDetector(
                                                    onTap: () {
                                                      setState(() {
                                                        currSelectedRashi =
                                                            rashiList[idx];
                                                        isRashiSelected = true;
                                                      });

                                                      context
                                                          .read<
                                                              AstroPredictionBloc>()
                                                          .add(
                                                            FetchAstroPrediction(
                                                              zodiac: (currSelectedRashi
                                                                          ?.rashiName ??
                                                                      '')
                                                                  .toUpperCase(), // Convert zodiac to uppercase
                                                              date:
                                                                  selectedDate, // Pass the desired date
                                                            ),
                                                          );

                                                      print(currSelectedRashi
                                                              ?.rashiName ??
                                                          '');

                                                      print((currSelectedRashi
                                                              ?.rashiName ??
                                                          ''));
                                                      print(selectedDate);
                                                      print("rashi selected");
                                                    },
                                                    child: BlocListener<
                                                        AstroPredictionBloc,
                                                        AstroPredictionState>(
                                                      listener:
                                                          (context, state) {
                                                        if (state
                                                            is AstroPredictionLoadedState) {
                                                          // Access and print the fetched response
                                                          final prediction =
                                                              state.prediction;
                                                          print(
                                                              "Fetched Prediction:");
                                                          print(
                                                              "Total Score Text: ${prediction.totalScoreText}");
                                                          print(
                                                              "Lucky Color: ${prediction.luckyColor}");
                                                          print(
                                                              "Lucky Numbers: ${prediction.luckyNumbers}");
                                                          print(
                                                              "Health Aspect: ${prediction.health.splitResponse}");
                                                          // Add other details to print as required
                                                        } else if (state
                                                            is AstroPredictionErrorState) {
                                                          print(
                                                              "Error fetching prediction: ${state.message}");
                                                        }
                                                      },
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: [
                                                          Container(
                                                            width: 85,
                                                            height: 85,
                                                            decoration:
                                                                BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          15),
                                                              color:
                                                                  Colors.white,
                                                              boxShadow: [
                                                                BoxShadow(
                                                                  color: Colors
                                                                      .black
                                                                      .withOpacity(
                                                                          0.14),
                                                                  blurRadius: 2,
                                                                  spreadRadius:
                                                                      2,
                                                                  offset:
                                                                      const Offset(
                                                                          1, 3),
                                                                ),
                                                              ],
                                                            ),
                                                            child:
                                                                CustomSvgIcons(
                                                              icon:
                                                                  rashiList[idx]
                                                                      .icon,
                                                              height: 40,
                                                            ),
                                                          ),
                                                          5.hGap,
                                                          Text(rashiList[idx]
                                                              .rashiName),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            10.hGap,
                                            Row(
                                              children: [
                                                Container(
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: theme
                                                            .primaryColor
                                                            .withOpacity(0.1),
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
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10),
                                                    ),
                                                    padding:
                                                        const EdgeInsets.all(
                                                            14),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Image.asset(
                                                              GifPath
                                                                  .chakraImage,
                                                              height: 25,
                                                              fit: BoxFit.cover,
                                                              width: 25,
                                                            ),
                                                            8.wGap,
                                                            Expanded(
                                                              child: Text(
                                                                'Spin the Bhagya chakra',
                                                                style: style
                                                                    .bold12,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        8.hGap,
                                                        Text(
                                                          '"Unlock Mudras & Coupons or reveal what the day holds for you with divine guidance & blessigns."',
                                                          style: style
                                                              .regular14lightGrey
                                                              ?.copyWith(
                                                            fontSize: 13,
                                                          ),
                                                        ),
                                                        12.hGap,
                                                        CommonElevatedButton(
                                                          label:
                                                              'Try your luck!',
                                                          width: 90,
                                                          height: 30,
                                                          labelTStyle: style
                                                              .medium12
                                                              ?.copyWith(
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
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10),
                                                    ),
                                                    padding:
                                                        const EdgeInsets.all(
                                                            14),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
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
                                                                style: style
                                                                    .bold12,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        8.hGap,
                                                        Text(
                                                          '"Choose a card or number to uncover the guidance, blessings, or insights the universe has for you"',
                                                          style: style
                                                              .regular14lightGrey
                                                              ?.copyWith(
                                                            fontSize: 13,
                                                          ),
                                                        ),
                                                        12.hGap,
                                                        CommonElevatedButton(
                                                          label:
                                                              'Try your luck!',
                                                          width: 90,
                                                          height: 30,
                                                          labelTStyle: style
                                                              .medium12
                                                              ?.copyWith(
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
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                              ),
                                              padding: const EdgeInsets.all(10),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  10.hGap,
                                                  Container(
                                                    width: double.maxFinite,
                                                    padding:
                                                        const EdgeInsets.all(
                                                            10),
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              14),
                                                      color: Colors.white,
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color: const Color(
                                                                  0xFF000000)
                                                              .withOpacity(
                                                                  0.14),
                                                          blurRadius: 3,
                                                          spreadRadius: 1,
                                                          offset: const Offset(
                                                              0, 5),
                                                        ),
                                                      ],
                                                    ),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            Text(
                                                              'Panchang',
                                                              style:
                                                                  style.bold16,
                                                            ),
                                                            const Icon(
                                                                CupertinoIcons
                                                                    .forward),
                                                          ],
                                                        ),
                                                        10.hGap,
                                                        PanchangText(
                                                          textExtractor:
                                                              (panchang) =>
                                                                  "${panchang.date}",
                                                          style: style.bold14,
                                                          defaultMessage: "",
                                                        ),
                                                        5.hGap,
                                                        PanchangText(
                                                          textExtractor:
                                                              (panchang) =>
                                                                  "${panchang.paksha}",
                                                          style: style.regular14
                                                              ?.copyWith(
                                                            color: theme
                                                                .primaryColor,
                                                          ),
                                                          defaultMessage: "",
                                                        ),
                                                        10.hGap,
                                                        Row(
                                                          children: [
                                                            Expanded(
                                                              child: Container(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .all(
                                                                        10),
                                                                decoration:
                                                                    BoxDecoration(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              14),
                                                                  color: Colors
                                                                      .white,
                                                                  border: Border
                                                                      .all(
                                                                    color: theme
                                                                        .disabledColor
                                                                        .withOpacity(
                                                                            0.3),
                                                                  ),
                                                                  gradient:
                                                                      LinearGradient(
                                                                    begin: Alignment
                                                                        .centerLeft,
                                                                    end: Alignment
                                                                        .center,
                                                                    colors: [
                                                                      const Color(
                                                                              0xFF63FF14)
                                                                          .withOpacity(
                                                                              0.1),
                                                                      Colors
                                                                          .white
                                                                          .withOpacity(
                                                                              0.3),
                                                                    ],
                                                                  ),
                                                                ),
                                                                child: Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Text(
                                                                      'Shubh Muhurat',
                                                                      style: style
                                                                          .bold14
                                                                          ?.copyWith(
                                                                        color: const Color(
                                                                            0xFF63FF14),
                                                                      ),
                                                                    ),
                                                                    7.hGap,
                                                                    PanchangText(
                                                                      textExtractor:
                                                                          (panchang) {
                                                                        final start =
                                                                            panchang.amritKaal?.start ??
                                                                                "";
                                                                        final end =
                                                                            panchang.amritKaal?.end ??
                                                                                "";
                                                                        return (start.isNotEmpty &&
                                                                                end.isNotEmpty)
                                                                            ? "$start $end"
                                                                            : start.isNotEmpty
                                                                                ? start
                                                                                : end;
                                                                      },
                                                                      style: style
                                                                          .regular14lightGrey,
                                                                      defaultMessage:
                                                                          "",
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                            10.wGap,
                                                            Expanded(
                                                              child: Container(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .all(
                                                                        10),
                                                                decoration:
                                                                    BoxDecoration(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              14),
                                                                  color: Colors
                                                                      .white,
                                                                  border: Border
                                                                      .all(
                                                                    color: theme
                                                                        .disabledColor
                                                                        .withOpacity(
                                                                            0.3),
                                                                  ),
                                                                  gradient:
                                                                      LinearGradient(
                                                                    begin: Alignment
                                                                        .centerLeft,
                                                                    end: Alignment
                                                                        .center,
                                                                    colors: [
                                                                      Colors.red
                                                                          .withOpacity(
                                                                              0.1),
                                                                      Colors
                                                                          .white
                                                                          .withOpacity(
                                                                              0.3),
                                                                    ],
                                                                  ),
                                                                ),
                                                                child: Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Text(
                                                                      'Rahu Kaal',
                                                                      style: style
                                                                          .bold14
                                                                          ?.copyWith(
                                                                        color: Colors
                                                                            .red,
                                                                      ),
                                                                    ),
                                                                    7.hGap,
                                                                    PanchangText(
                                                                      textExtractor:
                                                                          (panchang) =>
                                                                              "${panchang.rahuKaal}",
                                                                      style: style
                                                                          .regular14lightGrey,
                                                                      defaultMessage:
                                                                          "",
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  15.hGap,
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SingleChildScrollView(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            PanchangText(
                                              textExtractor: (panchang) =>
                                                  "${panchang.day}",
                                              style: style.bold16,
                                              defaultMessage: "",
                                            ),
                                            PanchangText(
                                              textExtractor: (panchang) =>
                                                  "${panchang.date}",
                                              style: style.regular14,
                                              defaultMessage: "",
                                            ),
                                            10.hGap,
                                            Container(
                                              width: double.maxFinite,
                                              padding: const EdgeInsets.all(12),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(14),
                                                color: Colors.white,
                                                boxShadow: [
                                                  BoxShadow(
                                                    color:
                                                        const Color(0xFF000000)
                                                            .withOpacity(0.14),
                                                    blurRadius: 3,
                                                    spreadRadius: 1,
                                                    offset: const Offset(0, 5),
                                                  ),
                                                ],
                                              ),
                                              child: Column(
                                                children: [
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          'Tithi',
                                                          style: style.bold14
                                                              ?.copyWith(
                                                            color: theme
                                                                .primaryColor,
                                                          ),
                                                        ),
                                                      ),
                                                      const Text('-'),
                                                      10.wGap,
                                                      Expanded(
                                                        child: PanchangText(
                                                          textExtractor:
                                                              (panchang) =>
                                                                  "${panchang.tithi}",
                                                          style: style
                                                              .regular14lightGrey,
                                                          defaultMessage: "",
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                  10.hGap,
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          'Nakshathra',
                                                          style: style.bold14
                                                              ?.copyWith(
                                                            color: theme
                                                                .primaryColor,
                                                          ),
                                                        ),
                                                      ),
                                                      const Text('-'),
                                                      10.wGap,
                                                      Expanded(
                                                          child: PanchangText(
                                                        textExtractor: (panchang) =>
                                                            "${panchang.nakshatra}",
                                                        style: style
                                                            .regular14lightGrey,
                                                        defaultMessage: "",
                                                      )),
                                                    ],
                                                  ),
                                                  10.hGap,
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          'Paksha',
                                                          style: style.bold14
                                                              ?.copyWith(
                                                            color: theme
                                                                .primaryColor,
                                                          ),
                                                        ),
                                                      ),
                                                      const Text('-'),
                                                      10.wGap,
                                                      Expanded(
                                                          child: PanchangText(
                                                        textExtractor: (panchang) =>
                                                            "${panchang.paksha}",
                                                        style: style
                                                            .regular14lightGrey,
                                                        defaultMessage: "",
                                                      )),
                                                    ],
                                                  ),
                                                  10.hGap,
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          'Karma',
                                                          style: style.bold14
                                                              ?.copyWith(
                                                            color: theme
                                                                .primaryColor,
                                                          ),
                                                        ),
                                                      ),
                                                      const Text('-'),
                                                      10.wGap,
                                                      Expanded(
                                                          child: PanchangText(
                                                        textExtractor: (panchang) =>
                                                            "${panchang.karma}",
                                                        style: style
                                                            .regular14lightGrey,
                                                        defaultMessage: "",
                                                      )),
                                                    ],
                                                  ),
                                                  10.hGap,
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          'Yoga',
                                                          style: style.bold14
                                                              ?.copyWith(
                                                            color: theme
                                                                .primaryColor,
                                                          ),
                                                        ),
                                                      ),
                                                      const Text('-'),
                                                      10.wGap,
                                                      Expanded(
                                                          child: PanchangText(
                                                        textExtractor:
                                                            (panchang) =>
                                                                "${panchang.yoga}",
                                                        style: style
                                                            .regular14lightGrey,
                                                        defaultMessage: "",
                                                      )),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                            10.hGap,
                                            Container(
                                              width: double.maxFinite,
                                              padding: const EdgeInsets.all(10),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(14),
                                                color: Colors.white,
                                                boxShadow: [
                                                  BoxShadow(
                                                    color:
                                                        const Color(0xFF000000)
                                                            .withOpacity(0.14),
                                                    blurRadius: 3,
                                                    spreadRadius: 1,
                                                    offset: const Offset(0, 5),
                                                  ),
                                                ],
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'Sun Position',
                                                    style: style.bold16,
                                                  ),
                                                  10.hGap,
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(10),
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        14),
                                                            color: Colors.white,
                                                            boxShadow: [
                                                              BoxShadow(
                                                                color: const Color(
                                                                        0xFF000000)
                                                                    .withOpacity(
                                                                        0.14),
                                                                blurRadius: 3,
                                                                spreadRadius: 1,
                                                                offset:
                                                                    const Offset(
                                                                        0, 5),
                                                              ),
                                                            ],
                                                          ),
                                                          child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Container(
                                                                decoration: BoxDecoration(
                                                                    boxShadow: [
                                                                      BoxShadow(
                                                                        color: const Color(0xFF000000)
                                                                            .withOpacity(0.14),
                                                                        blurRadius:
                                                                            3,
                                                                        spreadRadius:
                                                                            1,
                                                                        offset: const Offset(
                                                                            0,
                                                                            5),
                                                                      ),
                                                                    ],
                                                                    shape: BoxShape
                                                                        .circle),
                                                                child:
                                                                    CustomSvgIcons(
                                                                  icon: SvgIcons
                                                                      .sunriseIcon,
                                                                  height: 30,
                                                                ),
                                                              ),
                                                              7.hGap,
                                                              PanchangText(
                                                                textExtractor:
                                                                    (panchang) =>
                                                                        "${panchang.sunPosition.start}",
                                                                style: style
                                                                    .bold14,
                                                                defaultMessage:
                                                                    "",
                                                              )
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      10.wGap,
                                                      Expanded(
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(10),
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        14),
                                                            color: Colors.white,
                                                            boxShadow: [
                                                              BoxShadow(
                                                                color: const Color(
                                                                        0xFF000000)
                                                                    .withOpacity(
                                                                        0.14),
                                                                blurRadius: 3,
                                                                spreadRadius: 1,
                                                                offset:
                                                                    const Offset(
                                                                        0, 5),
                                                              ),
                                                            ],
                                                          ),
                                                          child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Container(
                                                                decoration: BoxDecoration(
                                                                    boxShadow: [
                                                                      BoxShadow(
                                                                        color: const Color(0xFF000000)
                                                                            .withOpacity(0.14),
                                                                        blurRadius:
                                                                            3,
                                                                        spreadRadius:
                                                                            1,
                                                                        offset: const Offset(
                                                                            0,
                                                                            5),
                                                                      ),
                                                                    ],
                                                                    shape: BoxShape
                                                                        .circle),
                                                                child:
                                                                    CustomSvgIcons(
                                                                  icon: SvgIcons
                                                                      .sunsetIcon,
                                                                  height: 30,
                                                                ),
                                                              ),
                                                              7.hGap,
                                                              PanchangText(
                                                                textExtractor:
                                                                    (panchang) =>
                                                                        "${panchang.sunPosition.end}",
                                                                style: style
                                                                    .bold14,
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
                                              ),
                                            ),
                                            10.hGap,
                                            Container(
                                              width: double.maxFinite,
                                              padding: const EdgeInsets.all(10),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(14),
                                                color: Colors.white,
                                                boxShadow: [
                                                  BoxShadow(
                                                    color:
                                                        const Color(0xFF000000)
                                                            .withOpacity(0.14),
                                                    blurRadius: 3,
                                                    spreadRadius: 1,
                                                    offset: const Offset(0, 5),
                                                  ),
                                                ],
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'Moon Position',
                                                    style: style.bold16,
                                                  ),
                                                  10.hGap,
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(10),
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        14),
                                                            color: Colors.white,
                                                            boxShadow: [
                                                              BoxShadow(
                                                                color: const Color(
                                                                        0xFF000000)
                                                                    .withOpacity(
                                                                        0.14),
                                                                blurRadius: 3,
                                                                spreadRadius: 1,
                                                                offset:
                                                                    const Offset(
                                                                        0, 5),
                                                              ),
                                                            ],
                                                          ),
                                                          child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Container(
                                                                decoration: BoxDecoration(
                                                                    boxShadow: [
                                                                      BoxShadow(
                                                                        color: const Color(0xFF000000)
                                                                            .withOpacity(0.14),
                                                                        blurRadius:
                                                                            3,
                                                                        spreadRadius:
                                                                            1,
                                                                        offset: const Offset(
                                                                            0,
                                                                            5),
                                                                      ),
                                                                    ],
                                                                    shape: BoxShape
                                                                        .circle),
                                                                child:
                                                                    CustomSvgIcons(
                                                                  icon: SvgIcons
                                                                      .moonriseIcon,
                                                                  height: 30,
                                                                ),
                                                              ),
                                                              7.hGap,
                                                              PanchangText(
                                                                textExtractor:
                                                                    (panchang) =>
                                                                        "${panchang.moonPosition.start}",
                                                                style: style
                                                                    .bold14,
                                                                defaultMessage:
                                                                    "",
                                                              )
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      10.wGap,
                                                      Expanded(
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(10),
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        14),
                                                            color: Colors.white,
                                                            boxShadow: [
                                                              BoxShadow(
                                                                color: const Color(
                                                                        0xFF000000)
                                                                    .withOpacity(
                                                                        0.14),
                                                                blurRadius: 3,
                                                                spreadRadius: 1,
                                                                offset:
                                                                    const Offset(
                                                                        0, 5),
                                                              ),
                                                            ],
                                                          ),
                                                          child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Container(
                                                                decoration: BoxDecoration(
                                                                    boxShadow: [
                                                                      BoxShadow(
                                                                        color: const Color(0xFF000000)
                                                                            .withOpacity(0.14),
                                                                        blurRadius:
                                                                            3,
                                                                        spreadRadius:
                                                                            1,
                                                                        offset: const Offset(
                                                                            0,
                                                                            5),
                                                                      ),
                                                                    ],
                                                                    shape: BoxShape
                                                                        .circle),
                                                                child:
                                                                    CustomSvgIcons(
                                                                  icon: SvgIcons
                                                                      .moonsetIcon,
                                                                  height: 30,
                                                                ),
                                                              ),
                                                              7.hGap,
                                                              PanchangText(
                                                                textExtractor:
                                                                    (panchang) =>
                                                                        "${panchang.moonPosition.end}",
                                                                style: style
                                                                    .bold14,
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
                                              ),
                                            ),
                                            10.hGap,
                                            Container(
                                              width: double.maxFinite,
                                              padding: const EdgeInsets.all(10),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(14),
                                                gradient: LinearGradient(
                                                  begin: Alignment.topCenter,
                                                  end: Alignment.bottomCenter,
                                                  colors: [
                                                    const Color(0xFF63FF14)
                                                        .withOpacity(0.2),
                                                    const Color(0xFFFFFFFF)
                                                        .withOpacity(0.2),
                                                  ],
                                                ),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color:
                                                        const Color(0xFF000000)
                                                            .withOpacity(0.14),
                                                    blurRadius: 3,
                                                    spreadRadius: 1,
                                                    offset: const Offset(0, 5),
                                                  ),
                                                ],
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'Auspicious Timing',
                                                    style: style.bold16,
                                                  ),
                                                  10.hGap,
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(10),
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        14),
                                                            color: Colors.white,
                                                          ),
                                                          child: Column(
                                                            children: [
                                                              Text(
                                                                'Amrith Kaal',
                                                                style: style
                                                                    .bold14,
                                                              ),
                                                              7.hGap,
                                                              PanchangText(
                                                                textExtractor:
                                                                    (panchang) =>
                                                                        "${panchang.amritKaal?.start}",
                                                                style: style
                                                                    .regular14lightGrey,
                                                                defaultMessage:
                                                                    "",
                                                              ),
                                                              4.hGap,
                                                              Text(
                                                                'To',
                                                                style: style
                                                                    .regular14lightGrey,
                                                              ),
                                                              4.hGap,
                                                              PanchangText(
                                                                textExtractor:
                                                                    (panchang) =>
                                                                        "${panchang.amritKaal?.end}",
                                                                style: style
                                                                    .regular14lightGrey,
                                                                defaultMessage:
                                                                    "",
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      10.wGap,
                                                      Expanded(
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(10),
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        14),
                                                            color: Colors.white,
                                                          ),
                                                          child: Column(
                                                            children: [
                                                              Text(
                                                                'Bhrama Muhurat',
                                                                style: style
                                                                    .bold14,
                                                              ),
                                                              7.hGap,
                                                              PanchangText(
                                                                textExtractor:
                                                                    (panchang) =>
                                                                        "${panchang.brahmaMuhurta}",
                                                                style: style
                                                                    .regular14lightGrey,
                                                                defaultMessage:
                                                                    "",
                                                              ),
                                                              4.hGap,
                                                              Text(
                                                                'To',
                                                                style: style
                                                                    .regular14lightGrey,
                                                              ),
                                                              4.hGap,
                                                              PanchangText(
                                                                textExtractor:
                                                                    (panchang) =>
                                                                        "${panchang.brahmaMuhurta}",
                                                                style: style
                                                                    .regular14lightGrey,
                                                                defaultMessage:
                                                                    "",
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                            10.hGap,
                                            Container(
                                              width: double.maxFinite,
                                              padding: const EdgeInsets.all(10),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(14),
                                                gradient: LinearGradient(
                                                  begin: Alignment.topCenter,
                                                  end: Alignment.bottomCenter,
                                                  colors: [
                                                    const Color(0xFFFF0D0D)
                                                        .withOpacity(0.2),
                                                    const Color(0xFFFFFFFF)
                                                        .withOpacity(0.2),
                                                  ],
                                                ),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color:
                                                        const Color(0xFF000000)
                                                            .withOpacity(0.14),
                                                    blurRadius: 3,
                                                    spreadRadius: 1,
                                                    offset: const Offset(0, 5),
                                                  ),
                                                ],
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'Inauspicious Timing',
                                                    style: style.bold16,
                                                  ),
                                                  10.hGap,
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(10),
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        14),
                                                            color: Colors.white,
                                                          ),
                                                          child: Column(
                                                            children: [
                                                              Text(
                                                                'Gulika Kaal',
                                                                style: style
                                                                    .bold14,
                                                              ),
                                                              7.hGap,
                                                              PanchangText(
                                                                textExtractor:
                                                                    (panchang) {
                                                                  final timeRange =
                                                                      panchang
                                                                          .gulikaKaal;
                                                                  if (timeRange
                                                                      .contains(
                                                                          " to ")) {
                                                                    final parts =
                                                                        timeRange
                                                                            .split(" to ");
                                                                    return "${parts[0]}\n     To \n${parts[1]}";
                                                                  }
                                                                  return timeRange; // Fallback if the expected format is not found
                                                                },
                                                                style: style
                                                                    .regular14lightGrey,
                                                                defaultMessage:
                                                                    "",
                                                              ),
                                                              ////break reponce with  /n
                                                              // 4.hGap,
                                                              // Text(
                                                              //   'To',
                                                              //   style: style
                                                              //       .regular14lightGrey,
                                                              // ),
                                                              // 4.hGap,
                                                              // PanchangText(
                                                              //   textExtractor: (panchang) => "${panchang.gulikaKaal}",
                                                              //   style: style
                                                              //       .regular14lightGrey,                                                        defaultMessage: "",
                                                              // ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      10.wGap,
                                                      Expanded(
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(10),
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        14),
                                                            color: Colors.white,
                                                          ),
                                                          child: Column(
                                                            children: [
                                                              Text(
                                                                'Rahu Kaal',
                                                                style: style
                                                                    .bold14,
                                                              ),
                                                              7.hGap,
                                                              PanchangText(
                                                                textExtractor:
                                                                    (panchang) {
                                                                  final timeRange =
                                                                      panchang
                                                                          .rahuKaal;
                                                                  if (timeRange
                                                                      .contains(
                                                                          " to ")) {
                                                                    final parts =
                                                                        timeRange
                                                                            .split(" to ");
                                                                    return "${parts[0]}\n     To \n${parts[1]}";
                                                                  }
                                                                  return timeRange; // Fallback if the expected format is not found
                                                                },
                                                                style: style
                                                                    .regular14lightGrey,
                                                                defaultMessage:
                                                                    "",
                                                              ),
                                                              // Text(
                                                              //   'To',
                                                              //   style: style
                                                              //       .regular14lightGrey,
                                                              // ),
                                                              // 4.hGap,
                                                              // PanchangText(
                                                              //   textExtractor: (panchang) => "${panchang.rahuKaal}",
                                                              //   style: style
                                                              //       .regular14lightGrey,                                                        defaultMessage: "",
                                                              // ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                            10.hGap,
                                          ],
                                        ),
                                      ),
                                      SingleChildScrollView(
                                        child: Column(
                                          children: [
                                            Container(
                                              height: size.height * 0.45,
                                              width: double.maxFinite,
                                              padding: const EdgeInsets.all(10),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(14),
                                                color: Colors.white,
                                                boxShadow: [
                                                  BoxShadow(
                                                    color:
                                                        const Color(0xFF000000)
                                                            .withOpacity(0.14),
                                                    blurRadius: 3,
                                                    spreadRadius: 1,
                                                    offset: const Offset(0, 5),
                                                  ),
                                                ],
                                              ),
                                              child: TableCalendar(
                                                firstDay: DateTime(2020),
                                                lastDay: DateTime(2030),
                                                focusedDay: _focusedDay,
                                                selectedDayPredicate: (day) =>
                                                    isSameDay(
                                                        _selectedDay, day),
                                                // onDaySelected:
                                                //     (selectedDay, focusedDay) {
                                                //   setState(() {
                                                //     _selectedDay = selectedDay;
                                                //     _focusedDay = focusedDay;
                                                //   });
                                                //
                                                //   String formattedDate =
                                                //       DateFormat('yyyy-MM-dd')
                                                //           .format(selectedDay);
                                                //
                                                //   // Print the formatted date
                                                //   print(
                                                //       "Fetching calendar date: $formattedDate");
                                                //
                                                //   // Trigger the event with the formatted date
                                                //   context
                                                //       .read<AstroCalendarBloc>()
                                                //       .add(
                                                //           FetchAstroCalendarEvent(
                                                //               formattedDate));
                                                // },



                                                onDaySelected: (selectedDay, focusedDay) {
                                                  setState(() {
                                                    _selectedDay = selectedDay;
                                                    _focusedDay = focusedDay;
                                                  });

                                                  // Format the selected date to "yyyy-MM-dd"
                                                  String formattedDate = DateFormat('yyyy-MM-dd').format(selectedDay);

                                                  // Print the formatted date
                                                  print("Fetching calendar date: $formattedDate");

                                                  // Trigger the event with the formatted date
                                                  context.read<AstroCalendarBloc>().add(FetchAstroCalendarEvent(formattedDate));

                                                },

                                                calendarStyle: CalendarStyle(
                                                  defaultTextStyle:
                                                      const TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 16),
                                                  weekendTextStyle:
                                                      const TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 16),
                                                  todayDecoration:
                                                      const BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: Colors.transparent,
                                                    // border: Border.all(
                                                    //     color: Colors.grey.shade400, width: 2),
                                                    image: DecorationImage(
                                                      fit: BoxFit.cover,
                                                      image: AssetImage(
                                                          GifPath.selectedDate),
                                                    ),
                                                  ),
                                                  selectedDecoration:
                                                      BoxDecoration(
                                                    color:
                                                        Colors.brown.shade100,
                                                    shape: BoxShape.circle,
                                                  ),
                                                  markersAlignment:
                                                      Alignment.bottomCenter,
                                                  markerDecoration:
                                                      const BoxDecoration(
                                                    color: Colors.red,
                                                    shape: BoxShape.circle,
                                                  ),
                                                ),
                                                daysOfWeekStyle:
                                                    const DaysOfWeekStyle(
                                                  weekendStyle: TextStyle(
                                                      color: Colors.black),
                                                  weekdayStyle: TextStyle(
                                                      color: Colors.black),
                                                ),
                                                headerStyle: const HeaderStyle(
                                                  formatButtonVisible: false,
                                                  titleCentered: true,
                                                  titleTextStyle: TextStyle(
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 20,
                                                  ),
                                                  leftChevronIcon: Icon(
                                                      Icons.chevron_left,
                                                      color: Colors.black),
                                                  rightChevronIcon: Icon(
                                                      Icons.chevron_right,
                                                      color: Colors.black),
                                                ),
                                                calendarBuilders:
                                                    CalendarBuilders(
                                                  markerBuilder:
                                                      (context, day, events) {
                                                    bool isMarked = _markedDays
                                                        .any((markedDay) =>
                                                            isSameDay(markedDay,
                                                                day));
                                                    if (isMarked) {
                                                      return Positioned(
                                                        bottom: 5,
                                                        child: Container(
                                                          width: 6,
                                                          height: 6,
                                                          decoration:
                                                              const BoxDecoration(
                                                            color: Colors.red,
                                                            shape:
                                                                BoxShape.circle,
                                                          ),
                                                        ),
                                                      );
                                                    }
                                                    return null; // No marker for unmarked days
                                                  },
                                                ),
                                              ),
                                            ),
                                            10.hGap,
                                            Container(
                                              width: double.maxFinite,
                                              padding: const EdgeInsets.all(10),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(14),
                                                color: Colors.white,
                                                boxShadow: [
                                                  BoxShadow(
                                                    color:
                                                        const Color(0xFF000000)
                                                            .withOpacity(0.14),
                                                    blurRadius: 3,
                                                    spreadRadius: 1,
                                                    offset: const Offset(0, 5),
                                                  ),
                                                ],
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Text(
                                                        'Panchang',
                                                        style: style.bold16,
                                                      ),
                                                      const Icon(CupertinoIcons
                                                          .forward),
                                                    ],
                                                  ),
                                                  10.hGap,
                                                  PanchangText(
                                                    textExtractor: (panchang) =>
                                                        "${panchang.date}",
                                                    style: style.bold14,
                                                    defaultMessage: "",
                                                  ),
                                                  5.hGap,
                                                  PanchangText(
                                                    textExtractor: (panchang) =>
                                                        "${panchang.paksha}",
                                                    style: style.regular14
                                                        ?.copyWith(
                                                      color: theme.primaryColor,
                                                    ),
                                                    defaultMessage: "",
                                                  ),
                                                  10.hGap,
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(10),
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        14),
                                                            color: Colors.white,
                                                            border: Border.all(
                                                              color: theme
                                                                  .disabledColor
                                                                  .withOpacity(
                                                                      0.3),
                                                            ),
                                                            gradient:
                                                                LinearGradient(
                                                              begin: Alignment
                                                                  .centerLeft,
                                                              end: Alignment
                                                                  .center,
                                                              colors: [
                                                                const Color(
                                                                        0xFF63FF14)
                                                                    .withOpacity(
                                                                        0.1),
                                                                Colors.white
                                                                    .withOpacity(
                                                                        0.3),
                                                              ],
                                                            ),
                                                          ),
                                                          child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Text(
                                                                'Shubh Muhurat',
                                                                style: style
                                                                    .bold14
                                                                    ?.copyWith(
                                                                  color: const Color(
                                                                      0xFF63FF14),
                                                                ),
                                                              ),
                                                              7.hGap,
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
                                                                  return (start
                                                                              .isNotEmpty &&
                                                                          end.isNotEmpty)
                                                                      ? "$start $end"
                                                                      : start.isNotEmpty
                                                                          ? start
                                                                          : end;
                                                                },
                                                                style: style
                                                                    .regular14lightGrey,
                                                                defaultMessage:
                                                                    "",
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      10.wGap,
                                                      Expanded(
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(10),
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        14),
                                                            color: Colors.white,
                                                            border: Border.all(
                                                              color: theme
                                                                  .disabledColor
                                                                  .withOpacity(
                                                                      0.3),
                                                            ),
                                                            gradient:
                                                                LinearGradient(
                                                              begin: Alignment
                                                                  .centerLeft,
                                                              end: Alignment
                                                                  .center,
                                                              colors: [
                                                                Colors.red
                                                                    .withOpacity(
                                                                        0.1),
                                                                Colors.white
                                                                    .withOpacity(
                                                                        0.3),
                                                              ],
                                                            ),
                                                          ),
                                                          child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Text(
                                                                'Rahu Kaal',
                                                                style: style
                                                                    .bold14
                                                                    ?.copyWith(
                                                                  color: Colors
                                                                      .red,
                                                                ),
                                                              ),
                                                              7.hGap,
                                                              PanchangText(
                                                                textExtractor:
                                                                    (panchang) =>
                                                                        "${panchang.rahuKaal}",
                                                                style: style
                                                                    .regular14lightGrey,
                                                                defaultMessage:
                                                                    "",
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                            10.hGap,
                                            Row(
                                              children: [
                                                Container(
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: theme
                                                            .primaryColor
                                                            .withOpacity(0.1),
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
                                                  'Events',
                                                  style: style.bold16,
                                                ),
                                              ],
                                            ),
                                            //                                                         ),
                                            SizedBox(
                                              width: double.infinity,
                                              child: Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Container(
                                                    width: 50,
                                                    height: 80,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10),
                                                      color: Colors.white,
                                                    ),
                                                    alignment: Alignment.center,
                                                    child: Column(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center, // Center the content horizontally
                                                      children: [
                                                        // Day (26)
                                                        Container(
                                                          height: 20,
                                                          child: CalendarText(
                                                            textExtractor:
                                                                (content) {
                                                              DateTime date =
                                                                  DateTime.parse(
                                                                      content
                                                                          .date);
                                                              return DateFormat(
                                                                      'd')
                                                                  .format(
                                                                      date); // Extract and display day
                                                            },
                                                            style: TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                fontSize: 20),
                                                            defaultMessage: "",
                                                          ),
                                                        ),
                                                        SizedBox(
                                                            height:
                                                                10), // Add spacing between day and month

                                                        // Month (Dec)
                                                        Container(
                                                          height: 20,
                                                          child: CalendarText(
                                                            textExtractor:
                                                                (content) {
                                                              DateTime date =
                                                                  DateTime.parse(
                                                                      content
                                                                          .date);
                                                              return DateFormat(
                                                                      'MMM')
                                                                  .format(
                                                                      date); // Extract and display month abbreviation
                                                            },
                                                            style: TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                fontSize: 20),
                                                            defaultMessage: "",
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),

                                                  SizedBox(
                                                      width:
                                                          5), // This replaces `5.wGap` for spacing.
                                                  Expanded(
                                                    // Use Expanded to make this container take up the remaining space
                                                    child: Container(
                                                      height: 100,
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(14),
                                                        color: Colors.white,
                                                      ),
                                                      padding:
                                                          const EdgeInsets.all(
                                                              10),
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          // Event Name
                                                          Container(
                                                            height: 20,
                                                            child: CalendarText(
                                                              textExtractor:
                                                                  (content) =>
                                                                      "${content.eventName}",
                                                              style: TextStyle(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontSize: 16),
                                                              defaultMessage:
                                                                  "",
                                                            ),
                                                          ),
                                                          SizedBox(
                                                              height:
                                                                  10), // This replaces `10.hGap`
                                                          // Event Description
                                                          Expanded(
                                                            child: CalendarText(
                                                              textExtractor:
                                                                  (content) =>
                                                                      "${content.description}",
                                                              defaultMessage:
                                                                  "",
                                                              style: TextStyle(
                                                                  fontSize:
                                                                      14), // Adjust font size as needed
                                                            ),
                                                          ),

                                                          SizedBox(
                                                              height:
                                                                  10), // This replaces `10.hGap`
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),

                                            10.hGap,
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            });
          });
        }));
  }
}

//
// class PredictionText extends StatelessWidget {
//   final String Function(AstroPrediction prediction) textExtractor;
//   final TextStyle? style;
//   final String defaultMessage;
//   final Widget? loadingWidget;
//
//   const PredictionText({
//     Key? key,
//     required this.textExtractor,
//     this.style,
//     this.defaultMessage = 'Select a Rashi to view predictions.',
//     this.loadingWidget, required Color Function(dynamic prediction) colorExtractor,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<AstroPredictionBloc, AstroPredictionState>(
//       listener: (context, state) {
//         if (state is AstroPredictionErrorState) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text(state.message)),
//           );
//         }
//       },
//       builder: (context, state) {
//         if (state is AstroPredictionLoadedState) {
//           return Text(
//             textExtractor(state.prediction),
//             style: style,
//           );
//         } else if (state is AstroPredictionLoadingState) {
//           return loadingWidget ?? CircularProgressIndicator();
//         } else if (state is AstroPredictionErrorState) {
//           return Text(
//             'Error: ${state.message}',
//             style: style?.copyWith(color: Colors.red),
//           );
//         } else {
//           return Text(
//             defaultMessage,
//             style: style,
//           );
//         }
//       },
//     );
//   }
// }
class PredictionText extends StatelessWidget {
  final String Function(AstroPrediction prediction) textExtractor;
  final Color Function(AstroPrediction prediction)? colorExtractor;
  final TextStyle? style;
  final String defaultMessage;
  final Widget? loadingWidget;

  const PredictionText({
    Key? key,
    required this.textExtractor,
    this.colorExtractor,
    this.style,
    this.defaultMessage = 'Select a Rashi to view predictions.',
    this.loadingWidget,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AstroPredictionBloc, AstroPredictionState>(
      listener: (context, state) {
        if (state is AstroPredictionErrorState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      builder: (context, state) {
        if (state is AstroPredictionLoadedState) {
          final prediction = state.prediction;
          return Text(
            textExtractor(prediction),
            style: style?.copyWith(
              color:
                  colorExtractor != null ? colorExtractor!(prediction) : null,
            ),
          );
        } else if (state is AstroPredictionLoadingState) {
          return loadingWidget ?? CircularProgressIndicator();
        } else if (state is AstroPredictionErrorState) {
          return Text(
            'Error: ${state.message}',
            style: style?.copyWith(color: Colors.red),
          );
        } else {
          return Text(
            defaultMessage,
            style: style,
          );
        }
      },
    );
  }
}

class PanchangText extends StatelessWidget {
  final String Function(AstroPanchang panchang) textExtractor;
  final TextStyle? style;
  final String defaultMessage;

  const PanchangText({
    Key? key,
    required this.textExtractor,
    this.style,
    this.defaultMessage = 'No Panchang data available.',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AstroPanchangBloc, AstroPanchangState>(
      builder: (context, state) {
        if (state is AstroPanchangLoadedState) {
          final panchang = state.panchang;
          return Text(
            textExtractor(panchang),
            style: style,
          );
        } else if (state is AstroPanchangErrorState) {
          return Text(
            'Error: ${state.message}',
            style: style?.copyWith(color: Colors.red),
          );
        } else {
          return Text(
            defaultMessage,
            style: style,
          );
        }
      },
    );
  }
}

//
//
// class CalendarText extends StatelessWidget {
//   final String Function(EventContent content) textExtractor;
//   final TextStyle? style;
//   final String defaultMessage;
//
//   const CalendarText({
//     Key? key,
//     required this.textExtractor,
//     this.style,
//     this.defaultMessage = 'No calendar events available.',
//     this.
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<AstroCalendarBloc, AstroCalendarState>(
//       builder: (context, state) {
//         if (state is AstroCalendarLoadedState) {
//           final contentList = state.calendar.content;
//           return ListView.builder(
//             itemCount: contentList.length,
//             itemBuilder: (context, index) {
//               return Text(
//                 textExtractor(contentList[index]),
//                 style: style,
//               );
//             },
//           );
//         } else if (state is AstroCalendarErrorState) {
//           return Text(
//             'Error: ${state.message}',
//             style: style?.copyWith(color: Colors.red),
//           );
//         } else {
//           return Text(
//             defaultMessage,
//             style: style,
//           );
//         }
//       },
//     );
//   }
// }
//
// class CalendarText extends StatelessWidget {
//   final String Function(EventContent content) textExtractor;
//   final TextStyle? style;
//   final String defaultMessage;
//
//   const CalendarText({
//     Key? key,
//     required this.textExtractor,
//     this.style,
//     this.defaultMessage = 'No calendar events available.',
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<AstroCalendarBloc, AstroCalendarState>(
//       builder: (context, state) {
//         if (state is AstroCalendarLoadedState) {
//           final contentList = state.calendar.content;
//           return ListView.builder(
//             itemCount: contentList.length,
//             itemBuilder: (context, index) {
//               return Text(
//                 textExtractor(contentList[index]),
//                 style: style,
//                 softWrap: true,  // Ensures text wraps to the next line
//               );
//             },
//           );
//         } else if (state is AstroCalendarErrorState) {
//           return Text(
//             'Error: ${state.message}',
//             style: style?.copyWith(color: Colors.red),
//             softWrap: true,  // Ensures error message wraps to the next line
//           );
//         } else {
//           return Text(
//             defaultMessage,
//             style: style,
//             softWrap: true,  // Ensures default message wraps to the next line
//           );
//         }
//       },
//     );
//   }
// }
//
class CalendarText extends StatelessWidget {
  final String Function(EventContent content) textExtractor;
  final TextStyle? style;
  final String defaultMessage;

  const CalendarText({
    Key? key,
    required this.textExtractor,
    this.style,
    this.defaultMessage = 'No calendar events available.',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AstroCalendarBloc, AstroCalendarState>(
      builder: (context, state) {
        if (state is AstroCalendarLoadedState) {
          final contentList = state.calendar.content;

          // Ensure contentList is not empty and eventName is available
          if (contentList.isEmpty || contentList.every((content) => content.eventName == null || content.eventName!.isEmpty)) {
            return Text(
              'No events for selected date',
              style: style,
              softWrap: true,
            );
          }

          return ListView.builder(
            itemCount: contentList.length,
            itemBuilder: (context, index) {
              return Text(
                textExtractor(contentList[index]),
                style: style,
                softWrap: true,
              );
            },
          );
        } else if (state is AstroCalendarErrorState) {
          return Text(
            'Error: ${state.message}',
            style: style?.copyWith(color: Colors.red),
            softWrap: true,
          );
        } else {
          return Text(
            defaultMessage,
            style: style,
            softWrap: true,
          );
        }
      },
    );
  }
}
