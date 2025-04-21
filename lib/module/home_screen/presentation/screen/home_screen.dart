import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/home_screen/data/banner_model.dart';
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
import 'package:url_launcher/url_launcher.dart';

import '../../../../utils/common_widgets/custom_lottie_animation.dart';
import '../../../store/cart/presentation/bloc/cart_bloc.dart';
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
  @override
  void initState() {
    print("...........${widget.banner}");
    super.initState();
  }

  final double screenWidth = SizeUtil.mediaQuery.size.width;
  final ScrollController _scrollController = ScrollController();
  late Timer _timer;

  final ValueNotifier<int> index = ValueNotifier(0);

  String userName = '';
  String profileImage = '';
  bool _isBannerLoaded = false;

  Future<void> _launchUrl(Uri url) async {
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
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
                        BlocProvider(
                          create: (context) =>
                              // (HomeBloc(HomeRepository())..add(GetBanner())),
                              (HomeBloc(HomeRepository())),
                          child: BlocBuilder<HomeBloc, HomeState>(
                            builder: (context, state) {
                              if (state is BannerLoading) {
                                return SizedBox(
                                    height: MediaQuery.of(context).size.height *
                                        0.2,
                                    child: Center(
                                        child: CircularProgressIndicator(
                                          color: Theme.of(context).primaryColor,
                                        )));
                              }
                              if (state is BannerState) {
                                _isBannerLoaded = true;
                                return Padding(
                                  padding: const EdgeInsets.only(
                                      right: 12, left: 12),
                                  child: FlutterCarousel.builder(
                                    itemCount: widget.banner.length,
                                    itemBuilder: (BuildContext context,
                                        int itemIndex, int pageViewIndex) {
                                      return GestureDetector(
                                        onTap: widget.banner[itemIndex]
                                                .redirectUrl!.isNotEmpty
                                            ? () {
                                                final Uri _url = Uri.parse(state
                                                        .banner[itemIndex]
                                                        .redirectUrl ??
                                                    "");
                                                _launchUrl(_url);
                                              }
                                            : () {},
                                        child: Container(
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              image: DecorationImage(
                                                  image: NetworkImage(
                                                    widget.banner[itemIndex]
                                                            .bannerUrl ??
                                                        "",
                                                  ),
                                                  fit: BoxFit.fill)),
                                        ),
                                      );
                                    },
                                    options: FlutterCarouselOptions(
                                      onPageChanged: (index, reason) {},
                                      autoPlay: true,
                                      viewportFraction: 1,
                                      floatingIndicator: false,
                                      indicatorMargin: 0,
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
                                );
                              }
                              return const SizedBox();
                            },
                          ),
                        ),
                        // BlocProvider(
                        //   create: (context) =>
                        //   // (HomeBloc(HomeRepository())..add(GetBanner())),
                        //   (HomeBloc(HomeRepository())),
                        //   child: BlocBuilder<HomeBloc, HomeState>(
                        //     builder: (context, state) {
                        //       if (state is BannerLoading) {
                        //         return SizedBox(
                        //             height: MediaQuery.of(context).size.height *
                        //                 0.2,
                        //             child: Center(
                        //                 child: CircularProgressIndicator(
                        //                   color: Theme.of(context).primaryColor,
                        //                 )));
                        //       }
                        //       if (state is BannerState) {
                        //         _isBannerLoaded = true;
                        //         return Padding(
                        //           padding: const EdgeInsets.only(
                        //               right: 12, left: 12),
                        //           child: FlutterCarousel.builder(
                        //             itemCount: widget.banner.length,
                        //             itemBuilder: (BuildContext context,
                        //                 int itemIndex, int pageViewIndex) {
                        //               return GestureDetector(
                        //                 onTap: widget.banner[itemIndex]
                        //                     .redirectUrl!.isNotEmpty
                        //                     ? () {
                        //                   final Uri _url = Uri.parse(state
                        //                       .banner[itemIndex]
                        //                       .redirectUrl ??
                        //                       "");
                        //                   _launchUrl(_url);
                        //                 }
                        //                     : () {},
                        //                 child: Container(
                        //                   decoration: BoxDecoration(
                        //                       borderRadius:
                        //                       BorderRadius.circular(10),
                        //                       image: DecorationImage(
                        //                           image: NetworkImage(
                        //                             widget.banner[itemIndex]
                        //                                 .bannerUrl ??
                        //                                 "",
                        //                           ),
                        //                           fit: BoxFit.fill)),
                        //                 ),
                        //               );
                        //             },
                        //             options: FlutterCarouselOptions(
                        //               onPageChanged: (index, reason) {},
                        //               autoPlay: true,
                        //               viewportFraction: 1,
                        //               floatingIndicator: false,
                        //               indicatorMargin: 0,
                        //               height:
                        //               MediaQuery.of(context).size.height *
                        //                   0.2,
                        //               slideIndicator: CircularSlideIndicator(
                        //                 slideIndicatorOptions:
                        //                 SlideIndicatorOptions(
                        //                   indicatorRadius: 5,
                        //                   itemSpacing: 13,
                        //                   currentIndicatorColor:
                        //                   Theme.of(context).primaryColor,
                        //                   indicatorBackgroundColor:
                        //                   Theme.of(context)
                        //                       .primaryColor
                        //                       .withOpacity(0.5),
                        //                   enableAnimation: true,
                        //                 ),
                        //               ),
                        //             ),
                        //           ),
                        //         );
                        //       }
                        //       return const SizedBox();
                        //     },
                        //   ),
                        // ),

                        widget.isLoadingBanner
                            ? SizedBox(
                                height:
                                    MediaQuery.of(context).size.height * 0.2,
                                child: Center(
                                    child: CircularProgressIndicator(
                                  color: Theme.of(context).primaryColor,
                                )))
                            : widget.banner.isNotEmpty
                                ? Padding(
                                    padding: const EdgeInsets.only(
                                        right: 12, left: 12),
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
                                          child: Container(
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                image: DecorationImage(
                                                    image: NetworkImage(
                                                      widget.banner[itemIndex]
                                                              .bannerUrl ??
                                                          "",
                                                    ),
                                                    fit: BoxFit.fill)),
                                          ),
                                        );
                                      },
                                      options: FlutterCarouselOptions(
                                        onPageChanged: (index, reason) {},
                                        autoPlay: true,
                                        viewportFraction: 1,
                                        floatingIndicator: false,
                                        indicatorMargin: 0,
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
