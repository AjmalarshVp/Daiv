import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/astro/data/models/astro_details_model.dart';
import 'package:daiv/module/astro/presentation/widgets/astro_details_card.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../core/network/network_service.dart';
import '../../data/models/astro_prediction_model.dart';
import '../../domain/astro_repository_impl.dart';
import '../bloc/astro_bloc.dart';
import '../bloc/astro_event.dart';
import '../bloc/astro_state.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class AstroDetailsScreen extends StatefulWidget {
  final String zodiac;
  final String icon;

  const AstroDetailsScreen({
    super.key,
    required this.zodiac,
    required this.icon,
  });

  @override
  State<AstroDetailsScreen> createState() => _AstroDetailsScreenState();
}



class _AstroDetailsScreenState extends State<AstroDetailsScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  late AstroBloc _astroBloc;
  int currentTabIndex = 1;
  AstroPrediction? currentPrediction;
  late List<AstroDetailsModel> astroDetails;
  AstroDetailsModel? currAstroDetail;
  int selectedAstro = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this, initialIndex: 1);
    _astroBloc = AstroBloc(astroRepository: AstroRepositoryImpl(NetworkService()));
    _tabController.addListener(_onTabChanged);
    print("zodiac got this Page ${widget.zodiac}");
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final appLocalization = AppLocalizations.of(context)!;

    astroDetails = [
      AstroDetailsModel(name: appLocalization.health, value: 68, image: GifPath.health),
      AstroDetailsModel(name: appLocalization.money, value: 72, image: GifPath.moneyIcon),
      AstroDetailsModel(name: appLocalization.love, value: 32, image: GifPath.loveIcon),
      AstroDetailsModel(name: appLocalization.career, value: 59, image: GifPath.careerIcon),
    ];

    currAstroDetail = astroDetails.first;

    // Fetch prediction for today
    _fetchPredictionForTab(1);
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
          DateTime.now().subtract(const Duration(days: 1)),
        );
        break;
      case 1: // Today
        selectedDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
        break;
      case 2: // Tomorrow
        selectedDate = DateFormat('dd/MM/yyyy').format(
          DateTime.now().add(const Duration(days: 1)),
        );
        break;
      default:
        selectedDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
    }
    _astroBloc.add(FetchAstroPredictionEvent(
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
    final appLocalization = AppLocalizations.of(context)!;

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final tabs = [
      appLocalization.yesterday,
      appLocalization.today,
      appLocalization.tomorrow,
    ];


    return CustomScaffold(
      appBar: CustomAppBar(
        // title: "Astro Details",
        title: appLocalization.astroDetails,
        searchIcon: true,
        notificationIcon: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          color: Colors.white
          // image: DecorationImage(
          //   image: AssetImage(
          //     AssetsPath.signUpCover,
          //   ),
          //   fit: BoxFit.fill,
          // ),
        ),
        child: SafeArea(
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
                    dividerColor: const Color(0xffF7F7F7).withOpacity(0.02),
                    labelColor: theme.primaryColor,
                    labelStyle:
                        theme.extension<TextStyleThemeExtension>()!.bold14,
                    unselectedLabelStyle: theme
                        .extension<TextStyleThemeExtension>()!
                        .bold14
                        ?.copyWith(color: const Color(0xFF8D8E9F)),
                    unselectedLabelColor: theme
                        .extension<BottomNavigationBarThemeData>()
                        ?.unselectedItemColor,
                    indicator: BoxDecoration(
                      border: Border.all(color: const Color(0xffF7F7F7)),
                      borderRadius: BorderRadius.circular(10),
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
                    indicatorSize: TabBarIndicatorSize.tab,
                    onTap: (index) {
                      // _fetchPredictionForTab(index); // Ensure this is invoked
                    },
                    tabs: List.generate(
                      tabs.length,
                      (index) => Tab(text: tabs[index]),
                    ),
                  ),
                ),
                BlocProvider(
                  create: (context) => _astroBloc,
                  child: BlocConsumer<AstroBloc, AstroState>(
                    listener: (context, state) {
                      if (state is AstroErrorState) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(state.message)),
                        );
                      }
                    },
                    builder: (context, state) {
                      if (state is AstroLoadingState) {
                        return const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircularProgressIndicator(),
                          ],
                        );
                      } else if (state is AstroPredictionLoadedState) {
                        // Update astroDetails with new state data

                        return Expanded(
                          child: TabBarView(
                            controller: _tabController,
                            children: [
                              AstroDetailsCard(
                                zodiac: widget.zodiac,
                                icon: widget.icon,
                                firstAstroDetail: astroDetails.first,
                              ),
                              AstroDetailsCard(
                                zodiac: widget.zodiac,
                                icon: widget.icon,
                                firstAstroDetail: astroDetails.first,
                              ),
                              AstroDetailsCard(
                                zodiac: widget.zodiac,
                                icon: widget.icon,
                                firstAstroDetail: astroDetails.first,
                              ),
                            ],
                          ),
                        );
                      } else if (state is AstroErrorState) {
                        return Center(
                          child: Text(
                            'Error: ${state.message}',
                            style: style.medium14?.copyWith(color: Colors.red),
                          ),
                        );
                      }

                      return Center(
                        child: Text(
                          appLocalization.pleaseWait,
                          style: style.medium14,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
