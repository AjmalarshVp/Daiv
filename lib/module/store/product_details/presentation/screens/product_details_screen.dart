import 'package:carousel_slider/carousel_slider.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/custom_colors.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/store/cart/presentation/bloc/cart_bloc.dart';
import 'package:daiv/module/store/cart/presentation/screens/arguments/cart_screen_args.dart';
import 'package:daiv/module/store/cart/presentation/widgets/cart_icon.dart';
import 'package:daiv/module/store/favourite/domain/repositories/favourite_api_impl.dart';
import 'package:daiv/module/store/favourite/presentation/bloc/favourite_bloc.dart';
import 'package:daiv/module/store/favourite/presentation/screens/arguments/favourite_screen_args.dart';
import 'package:daiv/module/store/product_details/data/model/product_details_model.dart';
import 'package:daiv/module/store/product_details/domain/repositories/product_details_api_impl.dart';
import 'package:daiv/module/store/product_details/presentation/bloc/product_details_bloc.dart';
import 'package:daiv/module/store/review/data/model/review_model.dart';
import 'package:daiv/module/store/review/domain/repositories/review_api_impl.dart';
import 'package:daiv/module/store/review/presentation/bloc/review_bloc.dart';
import 'package:daiv/module/store/review/presentation/screens/arguments/review_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import 'arguments/product_details_screen_args.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key, required this.args});
  final ProductDetailsScreenArgs args;
  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  final CarouselSliderController _controller = CarouselSliderController();
  final ValueNotifier<int> _sliderController = ValueNotifier<int>(0);
  final ValueNotifier<bool?> favourite = ValueNotifier(null);

  BuildContext? favouriteContext;

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);

    return MultiBlocProvider(
      providers: [
        BlocProvider(
            create: (BuildContext context) =>
                ProductDetailsBloc(productDetailsApi: ProductDetailsApiImpl())
                  ..add(GetProductDetails(productId: widget.args.productId))),
        BlocProvider(
            create: (BuildContext context) =>
                FavouriteBloc(favouriteApi: FavouriteApiImpl())),
        BlocProvider(
            create: (BuildContext context) =>
                ReviewBloc(reviewApi: ReviewApiImpl())
                  ..add(GetReviews(productId: widget.args.productId))),
        BlocProvider.value(
            value: BlocProvider.of<CartBloc>(widget.args.context!)),
      ],
      child: CustomScaffold(
        appBar: CustomAppBar(title: '', action: [
          CustomSvgIcons(
            onTap: () {},
            icon: SvgIcons.searchIcon,
          ),
          20.wGap,
          CustomSvgIcons(
            onTap: () {
              context.push(Routes.eCommFavouriteScreen,
                  extra: FavouriteScreenArgs(context: favouriteContext));
            },
            icon: SvgIcons.favIcon,
          ),
          20.wGap,
          const CartIcon(),
          20.wGap,
        ]),
        body: BlocListener<FavouriteBloc, FavouriteState>(
          listener: (context, state) {
            if (state is FavouriteAdded) {
              if (state.productId == widget.args.productId) {
                favourite.value = true;
              }
              if (widget.args.context != null) {
                BlocProvider.of<FavouriteBloc>(widget.args.context!)
                    .add(NotifyFavouriteAdded(productId: state.productId));
              }
            }
            if (state is FavouriteDeleted) {
              if (state.productId == widget.args.productId) {
                favourite.value = false;
              }
              if (widget.args.context != null) {
                BlocProvider.of<FavouriteBloc>(widget.args.context!)
                    .add(NotifyFavouriteDeleted(productId: state.productId));
              }
            }
          },
          child: BlocBuilder<ProductDetailsBloc, ProductDetailsState>(
              builder: (context, state) {
            favouriteContext = context;

            if (state is ProductDetails) {
              ProductDetailsModel details = state.details;

              return SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 370.h,
                        decoration: BoxDecoration(
                          color: themeData
                              .extension<CustomCardTheme>()!
                              .productCardColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            CarouselSlider(
                              items: List<Widget>.generate(
                                state.images.length,
                                (index) => Padding(
                                  padding: EdgeInsets.symmetric(vertical: 15.h),
                                  child: Image.network(
                                    state.images[index],
                                  ),
                                ),
                              ),
                              carouselController: _controller,
                              options: CarouselOptions(
                                autoPlay: true,
                                enlargeFactor: 0.3,
                                viewportFraction: 1,
                                enableInfiniteScroll: false,
                                height: 350.h,
                                onPageChanged: (index, _) {
                                  _sliderController.value = index;
                                },
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(
                                state.images.length,
                                (index) {
                                  return ValueListenableBuilder(
                                      valueListenable: _sliderController,
                                      builder: (BuildContext context, value,
                                          Widget? child) {
                                        return Container(
                                          width: 8.w,
                                          height: 8.h,
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 3),
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: value == index
                                                ? themeData.primaryColor
                                                : themeData
                                                    .bottomNavigationBarTheme
                                                    .unselectedItemColor,
                                          ),
                                        );
                                      });
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      15.hGap,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextWidget(
                            textContent: details.productName,
                            tStyle: themeData
                                .extension<TextStyleThemeExtension>()!
                                .semiBold18!,
                          ),
                          CustomSvgIcons(
                            icon: SvgIcons.shareIcon,
                          )
                        ],
                      ),
                      5.hGap,
                      Row(
                        children: [
                          TextWidget(
                            textContent: '₹  ${state.discountedPrice}',
                            tStyle: themeData
                                .extension<TextStyleThemeExtension>()!
                                .regular18!,
                          ),
                          4.wGap,
                          if (state.showOff) ...[
                            TextWidget(
                              textContent: '₹  ${state.price}',
                              tStyle: themeData
                                  .extension<TextStyleThemeExtension>()!
                                  .regularGrey14!
                                  .copyWith(
                                      fontFamily:
                                          GoogleFonts.inter().fontFamily,
                                      decoration: TextDecoration.lineThrough,
                                      decorationColor: themeData
                                          .extension<CustomColors>()!
                                          .grayColors
                                          .secondColor),
                            ),
                            4.wGap,
                            TextWidget(
                              textContent: '${state.off}% OFF',
                              tStyle: themeData
                                  .extension<TextStyleThemeExtension>()!
                                  .medium16PrimaryColor!,
                            ),
                          ]
                        ],
                      ),
                      10.hGap,
                      TextWidget(
                        textContent: "Product Description",
                        tStyle: themeData
                            .extension<TextStyleThemeExtension>()!
                            .semiBold18!,
                      ),
                      12.hGap,
                      TextWidget(
                        textContent: details.description,
                        tStyle: themeData
                            .extension<TextStyleThemeExtension>()!
                            .regular14lightGrey!
                            .copyWith(height: 1.6),
                        tAlign: TextAlign.start,
                      ),
                      25.hGap,
                      TextWidget(
                        textContent: "Reviews",
                        tStyle: themeData
                            .extension<TextStyleThemeExtension>()!
                            .semiBold18!,
                      ),
                      10.hGap,
                      Row(
                        children: [
                          Row(
                            children: List.generate(5, (index) {
                              return Padding(
                                padding: const EdgeInsets.only(right: 5.0),
                                child: CustomSvgIcons(
                                  icon: (double.parse(details.rating) > index)
                                      ? SvgIcons.starIcon
                                      : SvgIcons.starIcon,
                                ),
                              );
                            }),
                          ),
                          5.wGap,
                          TextWidget(
                            textContent: '${details.rating} out of 5',
                            tStyle: themeData
                                .extension<TextStyleThemeExtension>()!
                                .regular14!,
                          ),
                        ],
                      ),
                      5.hGap,
                      15.hGap,
                      BlocBuilder<ReviewBloc, ReviewState>(
                          builder: (context, state) {
                        if (state is Reviews &&
                            state.data.reviewAndFeedbacks.isNotEmpty) {
                          ReviewAndFeedback reviewAndFeedback =
                              state.data.reviewAndFeedbacks.first;
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  TextWidget(
                                    textContent: ' (${details.feedbacksCount})',
                                    tStyle: themeData
                                        .extension<TextStyleThemeExtension>()!
                                        .bold14!,
                                  ),
                                ],
                              ),
                              5.hGap,
                              SizedBox(
                                height: 50.h,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        if (reviewAndFeedback.profilePicUrl !=
                                            null) ...[
                                          ClipOval(
                                            child: Image.network(
                                              reviewAndFeedback.profilePicUrl!,
                                              width: 40,
                                              height: 40,
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                        ] else ...[
                                          Container(
                                            height: 30.h,
                                            width: 30.w,
                                            decoration: const BoxDecoration(
                                              shape: BoxShape.circle,
                                              image: DecorationImage(
                                                image: AssetImage(
                                                    AssetsPath.profileimage),
                                              ),
                                            ),
                                          ),
                                        ],
                                        10.wGap,
                                        TextWidget(
                                          textContent: reviewAndFeedback.name,
                                          tStyle: themeData
                                              .extension<
                                                  TextStyleThemeExtension>()!
                                              .bold14!,
                                          overFlow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Row(
                                          children: List.generate(5, (index) {
                                            return Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 5.0),
                                              child: CustomSvgIcons(
                                                icon:
                                                    (reviewAndFeedback.rating >
                                                            index)
                                                        ? SvgIcons.starIcon
                                                        : SvgIcons.starIcon,
                                              ),
                                            );
                                          }),
                                        ),
                                        2.hGap,
                                        TextWidget(
                                          textContent:
                                              '${reviewAndFeedback.rating}',
                                          tStyle: themeData
                                              .extension<
                                                  TextStyleThemeExtension>()!
                                              .semiBold12!,
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              5.hGap,
                              TextWidget(
                                textContent: reviewAndFeedback.comments,
                                tStyle: themeData
                                    .extension<TextStyleThemeExtension>()!
                                    .regular14lightGrey!,
                              ),
                              15.hGap,
                              GestureDetector(
                                onTap: () => context.push(Routes.reviewScreen,
                                    extra: ReviewScreenArgs(
                                        productId: widget.args.productId)),
                                child: TextWidget(
                                  textContent: "View All Reviews",
                                  tStyle: themeData
                                      .extension<TextStyleThemeExtension>()!
                                      .semiBold12Gray!
                                      .copyWith(
                                        decoration: TextDecoration.underline,
                                      ),
                                ),
                              ),
                            ],
                          );
                        }
                        return const SizedBox();
                      }),
                      120.hGap,
                    ],
                  ),
                ),
              );
            }
            return const SizedBox();
          }),
        ),
        bottomSheet: BlocBuilder<ProductDetailsBloc, ProductDetailsState>(
            builder: (context, state) {
          if (state is ProductDetails) {
            favourite.value ??= state.details.favourite;
            return Container(
              height: 84.h,
              padding: EdgeInsets.symmetric(horizontal: 15.h, vertical: 10.h),
              decoration: BoxDecoration(
                color: themeData.extension<CustomColors>()!.blackColor.primary,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ValueListenableBuilder(
                      valueListenable: favourite,
                      builder: (context, value, _) {
                        return Container(
                          width: 51.w,
                          height: 48.h,
                          decoration: BoxDecoration(
                            borderRadius:
                                const BorderRadius.all(Radius.circular(8)),
                            border: Border.all(
                              color: themeData
                                  .extension<CustomColors>()!
                                  .grayColors
                                  .thirdColor!,
                            ),
                          ),
                          child: CustomSvgIcons(
                            onTap: () {
                              if (value == true) {
                                BlocProvider.of<FavouriteBloc>(context)
                                    .add(DeleteFavourite(
                                  productId: state.details.productId,
                                  getFavourite: false,
                                ));
                              } else {
                                BlocProvider.of<FavouriteBloc>(context)
                                    .add(AddFavourite(
                                  productId: state.details.productId,
                                ));
                              }
                            },
                            icon: (value == true)
                                ? SvgIcons.favFilledIcon
                                : SvgIcons.favIcon,
                            color: themeData
                                .extension<CustomColors>()!
                                .greenColors
                                .secondColor,
                          ),
                        );
                      }),
                  30.wGap,
                  if (state.details.inStock)
                    BlocBuilder<CartBloc, CartState>(
                      builder: (context, cartState) {
                        bool existsInCart = false;
                        if (cartState is Cart) {
                          existsInCart = cartState.data.cartItems.indexWhere(
                                  (c) => c.productId == widget.args.productId) >
                              -1;
                        }
                        return CommonElevatedButton(
                          width: 250.w,
                          height: 48.h,
                          label: existsInCart ? "Go To Cart" : "Add To Cart",
                          onPressed: () {
                            if (existsInCart) {
                              context.push(Routes.cartScreen,
                                  extra: CartScreenArgs(context: context));
                            } else {
                              BlocProvider.of<CartBloc>(context).add(
                                AddToCart(
                                    productId: widget.args.productId,
                                    variantId: state.selectedVariantId,
                                    quantity: 1),
                              );
                            }
                          },
                        );
                      },
                    ),
                  if (!state.details.inStock)
                    CommonElevatedButton(
                      width: 250.w,
                      height: 48.h,
                      label: "Out of Stock",
                      isDisable: true,
                    ),
                ],
              ),
            );
          }
          return const SizedBox();
        }),
      ),
    );
  }
}
