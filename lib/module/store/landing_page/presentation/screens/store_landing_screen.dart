import 'package:carousel_slider/carousel_slider.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/profile/data/domain/profile_repository_impl.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_bloc.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_event.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_state.dart';
import 'package:daiv/module/store/cart/domain/repositories/cart_api_impl.dart';
import 'package:daiv/module/store/cart/presentation/bloc/cart_bloc.dart';
import 'package:daiv/module/store/cart/presentation/widgets/cart_icon.dart';
import 'package:daiv/module/store/categories/presentation/screens/arguments/more_categories_screen.dart';
import 'package:daiv/module/store/landing_page/data/model/banners_model.dart';
import 'package:daiv/module/store/landing_page/domain/repository/store_landing_page_api_impl.dart';
import 'package:daiv/module/store/landing_page/presentation/bloc/banner/banner_bloc.dart';
import 'package:daiv/module/store/landing_page/presentation/widget/store_landing_widget.dart';
import 'package:daiv/module/store/products/presentation/screens/arguments/product_and_category_screen_args.dart';
import 'package:daiv/module/store/products/presentation/screens/arguments/products_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/curr_user_model.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../global_search/presentation/widgets/store_card.dart';

class StoreLandingScreen extends StatefulWidget {
  const StoreLandingScreen({super.key});

  @override
  StoreLandingScreenState createState() => StoreLandingScreenState();
}

class StoreLandingScreenState extends State<StoreLandingScreen> {
  String? selectedCategoryName;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showPopup();
    });
  }

  void _showPopup() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return const Padding(
          padding: EdgeInsets.symmetric(vertical: 268),
          child: Center(
            child: StoreCardDiolog(),
          ),
        );
      },
    );


    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.of(context).pop();
      }
    });
  }

  final ValueNotifier<int> _currentIndex = ValueNotifier(0);

  final List<Map<String, String>> categories = [
    {'image': AssetsPath.idols, 'text': 'Pujari'},
    {'image': AssetsPath.kit, 'text': 'Samagri'},
    {'image': AssetsPath.more, 'text': 'More'},
  ];

  void onCategorySelected(String categoryName) {
    setState(() {
      if (categoryName == "More") {
        context.push(
          Routes.mainCategoriesScreen,
        );
      } else {
        selectedCategoryName =
            selectedCategoryName == categoryName ? null : categoryName;
      }
    });
  }

  void updateDot(int index) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _currentIndex.value = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) =>
          CartBloc(cartApi: CartApiImpl())..add(GetCart()),
      child: BlocProvider(
        create: (context) => ProfileBloc(profileRepository: ProfileRepository())
          ..add(FetchUserProfileEvent()),
        child: CustomScaffold(
          appBar: AppBar(
            leading: GestureDetector(
              onTap: () {
                context.push(Routes.profileLandingPage);
              },
              child: BlocBuilder<ProfileBloc, ProfileState>(
                builder: (context, state) {
                  if (state is UserProfileFetchedState) {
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
                    ],
                  );
                },
              ),
            ),
            title: BlocBuilder<ProfileBloc, ProfileState>(
              builder: (context, state) {
                if (state is UserProfileFetchedState) {
                  return Text(
                    "Hi, ${state.userProfile.fullName ?? ''}",
                    style: Theme.of(context)
                        .extension<TextStyleThemeExtension>()
                        ?.medium16!
                        .copyWith(
                          color: Colors.black,
                        ),
                  );
                }
                return Text(
                  "Hi, ",
                  style: Theme.of(context)
                      .extension<TextStyleThemeExtension>()
                      ?.medium16!
                      .copyWith(
                        color: Colors.black,
                      ),
                );
              },
            ),
          ),
          body: BlocBuilder<CartBloc, CartState>(builder: (context, state) {
            return Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(AssetsPath.bg),
                  fit: BoxFit.cover,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: SafeArea(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            StoreLandingWidget(
                              imagePath: categories[0]['image']!,
                              categoryText: categories[0]['text']!,
                              onCategorySelected: () {
                                context.push(Routes.pujariLandingScreen);
                              },
                            ),
                            StoreLandingWidget(
                              imagePath: categories[1]['image']!,
                              categoryText: categories[1]['text']!,
                              onCategorySelected: () {
                                context.push(Routes.productsAndCategoryScreen,
                                    extra: ProductsCategoryScreenArgs(
                                        context: context));
                              },
                            ),
                            StoreLandingWidget(
                              imagePath: categories[2]['image']!,
                              categoryText: categories[2]['text']!,
                              onCategorySelected: () {
                                context.push(Routes.mainCategoriesScreen,
                                    extra: MoreCategoriesScreenArgs(
                                        context: context));
                              },
                            )
                          ],
                        ),
                        20.hGap,
                        BlocProvider(
                          create: (BuildContext context) =>
                              BannerBloc(storeLandingApi: StoreLandingApiImpl())
                                ..add(GetBanner()),
                          child: BlocBuilder<BannerBloc, BannerState>(
                              builder: (context, state) {
                            if (state is Banners) {
                              return Column(
                                children: [
                                  CarouselSlider.builder(
                                    itemCount: state.data.banners.length,
                                    itemBuilder: (BuildContext context,
                                        int index, int realIndex) {
                                      final BannerModel banner =
                                          state.data.banners[index];
                                      updateDot(index);

                                      return GestureDetector(
                                        onTap: () {
                                          if (state.data.banners[index]
                                                  .subCategoryId !=
                                              null) {
                                            context.push(
                                              Routes.productsScreen,
                                              extra: ProductsScreenArgs(
                                                  context: context,
                                                  subCategoryId: state
                                                      .data
                                                      .banners[index]
                                                      .subCategoryId!,
                                                  name: 'Products'),
                                            );
                                          }
                                        },
                                        child: Image.network(
                                          banner.image,
                                          errorBuilder: (context, _, __) {
                                            return const SizedBox();
                                          },
                                          loadingBuilder: (context, child, __) {
                                            return SizedBox(
                                              child: child,
                                            );
                                          },
                                        ),
                                      );
                                    },
                                    options: CarouselOptions(
                                      height: 230.h,
                                      enlargeCenterPage: true,
                                      autoPlay: true,
                                      autoPlayInterval:
                                          const Duration(seconds: 3),
                                      autoPlayAnimationDuration:
                                          const Duration(milliseconds: 800),
                                      viewportFraction: 1.0,
                                      initialPage: 0,
                                    ),
                                  ),
                                  10.hGap,
                                  ValueListenableBuilder(
                                    valueListenable: _currentIndex,
                                    builder: (context, value, _) {
                                      return Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: List.generate(
                                            state.data.banners.length, (index) {
                                          return Container(
                                            margin: const EdgeInsets.symmetric(
                                                horizontal: 4.0),
                                            width: value == index ? 12.0 : 8.0,
                                            height: 8.0,
                                            decoration: BoxDecoration(
                                              color: value == index
                                                  ? const Color(0xFF8C5E26)
                                                  : Colors.grey,
                                              shape: BoxShape.circle,
                                            ),
                                          );
                                        }),
                                      );
                                    },
                                  ),
                                ],
                              );
                            } else {
                              return const SizedBox();
                            }
                          }),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
