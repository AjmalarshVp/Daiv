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
            color: const Color(0xff67687c),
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
                      SizedBox(
                        height: 258,
                        child: PageView.builder(
                          itemCount: details.imagesUrl.length,
                          onPageChanged: (index) {
                            setState(() {
                              _currentIndex = index;
                            });
                          },
                          itemBuilder: (context, index) {
                            return Image.network(
                              widget.imagePath,
                              width: 343,
                              height: 245,
                              fit: BoxFit.contain,
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children:
                            List.generate(widget.imageUrls.length, (index) {
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 4.0),
                            width: _currentIndex == index ? 12.0 : 8.0,
                            height: 8.0,
                            decoration: BoxDecoration(
                              color: _currentIndex == index
                                  ? Color(0xFF8C5E26)
                                  : Colors.grey,
                              shape: BoxShape.circle,
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  widget.productName,
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const Spacer(),
                                SvgPicture.asset(
                                  SvgIcons.favIcon,
                                  height: 24,
                                  width: 24,
                                ),
                                const SizedBox(
                                  width: 20,
                                ),
                                SvgPicture.asset(
                                  SvgIcons.shareIcon,
                                  height: 24,
                                  width: 24,
                                ),
                              ],
                            ),
                            SizedBox(height: 8),
                            Text(
                              getProductDescription[widget.productName] ??
                                  'No description available',
                              style: const TextStyle(
                                fontSize: 14,
                                fontFamily: 'Manrope',
                                color: Color(0xFF67687C),
                              ),
                            ),
                            SizedBox(height: 8),
                            Row(
                              children: [
                                Row(
                                  children: List.generate(5, (index) {
                                    return SvgPicture.asset(
                                      index < widget.rating
                                          ? SvgIcons.starIcon
                                          : SvgIcons.vector,
                                      height: 12,
                                      width: 13,
                                    );
                                  }),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  widget.categoryText,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  widget.mrp,
                                  style: const TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  widget.price,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: Colors.black,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  widget.offer,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFFCD9738),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 8),
                            const Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  'Add Quantity',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                GestureDetector(
                                  onTap: decrementQuantity,
                                  child: Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.2),
                                          blurRadius: 4,
                                          offset: Offset(2, 2),
                                        ),
                                      ],
                                    ),
                                    child: const Center(
                                      child: Text(
                                        '-',
                                        style: TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Container(
                                  width: 60,
                                  height: 40,
                                  child: Center(
                                    child: Text(
                                      quantity.toString().padLeft(2, '0'),
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                GestureDetector(
                                  onTap: incrementQuantity,
                                  child: Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.2),
                                          blurRadius: 4,
                                          offset: Offset(2, 2),
                                        ),
                                      ],
                                    ),
                                    child: const Center(
                                      child: Text(
                                        '+',
                                        style: TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Check Delivery',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Container(
                                      width: 230,
                                      child: TextFormField(
                                        decoration: InputDecoration(
                                          border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide:
                                                BorderSide(color: Colors.grey),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide:
                                                BorderSide(color: Colors.grey),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      width: 70,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        boxShadow: [
                                          BoxShadow(
                                            color:
                                                Colors.white.withOpacity(0.3),
                                            spreadRadius: 2,
                                            blurRadius: 8,
                                            offset: const Offset(0, 3),
                                          ),
                                        ],
                                      ),
                                      child: const Center(
                                        child: Text(
                                          'Check',
                                          style: TextStyle(
                                            color: Color(0xFFACAEC3),
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    SvgPicture.asset(
                                      SvgIcons.box,
                                      height: 16.0,
                                      width: 16.0,
                                    ),
                                    SizedBox(width: 8),
                                    const Text(
                                      'Expected Delivery by 7 days',
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Color(0xff67687C),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 24),
                                const Text(
                                  'Product Description',
                                  style: TextStyle(
                                    fontSize: 24,
                                    color: Colors.black,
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
              );
            }
            return const SizedBox();
          }),
        ),
        bottomSheet: BlocBuilder<ProductDetailsBloc, ProductDetailsState>(
            builder: (context, state) {
          if (state is ProductDetails) {
            favourite.value ??= state.details.isFavourite;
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
