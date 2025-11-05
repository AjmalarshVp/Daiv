import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/favourites/presentation/bloc/fav_bloc.dart';
import 'package:daiv/module/store/cart/presentation/bloc/cart_bloc.dart';
import 'package:daiv/module/store/favourite/domain/repositories/favourite_api_impl.dart';
import 'package:daiv/module/store/product_details/presentation/screens/arguments/product_details_screen_args.dart';
import 'package:daiv/module/store/products/data/model/products_model.dart';
import 'package:daiv/module/store/products/presentation/bloc/products/products_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_border_widget.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart'
    show CustomSnackBar;
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../../favourite/presentation/bloc/favourite_bloc.dart';

class ProductGridsWidget extends StatefulWidget {
  const ProductGridsWidget({
    super.key,
    required this.data,
    this.isScrollable = false,
    required this.bloc,
    required this.favList,
    required this.context,
    this.onFavUpdated,
  });

  final ProductListModel data;
  final bool isScrollable;
  final ProductsBloc bloc;
  final List<int> favList;
  final BuildContext context;
  final Function()? onFavUpdated;

  @override
  State<ProductGridsWidget> createState() => _ProductGridsWidgetState();
}

class _ProductGridsWidgetState extends State<ProductGridsWidget> {
  bool isFav = false;
  List<int> quantityList = [];

  // int quantity = 0;

  // List<int> favList = [];
  late FavouriteBloc favBloc;

  @override
  void initState() {
    print("..........yuppppppworking");
    favBloc = FavouriteBloc(favouriteApi: FavouriteApiImpl());
    quantityList = [];

    quantityList =
        widget.data.content!.map((e) => e.numberOfItemsInCart ?? 0).toList();

    print("....list...>$quantityList");
    // favList = [];
    // favList = widget.favList ?? [];

    // widget.data.content!
    //     .where((item) => item.favourite == true)
    //     .map((item) => item.productId)
    //     .toList();
    // favList.addAll(widget.data.content!
    //     .where((item) => item.favourite == true)
    //     .map((item) => item.productId));
    super.initState();
  }

  // @override
  // void didChangeDependencies() {
  //
  //   super.didChangeDependencies();
  //
  //   quantityList =
  //       widget.data.content!.map((e) => e.numberOfItemsInCart ?? 0).toList();
  // }

