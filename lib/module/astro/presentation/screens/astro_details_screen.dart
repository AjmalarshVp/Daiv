import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/astro/data/models/astro_details_model.dart';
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

import '../../../../core/network/network_service.dart';
import '../../data/models/astro_prediction_model.dart';
import '../../domain/astro_prediction_repository_impl.dart';
import 'astro_landing_screen.dart';
import 'bloc/astro_prediction_bloc.dart';
import 'bloc/astro_prediction_event.dart';
import 'bloc/astro_prediction_state.dart';

class AstroDetailsScreen extends StatefulWidget {
  final String zodiac;
  final String icon; // Add icon parameter

  const AstroDetailsScreen({
    Key? key,
    required this.zodiac,
    required this.icon, // Ensure it's required or optional as needed
  }) : super(key: key);

  @override
  State<AstroDetailsScreen> createState() => _AstroDetailsScreenState();
}

class _AstroDetailsScreenState extends State<AstroDetailsScreen>
    with SingleTickerProviderStateMixin {
  late String selectedDate;

  late final TabController _tabController;
  late AstroPredictionBloc _astroBloc;

  int currentTabIndex = 1; // Default to "Today"

  AstroPrediction? currentPrediction;

  final tabs = ['Yesterday', 'Today', 'Tomorrow'];

  List<AstroDetailsModel> astroDetails = [
    AstroDetailsModel(name: 'Health', value: 68, image: GifPath.health),
    AstroDetailsModel(name: 'Money', value: 72, image: GifPath.moneyIcon),
    AstroDetailsModel(name: 'Love', value: 32, image: GifPath.loveIcon),
    AstroDetailsModel(name: 'Career', value: 59, image: GifPath.careerIcon),
  ];

  AstroDetailsModel? currAstroDetail;
  int selectedAstro = 0;

  @override
  void initState() {
    super.initState();
    selectedDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
    _tabController = TabController(length: 3, vsync: this, initialIndex: 1);

    currAstroDetail = astroDetails.first;
    _astroBloc = AstroPredictionBloc(
      AstroPredictionRepositoryImpl(NetworkService()),
    );

    // Add listener to TabController
    _tabController.addListener(_onTabChanged);

    // Dispatch initial event for "Today"
    _fetchPredictionForTab(1); // Default to "Today"
  }

  void _onTabChanged() {
    if (!_tabController.indexIsChanging) {
      _fetchPredictionForTab(_tabController.index);
    }
  }

  void _fetchPredictionForTab(int tabIndex) {
    String selectedDate;
    switch (tabIndex) {
      case 0: // Yesterday
        selectedDate = DateFormat('dd/MM/yyyy').format(
          DateTime.now().subtract(Duration(days: 1)),
        );
        break;
      case 1: // Today
        selectedDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
        break;
      case 2: // Tomorrow
        selectedDate = DateFormat('dd/MM/yyyy').format(
          DateTime.now().add(Duration(days: 1)),
        );
        break;
      default:
        selectedDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
    }
    _astroBloc.add(FetchAstroPrediction(
      zodiac: widget.zodiac,
      date: selectedDate,
    ));

    setState(() {
      currentTabIndex = tabIndex;
    });
  }

  @override
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);

    return BlocProvider(
      create: (context) => _astroBloc,
      child: BlocConsumer<AstroPredictionBloc, AstroPredictionState>(
        listener: (context, state) {
          if (state is AstroPredictionErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        builder: (context, state) {
          if (state is AstroPredictionLoadingState) {
            return Center(child: CircularProgressIndicator());
          } else if (state is AstroPredictionLoadedState) {
            // Update astroDetails with new state data

            return CustomScaffold(
                appBar: CustomAppBar(
                  title: 'Astro Details',
                  action: [
                    CustomSvgIcons(icon: SvgIcons.searchIcon),
                    15.wGap,
                    CustomSvgIcons(icon: SvgIcons.notificationIcon),
                    15.wGap,
                  ],
                ),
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
                                dividerColor:
                                    const Color(0xffF7F7F7).withOpacity(0.02),
                                labelColor: theme.primaryColor,
                                labelStyle: theme
                                    .extension<TextStyleThemeExtension>()!
                                    .bold14,
                                unselectedLabelStyle: theme
                                    .extension<TextStyleThemeExtension>()!
                                    .bold14
                                    ?.copyWith(color: const Color(0xFF8D8E9F)),
                                unselectedLabelColor: theme
                                    .extension<BottomNavigationBarThemeData>()
                                    ?.unselectedItemColor,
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
                                onTap: (index) {
                                  _fetchPredictionForTab(
                                      index); // Ensure this is invoked
                                },
                                tabs: List.generate(
                                  tabs.length,
                                  (index) => Tab(text: tabs[index]),
                                ),
                              ),
                            ),
                            Expanded(
                              child: TabBarView(
                                controller: _tabController,
                                children: [
                                  Column(
                                    children: [
                                      10.hGap,
                                      Container(
                                        width: double.maxFinite,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(14),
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
                                                  widget.zodiac,
                                                  style: style.bold16,
                                                ),
                                                const Spacer(),
                                                Text(
                                                  'Want to change rashi?',
                                                  style:
                                                      style.medium14?.copyWith(
                                                    color: theme.primaryColor,
                                                    decoration: TextDecoration
                                                        .underline,
                                                    decorationColor:
                                                        theme.primaryColor,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                CustomSvgIcons(
                                                  icon: widget.icon,
                                                  // icon: SvgIcons.leoIcon,
                                                  height: 40,
                                                ),
                                                10.wGap,
                                                Expanded(
                                                  child: PredictionText(
                                                    textExtractor:
                                                        (prediction) =>
                                                            prediction
                                                                .totalScoreText,
                                                    style: style.medium14,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            10.hGap,
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Container(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            10),
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              13),
                                                      gradient: LinearGradient(
                                                        colors: [
                                                          const Color(
                                                                  0xFF63FF14)
                                                              .withOpacity(0.1),
                                                          Colors.white
                                                              .withOpacity(0.1),
                                                        ],
                                                      ),
                                                      border: Border.all(
                                                        color: theme
                                                            .disabledColor
                                                            .withOpacity(0.3),
                                                      ),
                                                    ),
                                                    child: Column(
                                                      children: [
                                                        const Text(
                                                            'Lucky Color'),

                                                        PredictionText(
                                                          textExtractor:
                                                              (prediction) =>
                                                                  prediction
                                                                      .luckyColor, // For displaying the text
                                                          colorExtractor: (prediction) =>
                                                              Color(int.parse(prediction
                                                                  .luckyColorCode
                                                                  .replaceFirst(
                                                                      '#',
                                                                      '0xFF'))), // Extract color from color code
                                                          style: style.bold14,
                                                        ),

                                                        // Text(
                                                        //   'GREEN',
                                                        //   style: style.bold14?.copyWith(
                                                        //     color:
                                                        //         const Color(0xFF9BB345),
                                                        //   ),
                                                        // ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                5.wGap,
                                                Expanded(
                                                  child: Container(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            10),
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              13),
                                                      gradient: LinearGradient(
                                                        colors: [
                                                          const Color(
                                                                  0xFF63FF14)
                                                              .withOpacity(0.1),
                                                          Colors.white
                                                              .withOpacity(0.1),
                                                        ],
                                                      ),
                                                      border: Border.all(
                                                        color: theme
                                                            .disabledColor
                                                            .withOpacity(0.3),
                                                      ),
                                                    ),
                                                    child: Column(
                                                      children: [
                                                        const Text(
                                                          'Lucky Number',
                                                          textAlign:
                                                              TextAlign.center,
                                                        ),
                                                        PredictionText(
                                                          textExtractor:
                                                              (prediction) =>
                                                                  prediction
                                                                      .luckyNumbers
                                                                      .join(
                                                                          ', '),
                                                          style: style.bold18,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                5.wGap,
                                                Expanded(
                                                  child: Container(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            10),
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              13),
                                                      gradient: LinearGradient(
                                                        colors: [
                                                          const Color(
                                                                  0xFF63FF14)
                                                              .withOpacity(0.1),
                                                          Colors.white
                                                              .withOpacity(0.1),
                                                        ],
                                                      ),
                                                      border: Border.all(
                                                        color: theme
                                                            .disabledColor
                                                            .withOpacity(0.3),
                                                      ),
                                                    ),
                                                    child: Column(
                                                      children: [
                                                        const Text('Lucky Gem'),
                                                        PredictionText(
                                                          textExtractor:
                                                              (prediction) =>
                                                                  prediction
                                                                      .luckyGem, // For displaying the text
                                                          colorExtractor: (prediction) =>
                                                              Color(int.parse(prediction
                                                                  .luckyGemColorCode
                                                                  .replaceFirst(
                                                                      '#',
                                                                      '0xFF'))),
                                                          style: style.bold14,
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
                                      Expanded(
                                        child: Container(
                                          padding: const EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(14),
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
                                          child: Column(
                                            children: [
                                              BlocBuilder<AstroPredictionBloc,
                                                  AstroPredictionState>(
                                                builder: (context, state) {
                                                  if (state
                                                      is AstroPredictionLoadedState) {
                                                    final prediction = state
                                                        .prediction; // Extract the prediction data

                                                    // Dynamically create astroDetails based on prediction
                                                    final astroDetails = [
                                                      AstroDetailsModel(
                                                          name: 'Health',
                                                          value: prediction
                                                              .health.score
                                                              .toDouble(),
                                                          image:
                                                              GifPath.health),
                                                      AstroDetailsModel(
                                                          name: 'Money',
                                                          value: prediction
                                                              .money.score
                                                              .toDouble(),
                                                          image: GifPath
                                                              .moneyIcon),
                                                      AstroDetailsModel(
                                                          name: 'Love',
                                                          value: prediction
                                                              .love.score
                                                              .toDouble(),
                                                          image:
                                                              GifPath.loveIcon),
                                                      AstroDetailsModel(
                                                          name: 'Career',
                                                          value: prediction
                                                              .career.score
                                                              .toDouble(),
                                                          image: GifPath
                                                              .careerIcon),
                                                    ];

                                                    return Row(
                                                      children: List.generate(
                                                        astroDetails.length,
                                                        (idx) => Expanded(
                                                          child:
                                                              GestureDetector(
                                                            onTap: () {
                                                              // Update selected details
                                                              setState(() {
                                                                currAstroDetail =
                                                                    astroDetails[
                                                                        idx];
                                                                selectedAstro =
                                                                    idx;
                                                              });
                                                            },
                                                            child: Column(
                                                              children: [
                                                                Container(
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            10),
                                                                    color: Colors
                                                                        .white,
                                                                    boxShadow: [
                                                                      BoxShadow(
                                                                        color: Colors
                                                                            .black
                                                                            .withOpacity(0.1),
                                                                        blurRadius:
                                                                            10,
                                                                        spreadRadius:
                                                                            2,
                                                                        offset: const Offset(
                                                                            0,
                                                                            4),
                                                                      ),
                                                                    ],
                                                                    border: idx ==
                                                                            selectedAstro
                                                                        ? Border
                                                                            .all(
                                                                            color:
                                                                                Colors.yellow,
                                                                            width:
                                                                                2,
                                                                          )
                                                                        : null,
                                                                  ),
                                                                  padding:
                                                                      const EdgeInsets
                                                                          .all(
                                                                          10),
                                                                  child: Stack(
                                                                    alignment:
                                                                        Alignment
                                                                            .center,
                                                                    children: [
                                                                      Padding(
                                                                        padding: const EdgeInsets
                                                                            .all(
                                                                            9),
                                                                        child:
                                                                            CircularProgressIndicator(
                                                                          value:
                                                                              astroDetails[idx].value / 100.0, // Convert to a valid double
                                                                          strokeWidth:
                                                                              6,
                                                                          backgroundColor: Colors
                                                                              .grey
                                                                              .shade200,
                                                                          color:
                                                                              const Color(0xFFF2CF66),
                                                                          strokeCap:
                                                                              StrokeCap.round,
                                                                        ),
                                                                      ),
                                                                      Text(
                                                                        "${astroDetails[idx].value.toInt()}%",
                                                                        style: style
                                                                            .bold14,
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                                5.hGap,
                                                                Text(
                                                                    astroDetails[
                                                                            idx]
                                                                        .name),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    );
                                                  } else if (state
                                                      is AstroPredictionLoadingState) {
                                                    return Center(
                                                        child:
                                                            CircularProgressIndicator());
                                                  } else if (state
                                                      is AstroPredictionErrorState) {
                                                    return Center(
                                                        child: Text(
                                                            'Error: ${state.message}',
                                                            style: style
                                                                .medium14));
                                                  } else {
                                                    return Center(
                                                        child: Text(
                                                            'Select a Rashi to view predictions.',
                                                            style: style
                                                                .medium14));
                                                  }
                                                },
                                              ),
                                              15.hGap,
                                              Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              15),
                                                      border: Border.all(
                                                        color:
                                                            theme.disabledColor,
                                                      ),
                                                    ),
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                      vertical: 10,
                                                      horizontal: 15,
                                                    ),
                                                    child: Column(
                                                      children: [
                                                        Text(
                                                            '${currAstroDetail?.name}'),
                                                        10.hGap,
                                                        Image.asset(
                                                            currAstroDetail
                                                                    ?.image ??
                                                                ''),
                                                      ],
                                                    ),
                                                  ),
                                                  10.wGap,
                                                  Expanded(
                                                    child: PredictionText(
                                                      textExtractor:
                                                          (prediction) {
                                                        // Dynamically select the field based on the `name` value
                                                        switch (currAstroDetail
                                                            ?.name
                                                            .toLowerCase()) {
                                                          case 'health':
                                                            return prediction
                                                                .health
                                                                .splitResponse;
                                                          case 'money':
                                                            return prediction
                                                                .money
                                                                .splitResponse;
                                                          case 'love':
                                                            return prediction
                                                                .love
                                                                .splitResponse;
                                                          case 'career':
                                                            return prediction
                                                                .career
                                                                .splitResponse;
                                                          default:
                                                            return 'No prediction available for ${currAstroDetail?.name}.';
                                                        }
                                                      },
                                                      style: style.medium14,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              15.hGap,
                                              Expanded(
                                                child: CommonElevatedButton(
                                                  label: 'S',
                                                  bgColor: Colors.white,
                                                  shadow: true,
                                                  buttonWidget: const Padding(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 15),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Text(
                                                          'See remedies',
                                                        ),
                                                        Icon(CupertinoIcons
                                                            .forward),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    children: [
                                      10.hGap,
                                      Container(
                                        width: double.maxFinite,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(14),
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
                                                  widget.zodiac,
                                                  style: style.bold16,
                                                ),
                                                const Spacer(),
                                                GestureDetector(
                                                  onTap: () => context.pop(),
                                                  child: Text(
                                                    'Want to change rashi?',
                                                    style: style.medium14
                                                        ?.copyWith(
                                                      color: theme.primaryColor,
                                                      decoration: TextDecoration
                                                          .underline,
                                                      decorationColor:
                                                          theme.primaryColor,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                CustomSvgIcons(
                                                  icon: widget.icon,
                                                  height: 40,
                                                ),
                                                10.wGap,
                                                Expanded(
                                                  child: Expanded(
                                                    child: PredictionText(
                                                      textExtractor:
                                                          (prediction) =>
                                                              prediction
                                                                  .totalScoreText,
                                                      style: style.medium14,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            10.hGap,
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Container(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            10),
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              13),
                                                      gradient: LinearGradient(
                                                        colors: [
                                                          const Color(
                                                                  0xFF63FF14)
                                                              .withOpacity(0.1),
                                                          Colors.white
                                                              .withOpacity(0.1),
                                                        ],
                                                      ),
                                                      border: Border.all(
                                                        color: theme
                                                            .disabledColor
                                                            .withOpacity(0.3),
                                                      ),
                                                    ),
                                                    child: Column(
                                                      children: [
                                                        const Text(
                                                            'Lucky Color'),
                                                        PredictionText(
                                                          textExtractor:
                                                              (prediction) =>
                                                                  prediction
                                                                      .luckyColor, // For displaying the text
                                                          colorExtractor: (prediction) =>
                                                              Color(int.parse(prediction
                                                                  .luckyColorCode
                                                                  .replaceFirst(
                                                                      '#',
                                                                      '0xFF'))), // Extract color from color code
                                                          style: style.bold14,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                5.wGap,
                                                Expanded(
                                                  child: Container(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            10),
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              13),
                                                      gradient: LinearGradient(
                                                        colors: [
                                                          const Color(
                                                                  0xFF63FF14)
                                                              .withOpacity(0.1),
                                                          Colors.white
                                                              .withOpacity(0.1),
                                                        ],
                                                      ),
                                                      border: Border.all(
                                                        color: theme
                                                            .disabledColor
                                                            .withOpacity(0.3),
                                                      ),
                                                    ),
                                                    child: Column(
                                                      children: [
                                                        const Text(
                                                          'Lucky Number',
                                                          textAlign:
                                                              TextAlign.center,
                                                        ),
                                                        PredictionText(
                                                          textExtractor:
                                                              (prediction) =>
                                                                  prediction
                                                                      .luckyNumbers
                                                                      .join(
                                                                          ', '),
                                                          style: style.bold18,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                5.wGap,
                                                Expanded(
                                                  child: Container(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            10),
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              13),
                                                      gradient: LinearGradient(
                                                        colors: [
                                                          const Color(
                                                                  0xFF63FF14)
                                                              .withOpacity(0.1),
                                                          Colors.white
                                                              .withOpacity(0.1),
                                                        ],
                                                      ),
                                                      border: Border.all(
                                                        color: theme
                                                            .disabledColor
                                                            .withOpacity(0.3),
                                                      ),
                                                    ),
                                                    child: Column(
                                                      children: [
                                                        const Text('Lucky Gem'),
                                                        PredictionText(
                                                          textExtractor:
                                                              (prediction) =>
                                                                  prediction
                                                                      .luckyGem, // For displaying the text
                                                          colorExtractor: (prediction) =>
                                                              Color(int.parse(prediction
                                                                  .luckyGemColorCode
                                                                  .replaceFirst(
                                                                      '#',
                                                                      '0xFF'))),
                                                          style: style.bold14,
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
                                      Expanded(
                                        child: Container(
                                          padding: const EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(14),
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
                                          child: Column(
                                            children: [
                                              BlocBuilder<AstroPredictionBloc,
                                                  AstroPredictionState>(
                                                builder: (context, state) {
                                                  if (state
                                                      is AstroPredictionLoadedState) {
                                                    final prediction = state
                                                        .prediction; // Extract the prediction data

                                                    // Dynamically create astroDetails based on prediction
                                                    final astroDetails = [
                                                      AstroDetailsModel(
                                                          name: 'Health',
                                                          value: prediction
                                                              .health.score
                                                              .toDouble(),
                                                          image:
                                                              GifPath.health),
                                                      AstroDetailsModel(
                                                          name: 'Money',
                                                          value: prediction
                                                              .money.score
                                                              .toDouble(),
                                                          image: GifPath
                                                              .moneyIcon),
                                                      AstroDetailsModel(
                                                          name: 'Love',
                                                          value: prediction
                                                              .love.score
                                                              .toDouble(),
                                                          image:
                                                              GifPath.loveIcon),
                                                      AstroDetailsModel(
                                                          name: 'Career',
                                                          value: prediction
                                                              .career.score
                                                              .toDouble(),
                                                          image: GifPath
                                                              .careerIcon),
                                                    ];

                                                    return Row(
                                                      children: List.generate(
                                                        astroDetails.length,
                                                        (idx) => Expanded(
                                                          child:
                                                              GestureDetector(
                                                            onTap: () {
                                                              // Update selected details
                                                              setState(() {
                                                                currAstroDetail =
                                                                    astroDetails[
                                                                        idx];
                                                                selectedAstro =
                                                                    idx;
                                                              });
                                                            },
                                                            child: Column(
                                                              children: [
                                                                Container(
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            10),
                                                                    color: Colors
                                                                        .white,
                                                                    boxShadow: [
                                                                      BoxShadow(
                                                                        color: Colors
                                                                            .black
                                                                            .withOpacity(0.1),
                                                                        blurRadius:
                                                                            10,
                                                                        spreadRadius:
                                                                            2,
                                                                        offset: const Offset(
                                                                            0,
                                                                            4),
                                                                      ),
                                                                    ],
                                                                    border: idx ==
                                                                            selectedAstro
                                                                        ? Border
                                                                            .all(
                                                                            color:
                                                                                Colors.yellow,
                                                                            width:
                                                                                2,
                                                                          )
                                                                        : null,
                                                                  ),
                                                                  padding:
                                                                      const EdgeInsets
                                                                          .all(
                                                                          10),
                                                                  child: Stack(
                                                                    alignment:
                                                                        Alignment
                                                                            .center,
                                                                    children: [
                                                                      Padding(
                                                                        padding: const EdgeInsets
                                                                            .all(
                                                                            9),
                                                                        child:
                                                                            CircularProgressIndicator(
                                                                          value:
                                                                              astroDetails[idx].value / 100.0, // Convert to a valid double
                                                                          strokeWidth:
                                                                              6,
                                                                          backgroundColor: Colors
                                                                              .grey
                                                                              .shade200,
                                                                          color:
                                                                              const Color(0xFFF2CF66),
                                                                          strokeCap:
                                                                              StrokeCap.round,
                                                                        ),
                                                                      ),
                                                                      Text(
                                                                        "${astroDetails[idx].value.toInt()}%",
                                                                        style: style
                                                                            .bold14,
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                                5.hGap,
                                                                Text(
                                                                    astroDetails[
                                                                            idx]
                                                                        .name),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    );
                                                  } else if (state
                                                      is AstroPredictionLoadingState) {
                                                    return Center(
                                                        child:
                                                            CircularProgressIndicator());
                                                  } else if (state
                                                      is AstroPredictionErrorState) {
                                                    return Center(
                                                        child: Text(
                                                            'Error: ${state.message}',
                                                            style: style
                                                                .medium14));
                                                  } else {
                                                    return Center(
                                                        child: Text(
                                                            'Select a Rashi to view predictions.',
                                                            style: style
                                                                .medium14));
                                                  }
                                                },
                                              ),
                                              15.hGap,
                                              Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              15),
                                                      border: Border.all(
                                                        color:
                                                            theme.disabledColor,
                                                      ),
                                                    ),
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                      vertical: 10,
                                                      horizontal: 15,
                                                    ),
                                                    child: Column(
                                                      children: [
                                                        Text(
                                                            '${currAstroDetail?.name}'),
                                                        10.hGap,
                                                        Image.asset(
                                                            currAstroDetail
                                                                    ?.image ??
                                                                ''),
                                                      ],
                                                    ),
                                                  ),
                                                  10.wGap,
                                                  Expanded(
                                                    child: PredictionText(
                                                      textExtractor:
                                                          (prediction) {
                                                        // Dynamically select the field based on the `name` value
                                                        switch (currAstroDetail
                                                            ?.name
                                                            .toLowerCase()) {
                                                          case 'health':
                                                            return prediction
                                                                .health
                                                                .splitResponse;
                                                          case 'money':
                                                            return prediction
                                                                .money
                                                                .splitResponse;
                                                          case 'love':
                                                            return prediction
                                                                .love
                                                                .splitResponse;
                                                          case 'career':
                                                            return prediction
                                                                .career
                                                                .splitResponse;
                                                          default:
                                                            return 'No prediction available for ${currAstroDetail?.name}.';
                                                        }
                                                      },
                                                      style: style.medium14,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              15.hGap,
                                              Expanded(
                                                child: CommonElevatedButton(
                                                  label: 'S',
                                                  bgColor: Colors.white,
                                                  shadow: true,
                                                  buttonWidget: const Padding(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 15),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Text(
                                                          'See remedies',
                                                        ),
                                                        Icon(CupertinoIcons
                                                            .forward),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    children: [
                                      10.hGap,
                                      Container(
                                        width: double.maxFinite,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(14),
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
                                                  widget.zodiac,
                                                  style: style.bold16,
                                                ),
                                                const Spacer(),
                                                Text(
                                                  'Want to change rashi?',
                                                  style:
                                                      style.medium14?.copyWith(
                                                    color: theme.primaryColor,
                                                    decoration: TextDecoration
                                                        .underline,
                                                    decorationColor:
                                                        theme.primaryColor,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                CustomSvgIcons(
                                                  icon: widget.icon,
                                                  height: 40,
                                                ),
                                                10.wGap,
                                                Expanded(
                                                  child: Expanded(
                                                    child: PredictionText(
                                                      textExtractor:
                                                          (prediction) =>
                                                              prediction
                                                                  .totalScoreText,
                                                      style: style.medium14,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            10.hGap,
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Container(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            10),
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              13),
                                                      gradient: LinearGradient(
                                                        colors: [
                                                          const Color(
                                                                  0xFF63FF14)
                                                              .withOpacity(0.1),
                                                          Colors.white
                                                              .withOpacity(0.1),
                                                        ],
                                                      ),
                                                      border: Border.all(
                                                        color: theme
                                                            .disabledColor
                                                            .withOpacity(0.3),
                                                      ),
                                                    ),
                                                    child: Column(
                                                      children: [
                                                        const Text(
                                                            'Lucky Color'),
                                                        PredictionText(
                                                          textExtractor:
                                                              (prediction) =>
                                                                  prediction
                                                                      .luckyColor, // For displaying the text
                                                          colorExtractor: (prediction) =>
                                                              Color(int.parse(prediction
                                                                  .luckyColorCode
                                                                  .replaceFirst(
                                                                      '#',
                                                                      '0xFF'))), // Extract color from color code
                                                          style: style.bold14,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                5.wGap,
                                                Expanded(
                                                  child: Container(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            10),
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              13),
                                                      gradient: LinearGradient(
                                                        colors: [
                                                          const Color(
                                                                  0xFF63FF14)
                                                              .withOpacity(0.1),
                                                          Colors.white
                                                              .withOpacity(0.1),
                                                        ],
                                                      ),
                                                      border: Border.all(
                                                        color: theme
                                                            .disabledColor
                                                            .withOpacity(0.3),
                                                      ),
                                                    ),
                                                    child: Column(
                                                      children: [
                                                        const Text(
                                                          'Lucky Number',
                                                          textAlign:
                                                              TextAlign.center,
                                                        ),
                                                        PredictionText(
                                                          textExtractor:
                                                              (prediction) =>
                                                                  prediction
                                                                      .luckyNumbers
                                                                      .join(
                                                                          ', '),
                                                          style: style.bold18,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                5.wGap,
                                                Expanded(
                                                  child: Container(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            10),
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              13),
                                                      gradient: LinearGradient(
                                                        colors: [
                                                          const Color(
                                                                  0xFF63FF14)
                                                              .withOpacity(0.1),
                                                          Colors.white
                                                              .withOpacity(0.1),
                                                        ],
                                                      ),
                                                      border: Border.all(
                                                        color: theme
                                                            .disabledColor
                                                            .withOpacity(0.3),
                                                      ),
                                                    ),
                                                    child: Column(
                                                      children: [
                                                        const Text('Lucky Gem'),
                                                        PredictionText(
                                                          textExtractor:
                                                              (prediction) =>
                                                                  prediction
                                                                      .luckyGem, // For displaying the text
                                                          colorExtractor: (prediction) =>
                                                              Color(int.parse(prediction
                                                                  .luckyGemColorCode
                                                                  .replaceFirst(
                                                                      '#',
                                                                      '0xFF'))),
                                                          style: style.bold14,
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
                                      Expanded(
                                        child: Container(
                                          padding: const EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(14),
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
                                          child: Column(
                                            children: [
                                              BlocBuilder<AstroPredictionBloc,
                                                  AstroPredictionState>(
                                                builder: (context, state) {
                                                  if (state
                                                      is AstroPredictionLoadedState) {
                                                    final prediction = state
                                                        .prediction; // Extract the prediction data

                                                    // Dynamically create astroDetails based on prediction
                                                    final astroDetails = [
                                                      AstroDetailsModel(
                                                          name: 'Health',
                                                          value: prediction
                                                              .health.score
                                                              .toDouble(),
                                                          image:
                                                              GifPath.health),
                                                      AstroDetailsModel(
                                                          name: 'Money',
                                                          value: prediction
                                                              .money.score
                                                              .toDouble(),
                                                          image: GifPath
                                                              .moneyIcon),
                                                      AstroDetailsModel(
                                                          name: 'Love',
                                                          value: prediction
                                                              .love.score
                                                              .toDouble(),
                                                          image:
                                                              GifPath.loveIcon),
                                                      AstroDetailsModel(
                                                          name: 'Career',
                                                          value: prediction
                                                              .career.score
                                                              .toDouble(),
                                                          image: GifPath
                                                              .careerIcon),
                                                    ];

                                                    return Row(
                                                      children: List.generate(
                                                        astroDetails.length,
                                                        (idx) => Expanded(
                                                          child:
                                                              GestureDetector(
                                                            onTap: () {
                                                              // Update selected details
                                                              setState(() {
                                                                currAstroDetail =
                                                                    astroDetails[
                                                                        idx];
                                                                selectedAstro =
                                                                    idx;
                                                              });
                                                            },
                                                            child: Column(
                                                              children: [
                                                                Container(
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            10),
                                                                    color: Colors
                                                                        .white,
                                                                    boxShadow: [
                                                                      BoxShadow(
                                                                        color: Colors
                                                                            .black
                                                                            .withOpacity(0.1),
                                                                        blurRadius:
                                                                            10,
                                                                        spreadRadius:
                                                                            2,
                                                                        offset: const Offset(
                                                                            0,
                                                                            4),
                                                                      ),
                                                                    ],
                                                                    border: idx ==
                                                                            selectedAstro
                                                                        ? Border
                                                                            .all(
                                                                            color:
                                                                                Colors.yellow,
                                                                            width:
                                                                                2,
                                                                          )
                                                                        : null,
                                                                  ),
                                                                  padding:
                                                                      const EdgeInsets
                                                                          .all(
                                                                          10),
                                                                  child: Stack(
                                                                    alignment:
                                                                        Alignment
                                                                            .center,
                                                                    children: [
                                                                      Padding(
                                                                        padding: const EdgeInsets
                                                                            .all(
                                                                            9),
                                                                        child:
                                                                            CircularProgressIndicator(
                                                                          value:
                                                                              astroDetails[idx].value / 100.0, // Convert to a valid double
                                                                          strokeWidth:
                                                                              6,
                                                                          backgroundColor: Colors
                                                                              .grey
                                                                              .shade200,
                                                                          color:
                                                                              const Color(0xFFF2CF66),
                                                                          strokeCap:
                                                                              StrokeCap.round,
                                                                        ),
                                                                      ),
                                                                      Text(
                                                                        "${astroDetails[idx].value.toInt()}%",
                                                                        style: style
                                                                            .bold14,
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                                5.hGap,
                                                                Text(
                                                                    astroDetails[
                                                                            idx]
                                                                        .name),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    );
                                                  } else if (state
                                                      is AstroPredictionLoadingState) {
                                                    return Center(
                                                        child:
                                                            CircularProgressIndicator());
                                                  } else if (state
                                                      is AstroPredictionErrorState) {
                                                    return Center(
                                                        child: Text(
                                                            'Error: ${state.message}',
                                                            style: style
                                                                .medium14));
                                                  } else {
                                                    return Center(
                                                        child: Text(
                                                            'Select a Rashi to view predictions.',
                                                            style: style
                                                                .medium14));
                                                  }
                                                },
                                              ),
                                              15.hGap,
                                              Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              15),
                                                      border: Border.all(
                                                        color:
                                                            theme.disabledColor,
                                                      ),
                                                    ),
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                      vertical: 10,
                                                      horizontal: 15,
                                                    ),
                                                    child: Column(
                                                      children: [
                                                        Text(
                                                            '${currAstroDetail?.name}'),
                                                        10.hGap,
                                                        Image.asset(
                                                            currAstroDetail
                                                                    ?.image ??
                                                                ''),
                                                      ],
                                                    ),
                                                  ),
                                                  10.wGap,
                                                  Expanded(
                                                    child: PredictionText(
                                                      textExtractor:
                                                          (prediction) {
                                                        // Dynamically select the field based on the `name` value
                                                        switch (currAstroDetail
                                                            ?.name
                                                            .toLowerCase()) {
                                                          case 'health':
                                                            return prediction
                                                                .health
                                                                .splitResponse;
                                                          case 'money':
                                                            return prediction
                                                                .money
                                                                .splitResponse;
                                                          case 'love':
                                                            return prediction
                                                                .love
                                                                .splitResponse;
                                                          case 'career':
                                                            return prediction
                                                                .career
                                                                .splitResponse;
                                                          default:
                                                            return 'No prediction available for ${currAstroDetail?.name}.';
                                                        }
                                                      },
                                                      style: style.medium14,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              15.hGap,
                                              Expanded(
                                                child: CommonElevatedButton(
                                                  label: 'S',
                                                  bgColor: Colors.white,
                                                  shadow: true,
                                                  buttonWidget: const Padding(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 15),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Text(
                                                          'See remedies',
                                                        ),
                                                        Icon(CupertinoIcons
                                                            .forward),
                                                      ],
                                                    ),
                                                  ),
                                                ),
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
                          ],
                        ),
                      ),
                    ),
                  ],
                ));
          } else if (state is AstroPredictionErrorState) {
            return Center(
              child: Text(
                'Error: ${state.message}',
                style: style.medium14?.copyWith(color: Colors.red),
              ),
            );
          }

          return Center(
            child: Text(
              'Please wait...',
              style: style.medium14,
            ),
          );
        },
      ),
    );
  }
}

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Placeholder(),
      ],
    );
  }
}
