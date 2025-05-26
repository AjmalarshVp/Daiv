import 'dart:async';
import 'package:daiv/common_import.dart';
import 'package:daiv/module/home_screen/data/banner_model.dart';
import 'package:daiv/module/home_screen/presentation/bloc/home_bloc.dart';
import 'package:daiv/module/home_screen/presentation/widgets/bottom_banner.dart';
import 'package:daiv/module/home_screen/presentation/widgets/create_temple.dart';
import 'package:daiv/module/home_screen/presentation/widgets/custom_border_widget.dart';
import 'package:daiv/module/home_screen/presentation/widgets/divine_widget.dart';
import 'package:daiv/module/home_screen/presentation/widgets/spinner_widget.dart';
import 'package:daiv/module/home_screen/presentation/widgets/spiritual_service_widget.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_bloc.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_state.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/explore_temple_model.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/module/seva/presentation/widgets/seva_category_widget.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:daiv/utils/size_util.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_carousel_widget/flutter_carousel_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../utils/constants/routes_name.dart';
import '../../../seva/presentation/widgets/temple_explore_widget.dart';
import '../../domain/home_repository.dart';
import '../widgets/daily_dive.dart';
import '../widgets/greeting_header.dart';
import '../widgets/home_category_widgets.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen(
      {super.key,
      this.needBack = false,
      required this.banner,
      required this.isLoadingBanner});

  final bool needBack;
  final List<HomeBanner> banner;
  final bool isLoadingBanner;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isSearchBarPinned = false;
  late final SevaBloc _sevaBloc;
  TempleExploreModel? exploreTemples;

  @override
  void initState() {
    _scrollController.addListener(() {
      if (_scrollController.offset > 60 && !isSearchBarPinned) {
        setState(() => isSearchBarPinned = true);
      } else if (_scrollController.offset <= 60 && isSearchBarPinned) {
        setState(() => isSearchBarPinned = false);
      }
    });
    _sevaBloc = SevaBloc(SevaRepositoryImpl())
      ..add(GetAllExploreTempleEvent())
      ..add(GetAllDeitiesEvent());
    super.initState();
  }

  final double screenWidth = SizeUtil.mediaQuery.size.width;
  final ScrollController _scrollController = ScrollController();
  late Timer _timer;

  final ValueNotifier<int> index = ValueNotifier(0);

  String userName = '';
  String profileImage = '';
  bool _isBannerLoaded = false;
  int _currentBannerIndex = 0;
  bool isSevaLoading = true;

  Future<void> _launchUrl(Uri url) async {
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final appLocalization = AppLocalizations.of(context)!;
    return MultiBlocProvider(
      providers: [
        BlocProvider<SevaBloc>(
          create: (context) => _sevaBloc,
        ),
        BlocProvider(
          create: (context) =>
              HomeBloc(HomeRepository())..add(GetCreateDaivMandirBannerEvent()),
        ),
      ],
      child: BlocListener<HomeBloc, HomeState>(
        listener: (context, state) {
          if (state is CreateYourDaivMandirState) {
            final resp = state.madir;
            if (resp.dietyBannerUrl == null) {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (_) => const CreateMandirBottomSheet(),
              );
            }
          }
        },
        child: BlocListener<SevaBloc, SevaState>(
          listener: (context, state) {
            if (state is ExploreTempleDataFetchedState) {
              isSevaLoading = false;
              exploreTemples = null;
              exploreTemples = state.templeExplores;
            }
            if (state is AllDeitiesFetchedState) {
              // allDeityResponse = null;
              // allDeityResponse = state.allDeities;
            }

            // findLanguage();
          },
          child: CustomScaffold(
            body: CustomScrollView(
              controller: _scrollController,
              slivers: [
                SliverToBoxAdapter(
                  child: BlocBuilder<ProfileBloc, ProfileState>(
                    builder: (context, state) {
                      final name = state is UserProfileLoadedState
                          ? state.userProfile.fullName
                          : null;
                      return GreetingHeader(userName: name);
                    },
                  ),
                ),
                SliverPersistentHeader(
                  pinned: true,
                  delegate: _SearchBarDelegate(isPinned: isSearchBarPinned),
                ),
                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      10.hGap,
                      widget.isLoadingBanner
                          ? SizedBox(
                              height: MediaQuery.of(context).size.height * 0.2,
                              child: Center(
                                  child: CircularProgressIndicator(
                                color: Theme.of(context).primaryColor,
                              )),
                            )
                          : widget.banner.isNotEmpty
                              ? Padding(
                                  padding:
                                      const EdgeInsets.only(right: 9, left: 9),
                                  child: FlutterCarousel.builder(
                                    itemCount: widget.banner.length,
                                    itemBuilder: (BuildContext context,
                                        int itemIndex, int pageViewIndex) {
                                      return GestureDetector(
                                        onTap: widget.banner[itemIndex]
                                                .redirectUrl!.isNotEmpty
                                            ? () {
                                                final Uri _url = Uri.parse(
                                                    widget.banner[itemIndex]
                                                            .redirectUrl ??
                                                        "");
                                                _launchUrl(_url);
                                              }
                                            : () {},
                                        child: Padding(
                                          padding: const EdgeInsets.all(4.0),
                                          child: Container(
                                            height: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.2,
                                            decoration: BoxDecoration(
                                                // color: Colors.red,
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                image: DecorationImage(
                                                    image: NetworkImage(
                                                      widget.banner[itemIndex]
                                                              .bannerUrl ??
                                                          "",
                                                    ),
                                                    fit: BoxFit.fill)),
                                          ),
                                        ),
                                      );
                                    },
                                    options: FlutterCarouselOptions(
                                      onPageChanged: (index, reason) {
                                        setState(() {
                                          _currentBannerIndex = index;
                                        });
                                      },
                                      autoPlay: true,
                                      viewportFraction: 1,
                                      floatingIndicator: false,
                                      // showIndicator: false,
                                      indicatorMargin: 10,
                                      height:
                                          MediaQuery.of(context).size.height *
                                              0.2,
                                      slideIndicator: CircularSlideIndicator(
                                        slideIndicatorOptions:
                                            SlideIndicatorOptions(
                                          indicatorRadius: 5,
                                          itemSpacing: 13,
                                          currentIndicatorColor:
                                              Theme.of(context).primaryColor,
                                          indicatorBackgroundColor:
                                              Theme.of(context)
                                                  .primaryColor
                                                  .withOpacity(0.5),
                                          enableAnimation: true,
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                              : const SizedBox(),
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.center,
                      //   children: List.generate(
                      //     widget.banner.length,
                      //     (index) => AnimatedContainer(
                      //       duration: const Duration(milliseconds: 300),
                      //       margin: const EdgeInsets.symmetric(horizontal: 4),
                      //       width: _currentBannerIndex == index ? 15 : 10,
                      //       height: _currentBannerIndex == index ? 15 : 10,
                      //       decoration: BoxDecoration(
                      //         shape: BoxShape.circle,
                      //         color: _currentBannerIndex == index
                      //             ? Theme.of(context).primaryColor
                      //             : Colors.grey[400],
                      //       ),
                      //     ),
                      //   ),
                      // ),
                      // 5.hGap,
                      BlocBuilder<SevaBloc, SevaState>(
                        builder: (context, state) {
                          return isSevaLoading
                              ? const SizedBox()
                              : Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            _buildGradientBorderImage(
                                              context,
                                              imagePath: AssetsPath.category1,
                                              onTap: () => context.push(
                                                  Routes.sevaLandingScreen),
                                            ),
                                            TextWidget(
                                              textContent: appLocalization.seva,
                                              tStyle: const TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                                fontFamily: 'Cabinet Grotesk',
                                              ),
                                            ),
                                          ],
                                        ),
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            _buildGradientBorderImage(context,
                                                imagePath: AssetsPath.category2,
                                                onTap: () => {}),
                                            TextWidget(
                                              textContent:
                                                  appLocalization.samagri,
                                              tStyle: const TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                                fontFamily: 'Cabinet Grotesk',
                                              ),
                                            ),
                                          ],
                                        ),
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            _buildGradientBorderImage(context,
                                                imagePath: AssetsPath.category3,
                                                onTap: () => {}),
                                            TextWidget(
                                              textContent:
                                                  appLocalization.purohith,
                                              tStyle: const TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                                fontFamily: 'Cabinet Grotesk',
                                              ),
                                            ),
                                          ],
                                        ),
                                        GestureDetector(
                                          onTap: () => context
                                              .push(Routes.gameLandingPage),
                                          child: Column(
                                            children: [
                                              Image.asset(
                                                AssetsPath.category4,
                                                fit: BoxFit.contain,
                                              ),
                                              TextWidget(
                                                textContent:
                                                    appLocalization.games,
                                                tStyle: const TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500,
                                                  fontFamily: 'Cabinet Grotesk',
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    10.hGap,
                                    CommonSeeMoreListTile(
                                      txt: "Discover & Book Sevas",
                                      // appLocalization.exploreTemple,
                                      seeMoreText: appLocalization.showMore,
                                      isSeeMore: false,
                                      onTap: () {
                                        context.push(
                                          Routes.allExploreTempleScreen,
                                          extra: exploreTemples,
                                        );
                                      },
                                    ),
                                    SizedBox(
                                      height: size.height * 0.39,
                                      child: BlocProvider<SevaBloc>.value(
                                        value: _sevaBloc,
                                        child: exploreTemples != null &&
                                                exploreTemples!
                                                    .content.isNotEmpty
                                            ? TempleExploreWidget(
                                                temples:
                                                    exploreTemples!.content,
                                                exploreTemples: exploreTemples,
                                              )
                                            : const Center(
                                                child: Text("No Data Found")),
                                      ),
                                    )
                                  ],
                                );
                        },
                      ),
                      // else
                      // const Center(child: CircularProgressIndicator()),
                      // const SpinnerWidget(),
                      // HomeCategoryWidgets(),
                      // const DivineWidget(),
                      10.hGap,
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 15,
                          right: 10,
                        ),
                        child: CommonSeeMoreListTile(
                          txt: "Daily Divine Guidance",
                          // appLocalization.exploreTemple,
                          seeMoreText: appLocalization.showMore,
                          isSeeMore: false,
                          onTap: () {},
                        ),
                      ),
                      10.hGap,
                      Padding(
                        padding: EdgeInsets.only(right: 8.w, left: 8.w),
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
                                onTap: () =>
                                    context.push(Routes.panchangWidget)),
                            DashboardItem(
                              title: "Daiv Patra",
                              description:
                                  "Reveal your destiny through ancient wisdom!",
                              iconPath: AssetsPath.pathra_icon,
                              bg: AssetsPath.daily_right_top,
                              isTopIcon: false,
                              isRightSide: true,
                              onTap: () {
                                context.push(Routes.tarotCardScreen);
                              },
                            ),
                            DashboardItem(
                              title: "Bhagya Chakra",
                              description:
                                  "Spin the sacred wheel and uncover your future!",
                              iconPath: AssetsPath.bhagya_Chakra_Icon,
                              bg: AssetsPath.daily_left_bottom,
                              isTopIcon: true,
                              isRightSide: false,
                              onTap: () {
                                context.push(Routes.bhagyaChakraLandingPage);
                              },
                            ),
                            DashboardItem(
                              title: "Ask a Question",
                              description:
                                  "Divine answers to life's biggest questions!",
                              iconPath: AssetsPath.qustion_icon,
                              bg: AssetsPath.daily_right_bottom,
                              isTopIcon: true,
                              isRightSide: true,
                              onTap: () {},
                            ),
                          ],
                        ),
                      ),
                      const CreateTempleWidget(),
                      20.hGap,
                      const BottomBanner(),
                      // 50.hGap,
                      // const SpiritualServiceWidget()
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGradientBorderImage(
    BuildContext context, {
    required String imagePath,
    VoidCallback? onTap,
  }) {
    Widget imageWidget = Image.asset(
      imagePath,
      fit: BoxFit.fill,
    );
    Widget content = Stack(
      children: [
        imageWidget,
        Positioned(
          top: 0,
          right: 0,
          bottom: 0,
          width: 1.0,
          // Thickness of the border
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFFFF7EA),
                  Color(0xFFCD9738),
                  Color(0xFFFFF7EA),
                ],
                stops: [0.0, 0.5, 1.0],
              ),
            ),
          ),
        ),
      ],
    );

    return onTap != null
        ? GestureDetector(onTap: onTap, child: content)
        : content;
  }
}

