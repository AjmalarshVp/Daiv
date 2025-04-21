import 'dart:async';

import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/home_screen/domain/home_repository.dart';
import 'package:daiv/module/home_screen/domain/ihome_repository.dart';
import 'package:daiv/module/home_screen/presentation/bloc/home_bloc.dart';
import 'package:daiv/module/home_screen/presentation/widgets/banner_widget.dart';
import 'package:daiv/module/home_screen/presentation/widgets/create_temple.dart';
import 'package:daiv/module/home_screen/presentation/widgets/divine_widget.dart';
import 'package:daiv/module/home_screen/presentation/widgets/flower_widgets.dart';
import 'package:daiv/module/home_screen/presentation/widgets/spinner_widget.dart';
import 'package:daiv/module/home_screen/presentation/widgets/spiritual_service_widget.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_bloc.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_event.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_state.dart';
import 'package:daiv/module/store/cart/domain/repositories/cart_api_impl.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:daiv/utils/size_util.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_carousel_widget/flutter_carousel_widget.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/common_widgets/custom_lottie_animation.dart';
import '../../../store/cart/presentation/bloc/cart_bloc.dart';
import '../widgets/home_category_widgets.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.needBack = false});

  final bool needBack;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    _startAutoScroll();
    super.initState();
  }

  final double screenWidth = SizeUtil.mediaQuery.size.width;
  final ScrollController _scrollController = ScrollController();
  late Timer _timer;

  final ValueNotifier<int> index = ValueNotifier(0);

  String userName = '';
  String profileImage = '';

  List<String> bannerList = [
    "https://images.pexels.com/photos/29298929/pexels-photo-29298929.jpeg?auto=compress&cs=tinysrgb&h=650&w=940",
    "https://images.pexels.com/photos/29298929/pexels-photo-29298929.jpeg?auto=compress&cs=tinysrgb&h=650&w=940"
  ];

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (_scrollController.hasClients) {
        double maxScroll = _scrollController.position.maxScrollExtent;
        double currentScroll = _scrollController.position.pixels;

        if (currentScroll < maxScroll) {
          _scrollController.animateTo(
            currentScroll + 300, // Adjust scroll step
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
          index.value++;
        } else {
          _scrollController.jumpTo(0);
          index.value = 0;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final appLocalization = AppLocalizations.of(context)!;
    return CustomScaffold(
      appBar: CustomAppBar(
        title: widget.needBack ? appLocalization.home : '',
        leadingWidth: widget.needBack ? null : 200.w,
        leadingWidget: widget.needBack
            ? null
            : GestureDetector(
                onTap: () {
                  context.push(Routes.profileLandingPage).then((v) {
                    if (context.mounted) {
                      context.read<ProfileBloc>().add(FetchUserProfileEvent());
                    }
                  });
                },
                child: BlocBuilder<ProfileBloc, ProfileState>(
                  builder: (context, state) {
                    if (state is UserProfileLoadedState) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          10.wGap,
                          if (state.userProfile.profilePicturePath != null)
                            CircleAvatar(
                              radius: 23,
                              backgroundImage: NetworkImage(
                                  state.userProfile.profilePicturePath),
                            )
                          else
                            const CircleAvatar(
                              radius: 23,
                              backgroundImage: AssetImage(AssetsPath.daivLogo),
                            ),
                          10.wGap,
                          SizedBox(
                            width: 125,
                            child: Text(
                              "${appLocalization.hi}, ${state.userProfile.fullName ?? ''}",
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context)
                                  .extension<TextStyleThemeExtension>()
                                  ?.medium16!
                                  .copyWith(
                                    color: Colors.black,
                                  ),
                            ),
                          )
                        ],
                      );
                    }
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        10.wGap,
                        const CircleAvatar(
                          radius: 23,
                          backgroundImage: AssetImage(AssetsPath.daivLogo),
                        ),
                        10.wGap,
                        Text(
                          "${appLocalization.hi}, ",
                          style: Theme.of(context)
                              .extension<TextStyleThemeExtension>()
                              ?.medium16!
                              .copyWith(
                                color: Colors.black,
                              ),
                        )
                      ],
                    );
                  },
                ),
              ),
        notificationIcon: true,
        searchIcon: true,
        cartIcon: false,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              height: size.height,
              width: size.width,
              decoration: const BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(
                      AssetsPath.homeBg,
                    ),
                    fit: BoxFit.fill),
              ),
            ),
            SingleChildScrollView(
              child: BlocProvider(
                create: (BuildContext context) =>
                    CartBloc(cartApi: CartApiImpl())..add(GetCart()),
                child: BlocBuilder<CartBloc, CartState>(
                  builder: (context, state) {
                    return Column(
                      children: [
                        const FlowerWidgets(),

                        // FlutterCarousel.builder(
                        //   itemCount: bannerList.length,
                        //   itemBuilder: (BuildContext context, int itemIndex, int pageViewIndex) =>
                        //       Image.network(
                        //         bannerList[pageViewIndex],
                        //         width: MediaQuery.of(context).size.width,
                        //         alignment: Alignment.bottomCenter,
                        //         fit: BoxFit.cover,
                        //       ),
                        //   options: FlutterCarouselOptions(
                        //     autoPlay: true,
                        //     height: 180, // Reduced the widget height
                        //     viewportFraction: 1.0,
                        //     floatingIndicator: false,
                        //     indicatorMargin: 8,
                        //     slideIndicator: CircularSlideIndicator(slideIndicatorOptions:SlideIndicatorOptions(indicatorRadius: ) )
                        //
                        //     // CustomSlideIndicator(
                        //     //   builder: (context, index, isCurrent) {
                        //     //     return AnimatedContainer(
                        //     //       duration: const Duration(milliseconds: 300),
                        //     //       margin: const EdgeInsets.symmetric(horizontal: 4),
                        //     //       height: isCurrent ? 10 : 6,  // Larger height for current
                        //     //       width: isCurrent ? 10 : 6,   // Larger width for current
                        //     //       decoration: BoxDecoration(
                        //     //         color: isCurrent ? Colors.green : Colors.blue,
                        //     //         shape: BoxShape.circle,
                        //     //       ),
                        //     //     );
                        //     //   },
                        //     // ),
                        //   ),
                        // )
                        // FlutterCarousel.builder(
                        //   itemCount: 2,
                        //   itemBuilder: (BuildContext context, int itemIndex,
                        //           int pageViewIndex) =>
                        //       Image.network(
                        //     bannerList[pageViewIndex],
                        //     width: MediaQuery.of(context).size.width,
                        //     alignment: Alignment.bottomCenter,
                        //     fit: BoxFit.cover,
                        //   ),
                        //   options: FlutterCarouselOptions(
                        //     autoPlay: true,
                        //     viewportFraction: 1.0,
                        //     // enlargeCenterPage: false,
                        //     floatingIndicator: false,
                        //     indicatorMargin: 8,
                        //
                        //     height: 250,
                        //     slideIndicator: CircularSlideIndicator(
                        //       slideIndicatorOptions:
                        //           const SlideIndicatorOptions(
                        //         alignment: Alignment.bottomCenter,
                        //         currentIndicatorColor: Colors.green,
                        //         indicatorBackgroundColor: Colors.blue,
                        //         enableAnimation: true,
                        //       ),
                        //     ),
                        //   ),
                        // ),

                        BlocProvider(
                          create: (context) =>
                              HomeBloc(HomeRepository())..add(GetBanner()),
                          child: BlocBuilder<HomeBloc, HomeState>(
                            builder: (context, state) {
                              if (state is BannerLoading) {
                                return const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator());
                              }
                              if (state is BannerState) {
                                return Padding(
                                  padding: const EdgeInsets.only(
                                      right: 12, left: 12),
                                  child: FlutterCarousel.builder(
                                    itemCount: state.banner.length,
                                    itemBuilder: (BuildContext context,
                                            int itemIndex, int pageViewIndex) =>
                                        Container(
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          image: DecorationImage(
                                              image: NetworkImage(
                                                state.banner[itemIndex]
                                                        .bannerUrl ??
                                                    "",
                                              ),
                                              fit: BoxFit.fill)),
                                    ),
                                    options: FlutterCarouselOptions(
                                      autoPlay: true,
                                      viewportFraction: 1,
                                      floatingIndicator: false,
                                      indicatorMargin: 0,
                                      height: 180,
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
                                );

                                //   Column(
                                //   children: [
                                //     Padding(
                                //       padding: const EdgeInsets.all(8.0),
                                //       child: Container(
                                //         decoration: BoxDecoration(
                                //             borderRadius:
                                //                 BorderRadius.circular(10)),
                                //         height: 190.h,
                                //         width:
                                //             MediaQuery.of(context).size.width -
                                //                 10,
                                //         child: ListView.builder(
                                //           controller: _scrollController,
                                //           scrollDirection: Axis.horizontal,
                                //           physics: const PageScrollPhysics(),
                                //           itemCount: state.banner.length,
                                //           itemBuilder: (context, index) {
                                //             return GestureDetector(
                                //               onTap: () {},
                                //               child: Image.network(
                                //                 width: screenWidth,
                                //                 alignment:
                                //                     Alignment.bottomCenter,
                                //                 state.banner[index].bannerUrl ??
                                //                     "",
                                //                 fit: BoxFit.fill,
                                //               ),
                                //             );
                                //           },
                                //         ),
                                //       ),
                                //     ),
                                //     10.hGap,
                                //     ValueListenableBuilder(
                                //       valueListenable: index,
                                //       builder: (context, val, _) {
                                //         return SizedBox(
                                //           height: 20.h,
                                //           child: Row(
                                //             mainAxisAlignment:
                                //                 MainAxisAlignment.center,
                                //             children: List.generate(
                                //                 bannerList.length, (number) {
                                //               return Container(
                                //                 width: (number == val)
                                //                     ? 13.w
                                //                     : 8.w,
                                //                 height: (number == val)
                                //                     ? 13.h
                                //                     : 8.w,
                                //                 margin: EdgeInsets.symmetric(
                                //                     horizontal: 3.w),
                                //                 decoration: BoxDecoration(
                                //                   shape: BoxShape.circle,
                                //                   color: (number == val)
                                //                       ? Theme.of(context)
                                //                           .primaryColor
                                //                       : const Color(0xff6C3B3E),
                                //                 ),
                                //               );
                                //             }),
                                //           ),
                                //         );
                                //       },
                                //     ),
                                //   ],
                                // );
                              }
                              return SizedBox();
                            },
                          ),
                        ),

                        // const HomeScreenBannerWidget(),
                        const CreateTempleWidget(),
                        const SpinnerWidget(),
                        HomeCategoryWidgets(),
                        const DivineWidget(),
                        const SpiritualServiceWidget()
                        // const HomeProductView(),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