  @override
  void didUpdateWidget(covariant ProductGridsWidget oldWidget) {
    print("..........yuppppppworking......3");

    super.didUpdateWidget(oldWidget);

    if (oldWidget.data != widget.data) {
      quantityList =
          widget.data.content!.map((e) => e.numberOfItemsInCart ?? 0).toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return BlocProvider(
      create: (context) => favBloc,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: widget.data.content!.isEmpty
            ? const Center(
                child: Text("No Product"),
              )
            : GridView.builder(
                physics: (widget.isScrollable)
                    ? null
                    : const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.51,
                ),
                itemCount: widget.data.content!.length,
                itemBuilder: (BuildContext, index) {
                  ProductOverview product = widget.data.content![index];

                  bool showOff = product.sellingPrice < product.mrp;

                  String off = (((product.mrp - product.sellingPrice) * 100) /
                          product.mrp)
                      .ceil()
                      .toString();
                  // int quantity =
                  //     widget.data.content![index].numberOfItemsInCart ?? 0;

                  return Container(
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            CustomPaint(
                              painter: GradientBorderPainter(),
                              child: GestureDetector(
                                onTap: () async {
                                  final result = await context.push(
                                      Routes.productDetailsScreen,
                                      extra: ProductDetailsScreenArgs(
                                        productId: product.productId,
                                        context: context,
                                        productType: product.productType,
                                      ));

                                  if (result == true &&
                                      widget.onFavUpdated != null) {
                                    widget.onFavUpdated!();
                                  }
                                },
                                // >
                                // context.push(Routes.productDetailsScreen,
                                //     extra: ProductDetailsScreenArgs(
                                //       productId: product.productId,
                                //       context: context,
                                //       productType: product.productType,
                                //       // categoryId: 7,
                                //       // productsBloc: widget.bloc,
                                //     )),
                                child: Container(
                                  color: Colors.transparent,
                                  height: 275.h,
                                  width: 162.w,
                                  child: Padding(
                                    padding:
                                        EdgeInsets.only(left: 10.w, top: 10.w),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.only(right: 10.w),
                                          child: Container(
                                            height: 165.h,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              image: DecorationImage(
                                                  image: NetworkImage(
                                                    product.imageUrl,
                                                  ),
                                                  fit: BoxFit.fill),
                                            ),
                                            // height: 130.h,
                                            // width: 138.w,
                                            // child: Image.network(
                                            //   product.imageUrl,
                                            //   fit: BoxFit.fill,
                                            //   errorBuilder: (context, _, __) {
                                            //     return const SizedBox();
                                            //   },
                                            //   loadingBuilder: (context, child, __) {
                                            //     return SizedBox(
                                            //       child: child,
                                            //     );
                                            //   },
                                            // ),
                                          ),
                                        ),
                                        10.hGap,
                                        Text(
                                          product.productName,
                                          style: const TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.black,
                                              fontFamily: "Manrope"),
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                        ),
                                        Row(
                                          children: [
                                            SvgPicture.asset(
                                              SvgIcons.starIcon,
                                              height: 16,
                                              width: 16,
                                              fit: BoxFit.cover,
                                            ),
                                            Text(
                                              product.rating == null
                                                  ? " 0 "
                                                  : "  ${product.rating} ",
                                              style: const TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xffACAEC3),
                                              ),
                                            ),
                                            Text(
                                              "(${product.ratingCount}) Ratings",
                                              style: const TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xffACAEC3),
                                              ),
                                            ),
                                          ],
                                        ),
                                        4.hGap,
                                        Row(
                                          children: [
                                            Text(
                                              "₹${product.sellingPrice}",
                                              style: const TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.black,
                                                  fontFamily: "CabinetGrotesk"),
                                            ),
                                            if (showOff) ...[
                                              3.wGap,
                                              Text(
                                                "₹${product.mrp.toStringAsFixed(0)}",
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                    color: Color(0xff8D8E9F),
                                                    decoration: TextDecoration
                                                        .lineThrough,
                                                    fontFamily: "Manrope"),
                                              ),
                                              2.wGap,
                                              Text(
                                                "$off% OFF",
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w600,
                                                    color: Color(0xFFCD9738),
                                                    fontFamily:
                                                        "CabinetGrotesk"),
                                              ),
                                            ]
                                          ],
                                        ),
                                        5.hGap,
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              top: 20,
                              right: 20,
                              child: GestureDetector(
                                onTap: () {
                                  // BlocProvider.of<FavouriteBloc>(context)
                                  //     .add(AddFavourite(
                                  //   productId: product.productId,
                                  //   productType: product.productType,
                                  // ));

                                  favBloc.add(AddFavourite(
                                      productId: product.productId,
                                      productType: product.productType));


                                  setState(() {
                                    isFav = !isFav;
                                     widget.onFavUpdated!();
                                  });
                                  // favBloc.add(AddFavourite(
                                  //     productId: product.productId,
                                  //     productType: product.productType));
                                },
                                child:
                                    BlocListener<FavouriteBloc, FavouriteState>(
                                  listener: (context, state) {
                                    if (state is FavouriteAdded) {
                                      if (state.isAdded) {
                                        widget.favList?.add(state.productId);
                                      } else {
                                        widget.favList?.remove(state.productId);
                                      }
                                    } else if (state is FavouriteError) {
                                      // Optionally show error
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                            content: Text(state.errorMessage)),
                                      );
                                    }
                                  },
                                  child: BlocBuilder<FavouriteBloc,
                                      FavouriteState>(
                                    builder: (context, state) {
                                      return SvgPicture.asset(
                                        product.favourite
                                        // isFav
                                        // widget.favList!
                                        //         .contains(product.productId)
                                            ? SvgIcons.favFilledIcon
                                            : SvgIcons.favIcon,
                                        height: 20,
                                        width: 20,
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        15.hGap,
                        // ProductCartButton(
                        //   product: widget.data.content![index],
                        //   context: widget.context,
                        // ),

                        product.totalStock == 0
                            ? CommonElevatedButton(
                                label: 'Out Of Stock',
                                width: 159.w,
                                height: 40.h,
                                isDisable: true,
                                labelTStyle: const TextStyle(
                                    fontSize: 14, color: Colors.white),
                              )
                            : quantityList[index] == 0
                                ? CommonElevatedButton(
                                    label: 'Add to Bag',
                                    width: 159.w,
                                    height: 40.h,
                                    labelTStyle: const TextStyle(
                                        fontSize: 14,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600),
                                    onPressed: () {
                                      setState(() {
                                        quantityList[index] = 1;
                                      });

                                      BlocProvider.of<CartBloc>(widget.context)
                                          .add(
                                        AddToCart(
                                          productId: product.productId ?? 0,
                                          quantity: quantityList[index],
                                          productType:
                                              product.productType ?? "",
                                        ),
                                      );

                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: const Row(
                                            children: [
                                              Icon(Icons.check_circle,
                                                  color: Colors.white),
                                              SizedBox(width: 12),
                                              Expanded(
                                                child: Text(
                                                  "Added to cart",
                                                  style:
                                                      TextStyle(fontSize: 12),
                                                ),
                                              ),
                                            ],
                                          ),
                                          behavior: SnackBarBehavior.floating,
                                          backgroundColor:
                                              const Color(0xffFA6D00),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 16, vertical: 12),
                                          duration: const Duration(seconds: 2),
                                          elevation: 8,
                                        ),
                                      );
                                    },
                                  )
                                : Container(
                                    width: 159,
                                    height: 40,
                                    decoration: const BoxDecoration(
                                      color: Colors.transparent,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        /// Minus Button
                                        GestureDetector(
                                          onTap: () {
                                            if (quantityList[index] > 0) {
                                              setState(() {
                                                quantityList[index]--;
                                              });

                                              BlocProvider.of<CartBloc>(context)
                                                  .add(
                                                AddToCart(
                                                  productId:
                                                      product.productId ?? 0,
                                                  quantity: quantityList[index],
                                                  productType:
                                                      product.productType ?? "",
                                                ),
                                              );

                                              if (quantityList[index] == 0) {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  SnackBar(
                                                    content: const Row(
                                                      children: [
                                                        Icon(Icons.check_circle,
                                                            color:
                                                                Colors.white),
                                                        SizedBox(width: 12),
                                                        Expanded(
                                                          child: Text(
                                                            "Removed",
                                                            style: TextStyle(
                                                                fontSize: 12),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    behavior: SnackBarBehavior
                                                        .floating,
                                                    backgroundColor:
                                                        Colors.grey.shade600,
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12),
                                                    ),
                                                    margin: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 10,
                                                        vertical: 10),
                                                    duration: const Duration(
                                                        seconds: 2),
                                                    elevation: 8,
                                                  ),
                                                );
                                              }
                                            }
                                          },
                                          child: CustomPaint(
                                            painter: GradientBorderPainter(),
                                            child: const SizedBox(
                                              width: 35,
                                              height: 35,
                                              child:
                                                  Icon(Icons.remove, size: 18),
                                            ),
                                          ),
                                        ),

                                        /// Quantity
                                        Text(
                                          quantityList[index]
                                              .toString()
                                              .padLeft(2, '0'),
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                          ),
                                        ),

                                        /// Plus Button
                                        GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              quantityList[index]++;
                                            });

                                            BlocProvider.of<CartBloc>(context)
                                                .add(
                                              AddToCart(
                                                productId:
                                                    product.productId ?? 0,
                                                quantity: quantityList[index],
                                                productType:
                                                    product.productType ?? "",
                                              ),
                                            );
                                          },
                                          child: CustomPaint(
                                            painter: GradientBorderPainter(),
                                            child: const SizedBox(
                                              width: 35,
                                              height: 35,
                                              child: Icon(Icons.add, size: 18),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  )

                        // product.totalStock == 0
                        //     ? CommonElevatedButton(
                        //         label: 'Out Of Stock',
                        //         width: 159.w,
                        //         height: 40.h,
                        //         isDisable: true,
                        //         labelTStyle: const TextStyle(
                        //             fontSize: 14, color: Colors.white),
                        //       )
                        //     : quantity == 0
                        //         ? CommonElevatedButton(
                        //             label: 'Add to Bag',
                        //             width: 159.w,
                        //             height: 40.h,
                        //             labelTStyle: const TextStyle(
                        //                 fontSize: 14,
                        //                 color: Colors.white,
                        //                 fontWeight: FontWeight.w600),
                        //             onPressed: () {
                        //               setState(() {
                        //                 quantity = 1;
                        //               });
                        //
                        //               BlocProvider.of<CartBloc>(widget.context)
                        //                   .add(
                        //                 AddToCart(
                        //                     productId: product.productId ?? 0,
                        //                     quantity: quantity,
                        //                     productType:
                        //                         product.productType ?? ""),
                        //               );
                        //               ScaffoldMessenger.of(context)
                        //                   .showSnackBar(
                        //                 SnackBar(
                        //                   content: const Row(
                        //                     children: [
                        //                       Icon(Icons.check_circle,
                        //                           color: Colors.white),
                        //                       SizedBox(width: 12),
                        //                       Expanded(
                        //                         child: Text(
                        //                           "Added to cart",
                        //                           style:
                        //                               TextStyle(fontSize: 12),
                        //                         ),
                        //                       ),
                        //                     ],
                        //                   ),
                        //                   behavior: SnackBarBehavior.floating,
                        //                   backgroundColor:
                        //                       const Color(0xffFA6D00),
                        //                   shape: RoundedRectangleBorder(
                        //                     borderRadius:
                        //                         BorderRadius.circular(12),
                        //                   ),
                        //                   margin: const EdgeInsets.symmetric(
                        //                       horizontal: 16, vertical: 12),
                        //                   duration: const Duration(seconds: 2),
                        //                   elevation: 8,
                        //                 ),
                        //               );
                        //             },
                        //           )
                        //         : Container(
                        //             width: 159,
                        //             height: 40,
                        //             decoration: const BoxDecoration(
                        //               color: Colors.transparent,
                        //               // border: Border.all(color: Colors.orange),
                        //               // borderRadius: BorderRadius.circular(8),
                        //             ),
                        //             child: Row(
                        //               mainAxisAlignment:
                        //                   MainAxisAlignment.spaceEvenly,
                        //               children: [
                        //                 // Minus button
                        //                 GestureDetector(
                        //                   onTap: () {
                        //                     setState(() {
                        //                       quantity--;
                        //                       quantityList[index]--;
                        //                       if (quantity == 0) {
                        //                         // switch back to "Add to Cart"
                        //                       }
                        //                     });
                        //                     BlocProvider.of<CartBloc>(context)
                        //                         .add(
                        //                       AddToCart(
                        //                           productId:
                        //                               product.productId ?? 0,
                        //                           quantity: quantity,
                        //                           productType:
                        //                               product.productType ??
                        //                                   ""),
                        //                     );
                        //                     if (quantity == 0) {
                        //                       ScaffoldMessenger.of(context)
                        //                           .showSnackBar(
                        //                         SnackBar(
                        //                           content: const Row(
                        //                             children: [
                        //                               Icon(Icons.check_circle,
                        //                                   color: Colors.white),
                        //                               SizedBox(width: 12),
                        //                               Expanded(
                        //                                 child: Text(
                        //                                   "Removed",
                        //                                   style: TextStyle(
                        //                                       fontSize: 12),
                        //                                 ),
                        //                               ),
                        //                             ],
                        //                           ),
                        //                           behavior:
                        //                               SnackBarBehavior.floating,
                        //                           backgroundColor:
                        //                               Colors.grey.shade600,
                        //                           shape: RoundedRectangleBorder(
                        //                             borderRadius:
                        //                                 BorderRadius.circular(
                        //                                     12),
                        //                           ),
                        //                           margin: const EdgeInsets
                        //                               .symmetric(
                        //                               horizontal: 10,
                        //                               vertical: 10),
                        //                           duration: const Duration(
                        //                               seconds: 2),
                        //                           elevation: 8,
                        //                         ),
                        //                       );
                        //                     }
                        //                   },
                        //                   child: CustomPaint(
                        //                     painter: GradientBorderPainter(),
                        //                     child: const SizedBox(
                        //                       width: 35,
                        //                       height: 35,
                        //                       child:
                        //                           Icon(Icons.remove, size: 18),
                        //                     ),
                        //                   ),
                        //                 ),
                        //
                        //                 // Quantity display
                        //                 Text(
                        //                   quantityList[index]
                        //                       .toString()
                        //                       .padLeft(2, '0'),
                        //                   // quantity.toString().padLeft(2, '0'),
                        //                   style: const TextStyle(
                        //                     fontWeight: FontWeight.bold,
                        //                     fontSize: 16,
                        //                   ),
                        //                 ),
                        //
                        //                 // Plus button
                        //                 GestureDetector(
                        //                   onTap: () {
                        //                     setState(() {
                        //                       quantityList[index]++;
                        //                       quantity++;
                        //                     });
                        //                     BlocProvider.of<CartBloc>(context)
                        //                         .add(
                        //                       AddToCart(
                        //                           productId:
                        //                               product.productId ?? 0,
                        //                           quantity: quantity,
                        //                           productType:
                        //                               product.productType ??
                        //                                   ""),
                        //                     );
                        //                   },
                        //                   child: CustomPaint(
                        //                     painter: GradientBorderPainter(),
                        //                     child: const SizedBox(
                        //                       width: 35,
                        //                       height: 35,
                        //                       child: Icon(Icons.add, size: 18),
                        //                     ),
                        //                   ),
                        //                 ),
                        //               ],
                        //             ),
                        //           )
                      ],
                    ),
                  );
                }),
      ),
    );
  }
}