class _SearchBarDelegate extends SliverPersistentHeaderDelegate {
  final bool isPinned;

  _SearchBarDelegate({required this.isPinned});

  @override
  double get minExtent => 70;

  @override
  double get maxExtent => 75;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return GestureDetector(
      onTap: () {
        context.push(Routes.globalSearchScreen);
      },
      child: Container(
        color: isPinned ? Colors.white : Colors.transparent,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 1),
            child: Card(
              child: GestureDetector(
                  onTap: () {
                    context.push(Routes.globalSearchScreen);
                  },
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: 50,
                    decoration: BoxDecoration(
                        color: Colors.white10,
                        borderRadius: BorderRadius.circular(10)),
                    child: Row(
                      children: [
                        15.wGap,
                        CustomSvgIcons(icon: SvgIcons.searchIcon),
                        10.wGap,
                        const Text("Search..")
                      ],
                    ),
                  )),
            ),
          ),
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      false;
}

class CreateMandirBottomSheet extends StatelessWidget {
  const CreateMandirBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 92, right: 12, left: 12),
      child: Container(
        height: 90,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(
            colors: [Color(0xFF001F3F), Color(0xFF003366)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
        child: Stack(
          children: [
            Row(
              children: [
                const SizedBox(width: 16),
                Image.asset(
                  AssetsPath.godlakshmi,
                  height: 100,
                  width: 100,
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Create your Daiv mandir',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Begin your day with prayer and blessings, anywhere.',
                        style: TextStyle(
                          color: Colors.yellowAccent,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
              ],
            ),
            Positioned(
              top: 8,
              right: 12,
              child: GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: const CircleAvatar(
                  radius: 10,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.close, color: Colors.black, size: 15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
