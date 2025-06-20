// import 'package:flutter/material.dart';
//
// import '../../../../utils/common_widgets/custom_app_bar.dart';
// import '../../../../utils/common_widgets/custom_button.dart';
// import '../../../../utils/common_widgets/custom_scaffold.dart';
// import '../../../../utils/constants/assets_path.dart';
// import '../../../store/cart/presentation/widgets/my_cart_widget.dart';
// import '../../../store/cart/presentation/widgets/shipping_address_widget.dart';
// import '../widget/bill_summary_widget.dart';
//
// class MyCartScreen extends StatefulWidget {
//   @override
//   _MyCartScreenState createState() => _MyCartScreenState();
// }
//
// class _MyCartScreenState extends State<MyCartScreen> {
//   List<Map<String, String>> cartItems = [
//     {
//       'productImage': AssetsPath.cartidol,
//       'productPrize': '₹800',
//       'productRating': '₹1600',
//       'productName': 'Item Name',
//       'productoffer': '₹50 OFF',
//       'productDelivery': 'Delivery by 8 days',
//     },
//     {
//       'productImage': AssetsPath.cartidol,
//       'productPrize': '₹800',
//       'productRating': '₹1600',
//       'productName': 'Item Name',
//       'productoffer': '₹50 OFF',
//       'productDelivery': 'Delivery by 7 days',
//     },
//   ];
//
//   final List<Map<String, String>> items = [
//     {'itemName': 'Item total', 'itemAmount': '₹1400'},
//     {'itemName': 'Tax', 'itemAmount': '₹100'},
//     {'itemName': 'Coupon Discount', 'itemAmount': '-50'},
//     {'itemName': 'Platform fee', 'itemAmount': '+50'},
//     {'itemName': 'Saving using Mudras', 'itemAmount': '-50'},
//     {'itemName': 'Total Amount', 'itemAmount': '₹1350'},
//   ];
//
//   final TextEditingController _addressController = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return CustomScaffold(
//       appBar: CustomAppBar(
//         title: 'My Cart',
//       ),
//       body: SingleChildScrollView(
//         child: SafeArea(
//           child: Column(
//             children: [
//               ListView.builder(
//                 shrinkWrap: true,
//                 physics: NeverScrollableScrollPhysics(),
//                 itemCount: cartItems.length,
//                 itemBuilder: (context, index) {
//                   return Padding(
//                     padding: const EdgeInsets.symmetric(
//                         vertical: 8.0, horizontal: 12.0),
//                     child: Column(
//                       children: [
//                         MyCartWidget(
//                             cartImage: cartItems[index]['productImage']!,
//                             cartPrize: cartItems[index]['productPrize']!,
//                             cartRating: cartItems[index]['productRating']!,
//                             cartName: cartItems[index]['productName']!,
//                             cartDelivery: cartItems[index]['productDelivery']!,
//                             cartOffer: cartItems[index]['productoffer']!),
//                         SizedBox(height: 12), // Space between items
//                       ],
//                     ),
//                   );
//                 },
//               ),
//               // SizedBox(height: 12),
//               const Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 12.0),
//                 child: ShippingAddress(
//                   redeemText: 'Redeem 50 Mudras',
//                 ),
//               ),
//               const Padding(
//                 padding: EdgeInsets.only(left: 12.0),
//                 child: Align(
//                   alignment: Alignment.centerLeft,
//                   child: Text(
//                     'Bill Summary(2 Items)',
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.w700,
//                       color: Colors.black,
//                     ),
//                   ),
//                 ),
//               ),
//               SizedBox(height: 12),
//               ListView.builder(
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 itemCount: items.length,
//                 itemBuilder: (context, index) {
//                   String itemAmount = items[index]['itemAmount'] ?? '';
//                   // Check if the amount is negative
//                   bool isNegative = itemAmount.contains('-');
//
//                   return BillSummaryWidget(
//                     itemName: items[index]['itemName'] ?? '',
//                     itemAmount: itemAmount,
//                     itemAmountColor: isNegative
//                         ? Colors.red
//                         : Colors.black, // Apply red color for negative amounts
//                   );
//                 },
//               ),
//               SizedBox(
//                 height: 8,
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: CommonElevatedButton(
//                   // onPressed: () {
//                   //   context.push(Routes.WriteReview,
//                   //   );
//                   // },
//                   label: 'Proceed to cart',
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
