import 'package:daiv/config/ui_themes/style/custom_colors.dart';
import 'package:daiv/module/store/cart/presentation/bloc/cart_bloc.dart';
import 'package:daiv/module/store/cart/presentation/screens/arguments/cart_screen_args.dart';
import 'package:daiv/module/store/cart/presentation/widgets/cart_icon.dart';
import 'package:daiv/module/store/favourite/domain/repositories/favourite_api_impl.dart';
import 'package:daiv/module/store/favourite/presentation/bloc/favourite_bloc.dart';
import 'package:daiv/module/store/favourite/presentation/screens/arguments/favourite_screen_args.dart';
import 'package:daiv/module/store/product_details/data/model/product_details_model.dart';
import 'package:daiv/module/store/product_details/domain/repositories/product_details_api_impl.dart';
import 'package:daiv/module/store/product_details/presentation/bloc/product_details_bloc.dart';
import 'package:daiv/module/store/products/presentation/bloc/products/products_bloc.dart'
    show ProductsBloc;
import 'package:daiv/module/store/review/data/model/review_model.dart';
import 'package:daiv/module/store/review/domain/repositories/review_api_impl.dart';
import 'package:daiv/module/store/review/presentation/bloc/review_bloc.dart';
import 'package:daiv/module/store/review/presentation/screens/arguments/review_screen_args.dart';
import 'package:daiv/module/store/review/presentation/widget/review_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../store_module/presentation/widget/similar_product_widget.dart';
import '../../../products/domain/repositories/product_api_impl.dart'
    show ProductApiImpl;