class ProductCartButton extends StatefulWidget {
  final ProductOverview product;
  final BuildContext context;

  const ProductCartButton(
      {super.key, required this.product, required this.context});

  @override
  State<ProductCartButton> createState() => _ProductCartButtonState();
}

class _ProductCartButtonState extends State<ProductCartButton> {
  int quantity = 0;

  @override
  void initState() {
    quantity = widget.product.numberOfItemsInCart ?? 0;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return widget.product.totalStock == 0
        ? CommonElevatedButton(
            label: 'Out Of Stock',
            width: 159.w,
            height: 40.h,
            isDisable: true,
            labelTStyle: const TextStyle(fontSize: 14, color: Colors.white),
          )
        : quantity == 0
            ? CommonElevatedButton(
                label: 'Add to Bag',
                width: 159.w,
                height: 40.h,
                labelTStyle: const TextStyle(
                    fontSize: 14,
                    color: Colors.white,
                    fontWeight: FontWeight.w600),
                onPressed: () {
                  setState(() {
                    quantity = 1;
                  });

                  BlocProvider.of<CartBloc>(widget.context).add(
                    AddToCart(
                        productId: widget.product.productId ?? 0,
                        quantity: quantity,
                        productType: widget.product.productType ?? ""),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Row(
                        children: [
                          Icon(Icons.check_circle, color: Colors.white),
                          SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              "Added to cart",
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: const Color(0xffFA6D00),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      margin: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      duration: const Duration(seconds: 2),
                      elevation: 8,
                    ),
                  );
                },
              )
            : Container(
                width: 159,
                height: 40,
                decoration: const BoxDecoration(
                  color: Colors.transparent,
                  // border: Border.all(color: Colors.orange),
                  // borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Minus button
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          quantity--;
                          if (quantity == 0) {
                            // switch back to "Add to Cart"
                          }
                        });
                        BlocProvider.of<CartBloc>(context).add(
                          AddToCart(
                              productId: widget.product.productId ?? 0,
                              quantity: quantity,
                              productType: widget.product.productType ?? ""),
                        );
                        if (quantity == 0) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Row(
                                children: [
                                  Icon(Icons.check_circle, color: Colors.white),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      "Removed",
                                      style: TextStyle(fontSize: 12),
                                    ),
                                  ),
                                ],
                              ),
                              behavior: SnackBarBehavior.floating,
                              backgroundColor: Colors.grey.shade600,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              margin: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 10),
                              duration: const Duration(seconds: 2),
                              elevation: 8,
                            ),
                          );
                        }
                      },
                      child: CustomPaint(
                        painter: GradientBorderPainter(),
                        child: const SizedBox(
                          width: 35,
                          height: 35,
                          child: Icon(Icons.remove, size: 18),
                        ),
                      ),
                    ),

                    // Quantity display
                    Text(
                      quantity.toString().padLeft(2, '0'),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),

                    // Plus button
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          quantity++;
                        });
                        BlocProvider.of<CartBloc>(context).add(
                          AddToCart(
                              productId: widget.product.productId ?? 0,
                              quantity: quantity,
                              productType: widget.product.productType ?? ""),
                        );
                      },
                      child: CustomPaint(
                        painter: GradientBorderPainter(),
                        child: const SizedBox(
                          width: 35,
                          height: 35,
                          child: Icon(Icons.add, size: 18),
                        ),
                      ),
                    ),
                  ],
                ),
              );
  }
}
