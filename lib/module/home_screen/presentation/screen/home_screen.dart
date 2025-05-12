import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/home_screen/data/banner_model.dart';
import 'package:daiv/module/home_screen/domain/home_repository.dart';
import 'package:daiv/module/home_screen/domain/ihome_repository.dart';
import 'package:daiv/module/home_screen/presentation/bloc/home_bloc.dart';
import 'package:daiv/module/home_screen/presentation/widgets/banner_widget.dart';
import 'package:daiv/module/home_screen/presentation/widgets/bottom_banner.dart';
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
                        5.hGap,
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
                              right: 9, left: 9),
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
                              onPageChanged: (index, reason) {},
                              autoPlay: true,
                              viewportFraction: 1,
                              floatingIndicator: false,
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

                        // Column(
                        // children: [
                        // Padding(
                        // padding: const EdgeInsets.all(8.0),
                        // child: Container(
                        // decoration: BoxDecoration(
                        // borderRadius:
                        // BorderRadius.circular(10)),
                        // height: 190.h,
                        // width:
                        // MediaQuery.of(context).size.width -
                        // 10,
                        // child: ListView.builder(
                        // controller: _scrollController,
                        // scrollDirection: Axis.horizontal,
                        // physics: const PageScrollPhysics(),
                        // itemCount: widget.banner.length,
                        // itemBuilder: (context, index) {
                        // return GestureDetector(
                        // onTap: () {},
                        // child: Image.network(
                        // width: screenWidth,
                        // alignment:
                        // Alignment.bottomCenter,
                        // widget.banner[index].bannerUrl ??
                        // "",
                        // fit: BoxFit.fill,
                        // ),
                        // );
                        // },
                        // ),
                        // ),
                        // ),
                        // 10.hGap,
                        // ValueListenableBuilder(
                        // valueListenable: index,
                        // builder: (context, val, _) {
                        // return SizedBox(
                        // height: 20.h,
                        // child: Row(
                        // mainAxisAlignment:
                        // MainAxisAlignment.center,
                        // children: List.generate(
                        // widget.banner.length, (number) {
                        // return Container(
                        // width: (number == val)
                        // ? 13.w
                        //     : 8.w,
                        // height: (number == val)
                        // ? 13.h
                        //     : 8.w,
                        // margin: EdgeInsets.symmetric(
                        // horizontal: 3.w),
                        // decoration: BoxDecoration(
                        // shape: BoxShape.circle,
                        // color: (number == val)
                        // ? Theme.of(context)
                        //     .primaryColor
                        //     : const Color(0xff6C3B3E),
                        // ),
                        // );
                        // }),
                        // ),
                        // );
                        // },
                        // ),
                        // ],
                        // ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            GestureDetector(
                              onTap:()=>context.push(Routes.sevaLandingScreen),
                              child: Image.asset(
                                AssetsPath.category1,
                                fit: BoxFit.contain,
                                // width: 600.w,
                                // height: 300.h,
                              ),
                            ),

                            GestureDetector(
                              child: Image.asset(
                                AssetsPath.category2,
                                fit: BoxFit.contain,
                                // width: 600.w,
                                // height: 300.h,
                              ),
                            ),
                            Image.asset(
                              AssetsPath.category3,
                              fit: BoxFit.contain,
                              // width: 600.w,
                              // height: 300.h,
                            ),
                            GestureDetector(
                              onTap:()=>context.push(Routes.gameLandingPage),
                              child: Image.asset(
                                AssetsPath.category4,
                                fit: BoxFit.contain,
                                // width: 600.w,
                                // height: 300.h,
                              ),
                            ),
                          ],
                        ),

                        const CreateTempleWidget(),
                        const SpinnerWidget(),
                        HomeCategoryWidgets(),
                        const DivineWidget(),
                        const SpiritualServiceWidget(),
                        const BottomBanner()
                        // const BottomBanner();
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
