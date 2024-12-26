import 'package:daiv/config/ui_themes/style/custom_colors.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/store/cart/data/model/cart_model.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductItemWidget extends StatefulWidget {
  final CartItem product;
  final Function(int quantity) onQuantityChanged;

  const ProductItemWidget({
    super.key,
    required this.product,
    required this.onQuantityChanged,
  });

  @override
  State<ProductItemWidget> createState() => _ProductItemWidgetState();
}

class _ProductItemWidgetState extends State<ProductItemWidget> {
  final ValueNotifier<int> quantity = ValueNotifier(1);

  void _increaseQuantity() {
    quantity.value++;

    widget.onQuantityChanged(quantity.value);
  }

  void _decreaseQuantity() {
    if (quantity.value > 1) {
      quantity.value--;
      widget.onQuantityChanged(quantity.value);
    }
  }

  @override
  void initState() {
    super.initState();
    quantity.value = widget.product.quantity;
  }

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);

    num price = widget.product.price;
    num sellingPrice = widget.product.sellingPrice;
    num discountedPrice = price - sellingPrice;
    bool showOff = price > sellingPrice;
    String off = ((discountedPrice * 100) / price).toStringAsFixed(2);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.0),
            child: Container(
              height: 83.h,
              width: 83.h,
              color: Colors.white,
              child: Image.network(
                widget.product.image,
                errorBuilder: (ctx, _, __) {
                  return const SizedBox();
                },
                loadingBuilder: (ctx, child, loadingProgress) {
                  if (loadingProgress == null) {
                    return child;
                  }
                  return const SizedBox();
                },
              ),
            ),
          ),
          25.wGap,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextWidget(
                textContent: widget.product.productName,
                tStyle: Theme.of(context)
                    .extension<TextStyleThemeExtension>()!
                    .regular16!,
              ),
              5.hGap,
              Row(
                children: [
                  TextWidget(
                    textContent: '₹ $discountedPrice',
                    tStyle:
                        themeData.extension<TextStyleThemeExtension>()!.bold14!,
                  ),
                  4.wGap,
                  if (showOff) ...[
                    TextWidget(
                      textContent: '₹ $price',
                      tStyle: themeData
                          .extension<TextStyleThemeExtension>()!
                          .regularGrey12!
                          .copyWith(
                              fontFamily: GoogleFonts.inter().fontFamily,
                              decoration: TextDecoration.lineThrough,
                              decorationColor: themeData
                                  .extension<CustomColors>()!
                                  .grayColors
                                  .secondColor),
                    ),
                    4.wGap,
                    TextWidget(
                      textContent: '$off% OFF',
                      tStyle: themeData
                          .extension<TextStyleThemeExtension>()!
                          .regular14!
                          .copyWith(
                              fontFamily: GoogleFonts.inter().fontFamily,
                              color: themeData.primaryColor),
                    ),
                  ]
                ],
              ),
              10.hGap,
              SizedBox(
                width: 225.w,
                child: Row(
                  children: [
                    const Spacer(),
                    Row(
                      children: [
                        GestureDetector(
                          onTap: _decreaseQuantity,
                          child: Container(
                            height: 22.h,
                            width: 22.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: themeData.primaryColor,
                            ),
                            child: Icon(
                              size: 20.h,
                              Icons.remove,
                            ),
                          ),
                        ),
                        8.wGap,
                        ValueListenableBuilder(
                            valueListenable: quantity,
                            builder: (context, value, _) {
                              return TextWidget(
                                  textContent: value.toString(),
                                  tStyle: themeData
                                      .extension<TextStyleThemeExtension>()!
                                      .regular16!);
                            }),
                        8.wGap,
                        GestureDetector(
                          onTap: _increaseQuantity,
                          child: Container(
                            height: 22.h,
                            width: 22.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: themeData.primaryColor,
                            ),
                            child: Icon(
                              size: 20.h,
                              Icons.add,
                            ),
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
