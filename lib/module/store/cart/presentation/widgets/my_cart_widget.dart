// import 'package:daiv/module/store/cart/presentation/bloc/cart_bloc.dart';
// import 'package:daiv/utils/common_widgets/custom_border_widget.dart';
// import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
// import 'package:daiv/utils/extensions/num_extensions.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_svg/flutter_svg.dart';
//
// import '../bloc/price_update/priceupdate_bloc.dart';
//
// class MyCartWidget extends StatefulWidget {
//   final String cartImage;
//   final num cartPrize;
//   final String cartRating;
//   final String cartName;
//   final String cartDelivery;
//   final String cartOffer;
//   final int itemAddedIntCard;
//   final int productId;
//   final String productType;
//   final num mrp;
//   final int tax;
//   final VoidCallback onTap;
//   final VoidCallback increment;
//   final VoidCallback decrement;
//
//   const MyCartWidget(
//       {super.key,
//       required this.cartImage,
//       required this.cartPrize,
//       required this.cartRating,
//       required this.cartName,
//       required this.cartDelivery,
//       required this.cartOffer,
//       required this.itemAddedIntCard,
//       required this.productType,
//       required this.productId,
//       required this.tax,
//       required this.mrp,
//       required this.onTap,
//       required this.decrement,
//       required this.increment
//       // required this.cartBloc
//       });
//
//   @override
//   MyCartWidgetState createState() => MyCartWidgetState();
// }
//
// class MyCartWidgetState extends State<MyCartWidget> {
//   int quantity = -1;
//   static List<Map<String, dynamic>> productTotalsList = [];
//
//   void updateProductTotalsList() {
//     final productTotalPrice = quantity * widget.cartPrize;
//     final tax = quantity * widget.tax;
//
//     // Check if product exists already
//     final existingIndex = productTotalsList.indexWhere((map) =>
//         map['productId'] == widget.productId &&
//         map['productType'] == widget.productType);
//
//     if (existingIndex != -1) {
//       // Update the existing product's total price
//       productTotalsList[existingIndex]['totalPrice'] = productTotalPrice;
//       productTotalsList[existingIndex]['totalTax'] = tax;
//     } else {
//       // Add new product to list
//       productTotalsList.add(
//         {
//           'productId': widget.productId,
//           'productType': widget.productType,
//           'totalPrice': productTotalPrice,
//           "totalTax": tax
//         },
//       );
//     }
//     final totalSum = productTotalsList.fold<num>(
//       0,
//       (sum, map) => sum + (map['totalPrice'] as num),
//     );
//     final totalTax = productTotalsList.fold<num>(
//       0,
//       (sum, map) => sum + (map['totalTax'] as num),
//     );
//     BlocProvider.of<PriceupdateBloc>(context).add(
//       UpdateProductPrice(
//         totalPrice: totalSum.toInt(),
//         totalTax: totalTax.toInt(),
//       ),
//     );
//   }
//
//   @override
//   void initState() {
//     quantity = widget.itemAddedIntCard;
//     updateProductTotalsList();
//
//     super.initState();
//   }
//
//   void decrementQuantity() {
//     if (quantity > 0) {
//       setState(() {
//         quantity--;
//         updateProductTotalsList();
//         BlocProvider.of<CartBloc>(context).add(
//           AddToCart(
//               productId: widget.productId,
//               quantity: quantity,
//               productType: widget.productType),
//         );
//       });
//     }
//   }
//
//   void incrementQuantity() {
//     setState(() {
//       quantity++;
//       updateProductTotalsList();
//       BlocProvider.of<CartBloc>(context).add(
//         AddToCart(
//             productId: widget.productId,
//             quantity: quantity,
//             productType: widget.productType),
//       );
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     String off = (((widget.mrp - widget.cartPrize) * 100) / widget.mrp)
//         .ceil()
//         .toString();
//     return CustomPaint(
//       painter: GradientBorderPainter(),
//       child: GestureDetector(
//         onTap: widget.onTap,
//         child: Container(
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(16),
//             color: Colors.transparent,
//           ),
//           padding: const EdgeInsets.all(15),
//           child: Row(
//             children: [
//               Container(
//                 width: 90.w,
//                 height: 90.w,
//                 decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(15),
//                     image:
//                         DecorationImage(image: NetworkImage(widget.cartImage))),
//               ),
//               const SizedBox(width: 12),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       Text(
//                         widget.cartName.isNotEmpty
//                             ? widget.cartName
//                             : 'Unknown Item',
//                         maxLines: 1,
//                         style: const TextStyle(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 16,
//                           fontFamily: 'CabinetGrotesk',
//                         ),
//                       ),
//                     ],
//                   ),
//                   2.hGap,
//                   Row(children: [
//                     Text(
//                       "₹${widget.cartPrize.toStringAsFixed(2)}",
//                       style: const TextStyle(
//                           fontSize: 13,
//                           fontWeight: FontWeight.w700,
//                           color: Colors.black,
//                           fontFamily: "CabinetGrotesk"),
//                     ),
//                     4.wGap,
//                     Text(
//                       "₹${widget.mrp}",
//                       style: const TextStyle(
//                           fontSize: 11,
//                           fontWeight: FontWeight.w500,
//                           color: Color(0xff8D8E9F),
//                           decoration: TextDecoration.lineThrough,
//                           fontFamily: "Manrope"),
//                     ),
//                     2.wGap,
//                     Text(
//                       "$off% OFF",
//                       style: const TextStyle(
//                           fontSize: 12,
//                           fontWeight: FontWeight.w600,
//                           color: Color(0xFFCD9738),
//                           fontFamily: "CabinetGrotesk"),
//                     ),
//                   ]),
//                   const Text(
//                     "Delivery By 7 oct 2025",
//                     style: TextStyle(
//                         fontSize: 12,
//                         color: Colors.black,
//                         fontWeight: FontWeight.w600),
//                   ),
//                   10.hGap,
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       GestureDetector(
//                         onTap: quantity > 0
//                             ? () {
//                                 widget.decrement();
//                                 decrementQuantity();
//                                 BlocProvider.of<CartBloc>(context).add(
//                                   AddToCart(
//                                       productId: widget.productId,
//                                       quantity: quantity,
//                                       productType: widget.productType),
//                                 );
//                               }
//                             : null,
//                         child: Container(
//                           width: 29.w,
//                           height: 29.w,
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: CustomPaint(
//                             painter: GradientBorderPainter(),
//                             child: Center(
//                               child: SvgPicture.asset(
//                                 SvgIcons.minus,
//                                 width: 11,
//                                 // height: 24,
//                                 color: quantity > 0
//                                     ? Colors.black
//                                     : Colors
//                                         .grey, // Dimmed icon color when quantity is 0
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                       5.wGap,
//                       SizedBox(
//                         width: 29.w,
//                         height: 29.w,
//                         child: Center(
//                           child: Text(
//                             quantity.toString().padLeft(2, '0'),
//                             style: const TextStyle(
//                               fontSize: 14,
//                               fontWeight: FontWeight.w700,
//                               color: Colors.black,
//                             ),
//                           ),
//                         ),
//                       ),
//                       5.wGap,
//                       GestureDetector(
//                         onTap: quantity < 5
//                             ? () {
//                                 widget.increment();
//                                 incrementQuantity();
//                                 BlocProvider.of<CartBloc>(context).add(
//                                   AddToCart(
//                                       productId: widget.productId,
//                                       quantity: quantity,
//                                       productType: widget.productType),
//                                 );
//                               }
//                             : null,
//                         child: Container(
//                           width: 29.w,
//                           height: 29.w,
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: CustomPaint(
//                             painter: GradientBorderPainter(),
//                             child: const Center(
//                               child: Text(
//                                 '+',
//                                 style: TextStyle(
//                                   fontSize: 20,
//                                   color: Colors.black,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
