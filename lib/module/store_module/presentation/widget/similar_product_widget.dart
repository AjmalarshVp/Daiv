import 'package:daiv/module/store/products/domain/repositories/product_api_impl.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../utils/common_widgets/custom_border_widget.dart';
import '../../../../utils/constants/assets_path.dart';
import '../../../store/favourite/domain/repositories/favourite_api_impl.dart';
import '../../../store/favourite/presentation/bloc/favourite_bloc.dart';
import '../../../store/product_details/data/model/product_details_model.dart';
import '../../../store/products/presentation/bloc/products/products_bloc.dart';

class SimilarProducts extends StatefulWidget {
  final int rating;
  final String productName;
  final String productPrize;
  final String image;
  final String productRating;
  final VoidCallback onTap;
  final SimilarProduct productData;
  final Function()? onFavUpdated;
  final List<int> favList;

  const SimilarProducts(
      {super.key,
      required this.productName,
      required this.rating,
      required this.productPrize,
      required this.image,
      required this.productRating,
      required this.onTap,
      required this.productData,
      required this.onFavUpdated,
      required this.favList});

  @override
  _SimilarProductsState createState() => _SimilarProductsState();
}

class _SimilarProductsState extends State<SimilarProducts> {
  late FavouriteBloc favBloc;
  List<int> favListData = [];

  @override
  void initState() {
    favListData = widget.favList;
    favBloc = FavouriteBloc(favouriteApi: FavouriteApiImpl());

    super.initState();
  }

  bool isFav = false;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => favBloc,
      child: GestureDetector(
        onTap: widget.onTap,
        child: CustomPaint(
          painter: GradientBorderPainter(),
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Container(
                      width: 60.w,
                      height: 70.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          image: NetworkImage(widget.image),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 150.w,
                              child: Text(
                                widget.productName,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            // SvgPicture.asset(
                            //   SvgIcons.favIcon,
                            //   width: 20,
                            // ),
                          ],
                        ),
                        const SizedBox(height: 3),
                        Row(
                          children: [
                            SvgPicture.asset(
                              SvgIcons.starIcon,
                              width: 12,
                              height: 12,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              widget.productRating == "null"
                                  ? "0"
                                  : widget.productRating,
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              "₹${widget.productData.sellingPrice!.toStringAsFixed(2)}",
                              style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  fontFamily: "CabinetGrotesk"),
                            ),
                            if (widget.productData.discountPercentage !=
                                null) ...[
                              5.wGap,
                              Text(
                                "₹${widget.productData.mrp}",
                                style: const TextStyle(
                                    fontSize: 10,
                                    color: Colors.black,
                                    decoration: TextDecoration.lineThrough,
                                    decorationColor: Colors.black),
                              ),
                              5.wGap,
                              Text(
                                "${widget.productData.discountPercentage}% OFF",
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFCD9738),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 10,
                right: 10,
                child: GestureDetector(
                  onTap: () {
                    // BlocProvider.of<FavouriteBloc>(context)
                    //     .add(AddFavourite(
                    //   productId: product.productId,
                    //   productType: product.productType,
                    // ));
                    favBloc.add(AddFavourite(
                        productId: widget.productData.id ?? 0,
                        productType: widget.productData.productType ?? ""));

                    setState(() {
                      isFav = !isFav;
                    });
                    // favBloc.add(AddFavourite(
                    //     productId: product.productId,
                    //     productType: product.productType));
                  },
                  child: BlocListener<FavouriteBloc, FavouriteState>(
                    listener: (context, state) {
                      if (state is FavouriteAdded) {
                        print("........ajmal........${state.isAdded}");
                        if (state.isAdded) {
                          favListData?.add(widget.productData.id ?? 0);
                        } else {
                          favListData?.remove(widget.productData.id ?? 0);
                        }
                      } else if (state is FavouriteError) {
                        // Optionally show error
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(state.errorMessage)),
                        );
                      }
                    },
                    child: BlocBuilder<FavouriteBloc, FavouriteState>(
                      builder: (context, state) {
                        return SvgPicture.asset(
                          favListData.contains(widget.productData.id)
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
        ),
      ),
    );
  }
}