import 'arguments/product_details_screen_args.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key, required this.args});

  final ProductDetailsScreenArgs args;

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  final ValueNotifier<bool?> favourite = ValueNotifier(false);

  BuildContext? favouriteContext;

  int _currentIndex = 0;
  ValueNotifier<bool> viewAllReview = ValueNotifier<bool>(false);
  ValueNotifier<int> quantity = ValueNotifier<int>(1);
  bool existsInCart = false;

  // bool isFav = false;
  bool isFav = false;
  bool _isSharing = false;
  final ProductsBloc productsBloc = ProductsBloc(productApi: ProductApiImpl());

  void decrementQuantity() {
    if (quantity.value > 1) {
      quantity.value--;
    }
    BlocProvider.of<CartBloc>(context).add(
      AddToCart(
        productId: widget.args.productId ?? 0,
        quantity: quantity.value,
        productType: widget.args.productType ?? "",
      ),
    );
  }

  void incrementQuantity() {
    quantity.value++;
    BlocProvider.of<CartBloc>(context).add(
      AddToCart(
        productId: widget.args.productId ?? 0,
        quantity: quantity.value,
        productType: widget.args.productType ?? "",
      ),
    );
  }

  void _showOutOfStockSnackBar() {
    CustomSnackBar(
      context: context,
      message: "Oops! Out of Stock",
    ).showWarning();
  }

  void _showMaxLimitSnackBar() {
    CustomSnackBar(
      context: context,
      message: "Oops! Reached Max Limit",
    ).showWarning();
  }

  late ProductDetailsBloc detailsBloc;

  @override
  void initState() {
    detailsBloc = ProductDetailsBloc(productDetailsApi: ProductDetailsApiImpl())
      ..add(GetProductDetails(
          productId: widget.args.productId,
          productType: widget.args.productType));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    print("HELLO THIS IS PRODUXCT TYPE: ${widget.args.productType}");
    final themeData = Theme.of(context);

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: detailsBloc),
        // BlocProvider(create: (BuildContext context) => detailsBloc),
        BlocProvider(
            create: (BuildContext context) =>
                FavouriteBloc(favouriteApi: FavouriteApiImpl())),
        BlocProvider(
            create: (BuildContext context) =>
                ReviewBloc(reviewApi: ReviewApiImpl())
                  ..add(GetReviews(
                    productId: widget.args.productId,
                    productType: widget.args.productType,
                  ))),
        BlocProvider.value(
            value: BlocProvider.of<CartBloc>(widget.args.context!)),
      ],
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          if (!didPop) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              context.pop(true);
            });
          }
        },
        child: SafeArea(
          top: false,
          child: CustomScaffold(
            appBar: CustomAppBar(
                leadingWidget: BackButton(
                  onPressed: () {
                    context.pop(true);
                    // widget.args.productsBloc?.add(
                    //     GetProductsByCategory(categoryId: 7, isProduct: true));
                    // context.pop();
                  },
                ),
                title: '',
                action: [
                  CustomSvgIcons(
                    onTap: () {},
                    icon: SvgIcons.searchIcon,
                  ),
                  20.wGap,
                  CustomSvgIcons(
                    onTap: () {
                      context
                          .push(Routes.eCommFavouriteScreen,
                              extra: FavouriteScreenArgs(
                                context: favouriteContext,
                                bloc: productsBloc,
                              ))
                          .then(
                        (value) {
                          print(".........calling.........");
                          print(".........calling.........");
                          print(".........calling.........");
                          print(".........calling.........");

                          detailsBloc.add(
                            GetProductDetails(
                              productId: widget.args.productId,
                              productType: widget.args.productType,
                            ),
                          );

                          // detailsBloc.close(); // dispose old bloc
                          // detailsBloc = ProductDetailsBloc(
                          //     productDetailsApi: ProductDetailsApiImpl())
                          //   ..add(GetProductDetails(
                          //       productId: widget.args.productId,
                          //       productType: widget.args.productType));
                        },
                      );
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
                    BlocProvider.of<FavouriteBloc>(widget.args.context!).add(
                        NotifyFavouriteDeleted(productId: state.productId));
                  }
                }
              },
              child: BlocBuilder<ProductDetailsBloc, ProductDetailsState>(
                  builder: (context, state) {
                print("..............Flutterstate.......$state");
                print("..............state.......$state");
                print("..............state.......$state");
                favouriteContext = context;

                if (state is ProductDetails) {
                  print(
                      "....state.details.favourite.....${state.details.favourite}");
                  print(".........${state.details.favourite}");
                  print(".........${state.details.favourite}");
                  print(".........${state.details.favourite}");

                  print("......fromApi");
                  print("......fromApi");
                  print("......fromApi");
                  print(state.isFav);
                  print(state.isFav);
                  print(state.isFav);
                  print(state.isFav);
                  ProductDetailsModel details = state.details;
                  // if (favourite.value == null) {

                  favourite.value = details.favourite ?? false;
                  // }
                  // isFav = details.favourite ?? false;
                  bool showOff = details.sellingPrice! < details.mrp!;
                  quantity.value =
                      details.quantity == 0 ? 1 : details.quantity ?? 1;

                  return SafeArea(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 258,
                              child: PageView.builder(
                                itemCount: details.imageUrls!.length,
                                onPageChanged: (index) {
                                  setState(() {
                                    _currentIndex = index;
                                  });
                                },
                                itemBuilder: (context, index) {
                                  return Image.network(
                                    details.imageUrls![index],
                                    width: 343,
                                    height: 245,
                                    fit: BoxFit.contain,
                                    errorBuilder: (context, _, __) {
                                      return const SizedBox();
                                    },
                                    loadingBuilder: (context, child, __) {
                                      return SizedBox(
                                        child: child,
                                      );
                                    },
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(details.imageUrls!.length,
                                  (index) {
                                return AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 4.0),
                                  width: _currentIndex == index ? 12.0 : 8.0,
                                  height: 8.0,
                                  decoration: BoxDecoration(
                                    color: _currentIndex == index
                                        ? const Color(0xFF8C5E26)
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
                                      Expanded(
                                        child: Text(
                                          details.name ?? "",
                                          style: const TextStyle(
                                              fontSize: 22,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black,
                                              fontFamily: "CabinetGrotesk"),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      BlocListener<FavouriteBloc,
                                          FavouriteState>(
                                        listener: (context, state) {
                                          if (state is FavouriteAdded) {
                                            if (state.isAdded) {
                                              // isFav = true;
                                              favourite.value = true;
                                            } else {
                                              // isFav = false;
                                              favourite.value = false;
                                            }
                                          }
                                        },
                                        child: BlocBuilder<FavouriteBloc,
                                            FavouriteState>(
                                          builder: (context, state) {
                                            return GestureDetector(
                                              onTap: () {
                                                context
                                                    .read<FavouriteBloc>()
                                                    .add(AddFavourite(
                                                      productId:
                                                          details.id ?? 0,
                                                      productType:
                                                          details.productType ??
                                                              "",
                                                    ));
                                              },
                                              child: ValueListenableBuilder(
                                                  valueListenable: favourite,
                                                  builder: (context, value, _) {
                                                    return SvgPicture.asset(
                                                      (value ?? false)
                                                          ? SvgIcons
                                                              .favFilledIcon
                                                          : SvgIcons.favIcon,
                                                      height: 20,
                                                      width: 20,
                                                    );
                                                  }),
                                            );
                                          },
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 20,
                                      ),
                                      //links and all need to update
                                      GestureDetector(
                                        onTap: () async {
                                          // Prevent multiple taps
                                          if (_isSharing) return;

                                          _isSharing = true;

                                          try {
                                            String shareMessage = '''
                                              ${details.name ?? "Product"}
                                              Price: ₹${details.sellingPrice?.toStringAsFixed(2)}
                                              ${details.description ?? ""}
                                              '''
                                                .trim();

                                            // If you want to include the product image
                                            if (details.imageUrls != null &&
                                                details.imageUrls!.isNotEmpty) {
                                              await Share.shareUri(
                                                Uri.parse(
                                                    details.imageUrls!.first),
                                              );
                                            } else {
                                              await Share.share(shareMessage);
                                            }
                                          } catch (e) {
                                            if (context.mounted) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                const SnackBar(
                                                  content:
                                                      Text('Unable to share'),
                                                  duration:
                                                      Duration(seconds: 2),
                                                ),
                                              );
                                            }
                                          } finally {
                                            // Reset the flag after sharing is complete
                                            _isSharing = false;
                                          }
                                        },
                                        child: SvgPicture.asset(
                                          SvgIcons.shareIcon,
                                          height: 20,
                                          width: 20,
                                        ),
                                      ),
                                    ],
                                  ),
                                  8.hGap,
                                  Text(
                                    details.description ?? "",
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF67687C),
                                    ),
                                  ),
                                  8.hGap,
                                  Row(
                                    children: [
                                      details.averageRating == null
                                          ? SvgPicture.asset(
                                              SvgIcons.vector,
                                              height: 12,
                                              width: 13,
                                            )
                                          : Row(
                                              children:
                                                  List.generate(5, (index) {
                                                return SvgPicture.asset(
                                                  index < details.averageRating!
                                                      ? SvgIcons.starIcon
                                                      : SvgIcons.vector,
                                                  height: 12,
                                                  width: 13,
                                                );
                                              }),
                                            ),
                                      const SizedBox(width: 8),
                                      Text(
                                        details.averageRating == null
                                            ? "0"
                                            : details.averageRating.toString(),
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                  8.hGap,
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(
                                        "₹${details.sellingPrice!.toStringAsFixed(2)}",
                                        style: const TextStyle(
                                            fontSize: 22,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                            fontFamily: "CabinetGrotesk"),
                                      ),
                                      if (showOff) ...[
                                        10.wGap,
                                        Text(
                                          "MRP: ₹${details.mrp}",
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: Colors.black,
                                            decoration:
                                                TextDecoration.lineThrough,
                                          ),
                                        ),
                                        10.wGap,
                                        Text(
                                          "${state.off}% OFF",
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFFCD9738),
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                  8.hGap,
                                  //const SizedBox(height: 3),
                                  // Row(
                                  //   children: [
                                  //     Expanded(
                                  //       // width: 240,
                                  //       child: CustomTextField(
                                  //         label: "Check Delivery",
                                  //         keyboardType: TextInputType.number,
                                  //         maxLength: 6,
                                  //       ),
                                  //     ),
                                  //     8.wGap,
                                  //     Padding(
                                  //       padding: EdgeInsets.only(top: 15.h),
                                  //       child: Container(
                                  //         width: 95.w,
                                  //         height: 50,
                                  //         decoration: BoxDecoration(
                                  //           borderRadius:
                                  //               BorderRadius.circular(12),
                                  //           gradient:
                                  //               const LinearGradient(colors: [
                                  //             Color(0xffAE6F29),
                                  //             Color(0xffF2CF66),
                                  //             Color(0xffFFD55D),
                                  //             Color(0xffCD9738),
                                  //           ]),
                                  //           boxShadow: [
                                  //             BoxShadow(
                                  //               color: Colors.white
                                  //                   .withOpacity(0.3),
                                  //               spreadRadius: 2,
                                  //               blurRadius: 8,
                                  //               offset: const Offset(0, 3),
                                  //             ),
                                  //           ],
                                  //         ),
                                  //         child: const Center(
                                  //           child: Text(
                                  //             'Check',
                                  //             style: TextStyle(
                                  //               // color: Color(0xFFACAEC3),
                                  //               fontSize: 14,
                                  //               fontWeight: FontWeight.w700,
                                  //             ),
                                  //           ),
                                  //         ),
                                  //       ),
                                  //     ),
                                  //   ],
                                  // ),
                                  Row(
                                    children: [
                                      SvgPicture.asset(
                                        SvgIcons.box,
                                        height: 16.0,
                                        width: 16.0,
                                      ),
                                      const SizedBox(width: 8),
                                      const Text(
                                        'Expected Delivery by 7 days',
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Color(0xff67687C),
                                        ),
                                      ),
                                    ],
                                  ),
                                  14.hGap,
                                  // if (details.inStock) ...[
                                  const Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Add Quantity',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                  16.hGap,
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      GestureDetector(
                                        onTap: decrementQuantity,
                                        child: Container(
                                          width: 35.w,
                                          height: 35.w,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black
                                                    .withOpacity(0.2),
                                                blurRadius: 4,
                                                offset: const Offset(2, 2),
                                              ),
                                            ],
                                          ),
                                          child: const Center(
                                            child: Text(
                                              '-',
                                              style: TextStyle(
                                                fontSize: 20,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.black,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      12.wGap,
                                      ValueListenableBuilder(
                                          valueListenable: quantity,
                                          builder: (context, value, _) {
                                            String total = "${quantity.value}";
                                            return SizedBox(
                                              width: 35.w,
                                              height: 35.w,
                                              child: Center(
                                                child: Text(
                                                  quantity.value
                                                      .toString()
                                                      .padLeft(2, '0'),
                                                  style: const TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ),
                                            );
                                          }),
                                      12.wGap,
                                      ValueListenableBuilder(
                                          valueListenable: quantity,
                                          builder: (context, value, _) {
                                            String total = "${quantity.value}";
                                            return GestureDetector(
                                              onTap: quantity.value >=
                                                      details.totalStock!
                                                  ? () =>
                                                      _showOutOfStockSnackBar()
                                                  : quantity.value == 5
                                                      ? _showMaxLimitSnackBar
                                                      : incrementQuantity,
                                              child: Container(
                                                width: 35.w,
                                                height: 35.w,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: Colors.black
                                                          .withOpacity(0.2),
                                                      blurRadius: 4,
                                                      offset:
                                                          const Offset(2, 2),
                                                    ),
                                                  ],
                                                ),
                                                child: const Center(
                                                  child: Text(
                                                    '+',
                                                    style: TextStyle(
                                                      fontSize: 24,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            );
                                          }),
                                    ],
                                  ),
                                  1.hGap,
                                  // ],
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      24.hGap,
                                      const Text(
                                        'Product Description',
                                        style: TextStyle(
                                            fontSize: 20,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                            fontFamily: "CabinetGrotesk"),
                                      ),
                                      10.hGap,
                                      Row(
                                        children: [
                                          const Text(
                                            'Units :',
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          40.wGap,
                                          Text(
                                            "${details.packUnitVolume} ${details.unit}",
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                      15.hGap,
                                      const Text(
                                        'Description About Product',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      8.hGap,
                                      Text(
                                        details!.description!,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.normal,
                                        ),
                                      ),
                                      15.hGap,
                                      const Text(
                                        'Additional Information',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      8.hGap,
                                      Text(
                                        details.description ?? "",
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.normal,
                                        ),
                                      ),
                                      20.hGap,
                                      const Text(
                                        'Reviews',
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontFamily: "CabinetGrotesk",
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: 0),
                                      BlocProvider(
                                        create: (BuildContext context) =>
                                            ReviewBloc(
                                                reviewApi: ReviewApiImpl())
                                              ..add(GetReviews(
                                                productId: details.id!,
                                                productType:
                                                    details.productType ?? "",
                                              )),
                                        child: BlocBuilder<ReviewBloc,
                                                ReviewState>(
                                            builder: (context, state) {
                                          if (state is Reviews) {
                                            List<ReviewAndFeedback> review =
                                                state.data.reviewAndFeedbacks;

                                            viewAllReview.value =
                                                review.length > 3;

                                            int length = review.length > 3
                                                ? 3
                                                : review.length;

                                            return review.isEmpty
                                                ? Text("No Review yet")
                                                : ListView.builder(
                                                    shrinkWrap: true,
                                                    physics:
                                                        const NeverScrollableScrollPhysics(),
                                                    itemCount: length,
                                                    itemBuilder:
                                                        (context, index) {
                                                      return Column(
                                                        children: [
                                                          ReviewWidget(
                                                            reviewerName:
                                                                review[index]
                                                                    .name,
                                                            reviewText:
                                                                review[index]
                                                                    .comments,
                                                            rating:
                                                                review[index]
                                                                    .rating,
                                                            reviewDate: '',
                                                            profilePic: review[
                                                                    index]
                                                                .profilePicUrl,
                                                          ),
                                                          16.hGap,
                                                        ],
                                                      );
                                                    },
                                                  );
                                          }
                                          return const SizedBox();
                                        }),
                                      ),
                                      ValueListenableBuilder(
                                          valueListenable: viewAllReview,
                                          builder: (context, value, _) {
                                            if (value) {
                                              return Align(
                                                alignment:
                                                    Alignment.centerRight,
                                                child: TextButton(
                                                  onPressed: () {},
                                                  style: TextButton.styleFrom(
                                                    padding: EdgeInsets.zero,
                                                    minimumSize:
                                                        const Size(0, 0),
                                                    tapTargetSize:
                                                        MaterialTapTargetSize
                                                            .shrinkWrap,
                                                  ),
                                                  child: GestureDetector(
                                                    onTap: () {
                                                      context.push(
                                                          Routes.reviewScreen,
                                                          extra:
                                                              ReviewScreenArgs(
                                                            productId:
                                                                details.id!,
                                                            productType: details
                                                                    .productType ??
                                                                "",
                                                          ));
                                                    },
                                                    child: const Text(
                                                      "View All Reviews",
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                        color: Colors.brown,
                                                        decoration:
                                                            TextDecoration
                                                                .underline,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            } else {
                                              return const SizedBox();
                                            }
                                          }),
                                      const SizedBox(height: 12),
                                      const Text(
                                        'Similar Products',
                                        style: TextStyle(
                                            fontSize: 19,
                                            color: Colors.black,
                                            fontFamily: "CabinetGrotesk",
                                            fontWeight: FontWeight.bold),
                                      ),
                                      15.hGap,
                                      SizedBox(
                                        height: 110.h,
                                        child: ListView.builder(
                                          scrollDirection: Axis.horizontal,
                                          itemCount: state.details
                                                  .similarProducts?.length ??
                                              0,
                                          itemBuilder: (context, index) {
                                            return Padding(
                                              padding: EdgeInsets.only(
                                                  right: 10.0.w),
                                              child: SimilarProducts(
                                                productName: state
                                                        .details
                                                        .similarProducts?[index]
                                                        .productName ??
                                                    "",
                                                rating: state
                                                        .details
                                                        .similarProducts?[index]
                                                        .noOfRatings!
                                                        .toInt() ??
                                                    0,
                                                productPrize: state
                                                        .details
                                                        .similarProducts?[index]
                                                        .sellingPrice
                                                        .toString() ??
                                                    "",
                                                image: state
                                                        .details
                                                        .similarProducts?[index]
                                                        .thumbnailUrl ??
                                                    "",
                                                productRating: state
                                                        .details
                                                        .similarProducts?[index]
                                                        .averageRatings
                                                        .toString() ??
                                                    "",
                                                onTap: () {
                                                  context.push(
                                                      Routes
                                                          .productDetailsScreen,
                                                      extra:
                                                          ProductDetailsScreenArgs(
                                                        productId: state
                                                                .details
                                                                .similarProducts?[
                                                                    index]
                                                                .id ??
                                                            0,
                                                        context: context,
                                                        productType: state
                                                                .details
                                                                .similarProducts?[
                                                                    index]
                                                                .productType ??
                                                            "",
                                                        // categoryId: 7,
                                                        // productsBloc: widget.bloc,
                                                      ));
                                                },
                                                productData: state.details
                                                            .similarProducts?[
                                                        index] ??
                                                    SimilarProduct(),
                                                onFavUpdated: () {
                                                  // productsBloc.add(
                                                  //     GetProductsBySubCategory(
                                                  //         subCategoryId: widget
                                                  //             .args
                                                  //             .subCategoryId,
                                                  //         categoryId: widget
                                                  //             .args.category));
                                                },
                                                favList: state
                                                    .details.similarProducts!
                                                    .where((item) =>
                                                        item.favourite == true)
                                                    .map((item) => item.id ?? 0)
                                                    .toList(),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                      120.hGap,
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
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

                print("........ favourite.value${favourite.value}");
                print("........ favourite.value${favourite.value}");
                print("........ favourite.value${favourite.value}");
                print("........ favourite.value${favourite.value}");
                return Container(
                  height: 94.h,
                  padding:
                      EdgeInsets.symmetric(horizontal: 15.h, vertical: 10.h),
                  decoration: BoxDecoration(
                    color:
                        themeData.extension<CustomColors>()!.blackColor.primary,
                    border: const Border(
                      top: BorderSide(
                        color: Color(0xffDFE2E8),
                      ),
                    ),
                  ),
                  child: BlocBuilder<CartBloc, CartState>(
                    builder: (context, cartState) {
                      existsInCart = false;
                      // if (cartState is Cart) {
                      //   existsInCart = true;
                      // }
                      if (cartState is Cart) {
                        existsInCart = cartState.data.cartItems.indexWhere(
                                (c) => c.productId == widget.args.productId) >
                            -1;
                      }
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          if (state.details.totalStock != 0)
                            Container(
                              height: 68.h,
                              width: 75.w,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  gradient: LinearGradient(
                                      // begin: Alignment.topCenter,
                                      // end: Alignment.bottomCenter,
                                      colors: [
                                        // Color(0xffF3F1EB),
                                        const Color(0xffFA6D00),

                                        const Color(0xff7F0000)
                                            .withOpacity(0.8),
                                      ])),
                              child: CustomSvgIcons(
                                icon: existsInCart
                                    ? SvgIcons.addedToCart
                                    : SvgIcons.addToCartIcon,
                                height: existsInCart ? 55.w : 30.w,
                                onTap: () {
                                  if (existsInCart) {
                                    context.push(Routes.cartScreen,
                                        extra:
                                            CartScreenArgs(context: context));
                                  } else {
                                    BlocProvider.of<CartBloc>(context).add(
                                      AddToCart(
                                          productId: state.details.id ?? 0,
                                          quantity: quantity.value,
                                          productType:
                                              state.details.productType ?? ""),
                                    );
                                  }
                                },
                              ),
                            ),
                          // ValueListenableBuilder(
                          //     valueListenable: quantity,
                          //     builder: (context, value, _) {
                          //       String total =
                          //           "₹${state.details.sellingPrice! * quantity.value}";
                          //       return Text(
                          //         total,
                          //         style: const TextStyle(
                          //             fontSize: 24,
                          //             color: Colors.black,
                          //             fontWeight: FontWeight.bold),
                          //       );
                          //     }),
                          // if (state.details.inStock)
                          15.wGap,
                          // BlocBuilder<CartBloc, CartState>(
                          //   builder: (context, cartState) {
                          //     bool existsInCart = false;
                          //     if (cartState is Cart) {
                          //       existsInCart = cartState.data.cartItems.indexWhere(
                          //               (c) =>
                          //                   c.productId == widget.args.productId) >
                          //           -1;
                          //     }
                          //     return

                          if (state.details.totalStock != 0)
                            Expanded(
                              child: CommonElevatedButton(
                                // width: 230.w,
                                height: 68.h,
                                label: "Buy Now",
                                // existsInCart ? "Go To Cart" : "Add To Cart",
                                onPressed: () {
                                  //
                                  // BlocProvider.of<CartBloc>(context).add(
                                  //   AddToCart(
                                  //       productId: state.details.id ?? 0,
                                  //       quantity: quantity.value,
                                  //       productType:
                                  //           state.details.productType ?? ""),
                                  // );
                                  // context.push(Routes.cartScreen,
                                  //     extra: CartScreenArgs(context: context));

                                  if (existsInCart) {
                                    context.push(Routes.cartScreen,
                                        extra:
                                            CartScreenArgs(context: context));
                                  } else {
                                    BlocProvider.of<CartBloc>(context).add(
                                      AddToCart(
                                          productId: state.details.id ?? 0,
                                          quantity: quantity.value,
                                          productType:
                                              state.details.productType ?? ""),
                                    );
                                    context.push(Routes.cartScreen,
                                        extra:
                                            CartScreenArgs(context: context));
                                  }
                                },
                              ),
                            ),
                          //   },
                          // ),
                          if (state.details.totalStock == 0)
                            Expanded(
                              child: CommonElevatedButton(
                                // width: 250.w,
                                height: 68.h,
                                label: "Out of Stock",
                                isDisable: true,
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                );
              }
              return const SizedBox();
            }),
          ),
        ),
      ),
    );
  }
}
