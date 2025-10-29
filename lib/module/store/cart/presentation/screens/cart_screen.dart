import 'package:daiv/core/cash_free_pg/cash_free_pg_service.dart';
import 'package:daiv/module/store/cart/data/model/cart_model.dart'
    show CartItem, CartModel;
import 'package:daiv/module/store/cart/presentation/bloc/cart_bloc.dart';
import 'package:daiv/module/store/cart/presentation/bloc/price_update/priceupdate_bloc.dart';
import 'package:daiv/module/store/cart/presentation/widgets/shipping_address_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../../utils/common_widgets/common_border.dart';
import '../../../../../utils/constants/routes_name.dart';
import '../../../../pujari/presentation/widgets/custom_success_dialog_widget.dart';
import '../../../product_details/presentation/screens/arguments/product_details_screen_args.dart';
import '../widgets/cart_screen_shimmer.dart';
import 'arguments/cart_screen_args.dart';

// class CartScreen extends StatefulWidget {
//   const CartScreen({required this.args, super.key});
//
//   final CartScreenArgs args;
//
//   @override
//   State<CartScreen> createState() => _CartScreenState();
// }
//
// class _CartScreenState extends State<CartScreen> {
//   ValueNotifier<bool> isDisabled = ValueNotifier(true);
//   num finalPrice = 0;
//   bool isChecked = true;
//   double mudraCoin = 0;
//   late CartBloc cartBloc;
//   late CartModel localCartItems;
//   bool isCartLoading = true;
//   List<CartItem> cartItems = [];
//   Map<String, int> localQuantities = {};
//
//   @override
//   void initState() {
//     super.initState();
//     final cartBloc = BlocProvider.of<CartBloc>(widget.args.context);
//     cartBloc.add(GetCart()); // Called once
//   }
//
//   void _updatePriceTotals() {
//     final updatedTotals = cartItems.map((item) {
//       final key = "${item.productId}-${item.productType}";
//       final qty = localQuantities[key] ?? 0;
//       final price = item.sellingPrice * qty;
//       final tax = item.taxPriceForEachUnit.toInt() * qty;
//       return {
//         "totalPrice": price,
//         "totalTax": tax,
//       };
//     }).toList();
//
//     final totalPrice =
//         updatedTotals.fold<num>(0, (sum, e) => sum + e["totalPrice"]!);
//     final totalTax =
//         updatedTotals.fold<num>(0, (sum, e) => sum + e["totalTax"]!);
//
//     context.read<PriceupdateBloc>().add(UpdateProductPrice(
//           totalPrice: totalPrice.toInt(),
//           totalTax: totalTax.toInt(),
//         ));
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final themeData = Theme.of(context);
//     return CustomScaffold(
//       appBar: CustomAppBar(
//         title: "My Cart",
//         leadingWidget: BackButton(
//           onPressed: () {
//             context.pop(true);
//           },
//         ),
//       ),
//       body: MultiBlocProvider(
//           providers: [
//             BlocProvider.value(
//               value: BlocProvider.of<CartBloc>(widget.args.context)
//                 ..add(GetCart()),
//             ),
//             BlocProvider(
//               create: (context) => PriceupdateBloc(),
//             ),
//           ],
//           child: BlocListener<CartBloc, CartState>(
//             listener: (context, state) {
//               if (state is Cart) {
//                 if (isCartLoading) {
//                   cartItems = List.from(state.data.cartItems);
//                   localCartItems = state.data;
//                   isCartLoading = false;
//
//                   localQuantities.clear();
//                   for (var item in cartItems) {
//                     final key = "${item.productId}-${item.productType}";
//                     localQuantities[key] = item.quantity;
//                   }
//                 } else {
//                   for (var item in state.data.cartItems) {
//                     final key = "${item.productId}-${item.productType}";
//                     localQuantities[key] = item.quantity;
//                   }
//                 }
//                 _updatePriceTotals();
//               }
//             },
//             child: BlocBuilder<CartBloc, CartState>(
//               builder: (context, state) {
//                 return isCartLoading
//                     ? const Center(child: CircularProgressIndicator())
//                     : cartItems.isNotEmpty && !isCartLoading
//                         ? SingleChildScrollView(
//                             child: SafeArea(
//                               child: Padding(
//                                 padding: const EdgeInsets.all(8.0),
//                                 child: Column(
//                                   children: [
//                                     ListView.builder(
//                                       addAutomaticKeepAlives: false,
//                                       shrinkWrap: true,
//                                       physics:
//                                           const NeverScrollableScrollPhysics(),
//                                       itemCount: cartItems.length,
//                                       itemBuilder: (context, index) {
//                                         final item = cartItems[index];
//                                         final key =
//                                             "${item.productId}-${item.productType}";
//                                         final localQty = localQuantities[key] ??
//                                             item.quantity;
//
//                                         mudraCoin =
//                                             localCartItems.mudraSavings ?? 0;
//                                         finalPrice =
//                                             cartItems[index].sellingPrice *
//                                                 cartItems[index].quantity;
//                                         return Column(
//                                           children: [
//                                             Padding(
//                                               padding:
//                                                   const EdgeInsets.all(8.0),
//                                               child: MyCartWidget(
//                                                 cartImage:
//                                                     cartItems[index].image,
//                                                 cartPrize: cartItems[index]
//                                                     .sellingPrice,
//                                                 cartRating: "",
//                                                 cartName: cartItems[index]
//                                                     .productName,
//                                                 cartDelivery: cartItems[index]
//                                                     .productName,
//                                                 cartOffer: cartItems[index]
//                                                     .productName,
//
//                                                 // cartItems[index].quantity,
//                                                 productType: cartItems[index]
//                                                     .productType,
//                                                 productId:
//                                                     cartItems[index].productId,
//                                                 mrp: cartItems[index].price,
//                                                 tax: cartItems[index]
//                                                     .taxPriceForEachUnit
//                                                     .toInt(),
//                                                 onTap: () {
//                                                   context.push(
//                                                       Routes
//                                                           .productDetailsScreen,
//                                                       extra:
//                                                           ProductDetailsScreenArgs(
//                                                         productId:
//                                                             localCartItems
//                                                                 .cartItems[
//                                                                     index]
//                                                                 .productId,
//                                                         context: context,
//                                                         productType:
//                                                             localCartItems
//                                                                 .cartItems[
//                                                                     index]
//                                                                 .productType,
//                                                       ));
//                                                 },
//                                                 increment: () {
//                                                   setState(() {
//                                                     localQuantities[key] =
//                                                         localQty + 1;
//                                                   });
//                                                   context
//                                                       .read<CartBloc>()
//                                                       .add(AddToCart(
//                                                         productId:
//                                                             item.productId,
//                                                         quantity:
//                                                             localQuantities[
//                                                                 key]!,
//                                                         productType:
//                                                             item.productType,
//                                                       ));
//                                                   _updatePriceTotals();
//                                                 },
//                                                 decrement: () {
//                                                   if (localQty > 1) {
//                                                     setState(() {
//                                                       localQuantities[key] =
//                                                           localQty - 1;
//                                                     });
//
//                                                     context
//                                                         .read<CartBloc>()
//                                                         .add(AddToCart(
//                                                           productId:
//                                                               item.productId,
//                                                           quantity:
//                                                               localQuantities[
//                                                                   key]!,
//                                                           productType:
//                                                               item.productType,
//                                                         ));
//                                                   } else {
//                                                     // Save quantity = 0 before removing from map
//                                                     final zeroQty = 0;
//
//                                                     setState(() {
//                                                       cartItems.removeWhere((e) =>
//                                                           e.productId ==
//                                                               item.productId &&
//                                                           e.productType ==
//                                                               item.productType);
//                                                       localQuantities
//                                                           .remove(key);
//                                                     });
//
//                                                     context
//                                                         .read<CartBloc>()
//                                                         .add(AddToCart(
//                                                           productId:
//                                                               item.productId,
//                                                           quantity: zeroQty,
//                                                           productType:
//                                                               item.productType,
//                                                         ));
//                                                   }
//
//                                                   _updatePriceTotals(); // This must be outside both branches
//                                                 },
//
//                                                 itemAddedIntCard: localQty,
//                                                 // quantity: localQty, itemAddedIntCard: null,
//                                               ),
//                                             ),
//                                             15.hGap,
//                                           ],
//                                         );
//                                       },
//                                     ),
//                                     const SizedBox(height: 1),
//                                     Padding(
//                                       padding:
//                                           EdgeInsets.symmetric(horizontal: 1.w),
//                                       child: ShippingAddressScreen(
//                                         redeemText:
//                                             "Redeem ${localCartItems.mudraSavings ?? 0} Mudras",
//                                       ),
//                                     ),
//                                     0.hGap,
//                                     Padding(
//                                       padding: const EdgeInsets.symmetric(
//                                           horizontal: 12.0),
//                                       child: Container(
//                                         height: 60.h,
//                                         decoration: BoxDecoration(
//                                           gradient: const LinearGradient(
//                                             colors: [
//                                               Color(0xFFAE6F29),
//                                               Color(0xFFF2CF66),
//                                               Color(0xFFFFEAAE),
//                                               Color(0xFFCD9738),
//                                             ],
//                                           ),
//                                           borderRadius:
//                                               BorderRadius.circular(8),
//                                         ),
//                                         padding: const EdgeInsets.all(1.5),
//                                         child: Container(
//                                           decoration: BoxDecoration(
//                                             color: Colors.white,
//                                             borderRadius:
//                                                 BorderRadius.circular(8),
//                                           ),
//                                           padding: const EdgeInsets.symmetric(
//                                               horizontal: 12, vertical: 8),
//                                           child: Row(
//                                             mainAxisAlignment:
//                                                 MainAxisAlignment.spaceBetween,
//                                             children: [
//                                               Row(
//                                                 children: [
//                                                   Image.asset(
//                                                     AssetsPath.mudrapng,
//                                                     height: 20,
//                                                     width: 20,
//                                                     fit: BoxFit.contain,
//                                                   ),
//                                                   const SizedBox(width: 8),
//                                                   Text(
//                                                     "Redeem ${localCartItems.mudraSavings ?? 0} Mudras",
//                                                     style: const TextStyle(
//                                                         fontSize: 16,
//                                                         fontWeight:
//                                                             FontWeight.bold,
//                                                         color: Colors.black,
//                                                         fontFamily:
//                                                             "CabinetGrotesk"),
//                                                   ),
//                                                 ],
//                                               ),
//                                               GestureDetector(
//                                                 onTap: () {
//                                                   setState(() {
//                                                     isChecked = !isChecked;
//                                                   });
//                                                 },
//                                                 child: SvgPicture.asset(
//                                                   isChecked
//                                                       ? SvgIcons.checkicon
//                                                       : SvgIcons.checkbox2,
//                                                   height: 24,
//                                                   width: 24,
//                                                   color: isChecked
//                                                       ? Colors.green
//                                                       : Colors.black,
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                     30.hGap,
//                                     const Padding(
//                                       padding: EdgeInsets.only(left: 12.0),
//                                       child: Align(
//                                         alignment: Alignment.centerLeft,
//                                         child: Text(
//                                           'Bill Summary',
//                                           style: TextStyle(
//                                               fontSize: 18,
//                                               fontWeight: FontWeight.w700,
//                                               color: Colors.black,
//                                               fontFamily: "CabinetGrotesk"),
//                                         ),
//                                       ),
//                                     ),
//                                     const SizedBox(height: 12),
//                                     Padding(
//                                       padding: const EdgeInsets.only(
//                                           right: 12, left: 12),
//                                       child: Column(
//                                         children: [
//                                           Row(
//                                             mainAxisAlignment:
//                                                 MainAxisAlignment.spaceBetween,
//                                             children: [
//                                               const Text(
//                                                 "Item Total ",
//                                                 style: TextStyle(
//                                                   fontSize: 16,
//                                                   fontWeight: FontWeight.w400,
//                                                   fontFamily: "Manrope",
//                                                   color: Colors.black,
//                                                 ),
//                                               ),
//                                               BlocBuilder<PriceupdateBloc,
//                                                   PriceupdateState>(
//                                                 builder: (context, state) {
//                                                   if (state
//                                                       is UpdateProductPriceState) {
//                                                     return Text(
//                                                       ' ₹${state.totalPrice}',
//                                                       style: const TextStyle(
//                                                           fontWeight:
//                                                               FontWeight.bold),
//                                                     );
//                                                   }
//                                                   return const SizedBox();
//                                                 },
//                                               ),
//                                             ],
//                                           ),
//                                           10.hGap,
//                                           Row(
//                                             mainAxisAlignment:
//                                                 MainAxisAlignment.spaceBetween,
//                                             children: [
//                                               const Text(
//                                                 "Tax ",
//                                                 style: TextStyle(
//                                                   fontSize: 16,
//                                                   fontWeight: FontWeight.w400,
//                                                   fontFamily: "Manrope",
//                                                   color: Color(0xff8C5E26),
//                                                 ),
//                                               ),
//                                               BlocBuilder<PriceupdateBloc,
//                                                   PriceupdateState>(
//                                                 builder: (context, state) {
//                                                   if (state
//                                                       is UpdateProductPriceState) {
//                                                     return Text(
//                                                       ' ₹${state.tax}',
//                                                       style: const TextStyle(
//                                                           fontWeight:
//                                                               FontWeight.bold),
//                                                     );
//                                                   }
//                                                   return const SizedBox();
//                                                 },
//                                               ),
//                                             ],
//                                           ),
//                                           10.hGap,
//                                           const Row(
//                                             mainAxisAlignment:
//                                                 MainAxisAlignment.spaceBetween,
//                                             children: [
//                                               Text(
//                                                 "Saving using Daiv  Mudras ",
//                                                 style: TextStyle(
//                                                   fontSize: 16,
//                                                   fontWeight: FontWeight.w400,
//                                                   fontFamily: "Manrope",
//                                                   color: Colors.black,
//                                                 ),
//                                               ),
//                                               Text(
//                                                 "-50",
//                                                 style: TextStyle(
//                                                     fontSize: 17,
//                                                     fontWeight: FontWeight.w600,
//                                                     color: Color(0xff47B881),
//                                                     fontFamily:
//                                                         "CabinetGrotesk"),
//                                               )
//                                             ],
//                                           ),
//                                           10.hGap,
//                                           Row(
//                                             mainAxisAlignment:
//                                                 MainAxisAlignment.spaceBetween,
//                                             children: [
//                                               const Text(
//                                                 "Total Amount",
//                                                 style: TextStyle(
//                                                   fontSize: 16,
//                                                   fontWeight: FontWeight.w600,
//                                                   fontFamily: "Manrope",
//                                                   color: Colors.black,
//                                                 ),
//                                               ),
//                                               BlocBuilder<PriceupdateBloc,
//                                                   PriceupdateState>(
//                                                 builder: (context, state) {
//                                                   if (state
//                                                       is UpdateProductPriceState) {
//                                                     return Text(
//                                                       '₹${(state.totalPrice + state.tax) - (isChecked ? mudraCoin : 0)}',
//                                                       style: const TextStyle(
//                                                           fontSize: 19,
//                                                           fontWeight:
//                                                               FontWeight.w600,
//                                                           fontFamily:
//                                                               "CabinetGrotesk"),
//                                                     );
//                                                   }
//                                                   return const SizedBox();
//                                                 },
//                                               ),
//                                             ],
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                     130.hGap
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           )
//                         : const Center(
//                             child: Text("No item FOund"),
//                           );
//               },
//             ),
//           )),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//       floatingActionButton: Container(
//         color: Colors.transparent,
//         child: Container(
//           height: 110.h,
//           decoration: const BoxDecoration(
//               borderRadius: BorderRadius.only(
//                   topRight: Radius.circular(15), topLeft: Radius.circular(15)),
//               color: Colors.white),
//           child: Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Center(
//               child: CommonElevatedButton(
//                 width: MediaQuery.of(context).size.width,
//                 onPressed: () {},
//                 label: 'Proceed to Checkout',
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

class CircularButtonColorChange extends StatefulWidget {
  const CircularButtonColorChange({super.key, this.isSelected});

  final bool? isSelected;

  @override
  State<CircularButtonColorChange> createState() =>
      _CircularButtonColorChangeState();
}

class _CircularButtonColorChangeState extends State<CircularButtonColorChange> {
  bool _isSelected = false;

  @override
  void initState() {
    _isSelected = widget.isSelected ?? false;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isSelected = !_isSelected;
        });
      },
      child: Container(
        margin: EdgeInsets.zero,
        height: 20,
        // Make the button smaller
        width: 20,
        // Adjust width accordingly
        decoration: const BoxDecoration(
          color: Color(0xff181822),
          borderRadius: BorderRadius.all(
            Radius.circular(
                6), // Adjust the corner radius to match smaller size
          ),
        ),
        child: Container(
          margin: EdgeInsets.zero,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: _isSelected
                  ? Theme.of(context).primaryColor
                  : const Color(0xff67687C),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(1.0), // Reduce padding as well
            child: Icon(
              Icons.circle,
              size: 10, // Adjust icon size to fit inside the smaller container
              color: _isSelected
                  ? Theme.of(context).primaryColor
                  : Colors.transparent,
            ),
          ),
        ),
      ),
    );
  }
}

// --- CartScreen.dart ---
class CartScreen extends StatefulWidget {
  const CartScreen({required this.args, super.key});

  final CartScreenArgs args;

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  ValueNotifier<bool> isDisabled = ValueNotifier(true);
  bool isChecked = true;
  double mudraCoin = 0;
  late CartModel localCartItems;
  bool isCartLoading = true;
  List<CartItem> cartItems = [];
  Map<String, int> localQuantities = {};
  late CartBloc cartBloc;
  int addressIdPayment = 0;

  @override
  void initState() {
    super.initState();
    _updatePriceTotals();
    cartBloc = BlocProvider.of<CartBloc>(widget.args.context);

    cartBloc.add(GetCart());
  }

  void handleQuantityChange(
      String key, int productId, String productType, int newQuantity) {
    setState(() {
      localQuantities[key] = newQuantity;
    });

    BlocProvider.of<CartBloc>(context).add(
      AddToCart(
          productId: productId,
          quantity: newQuantity,
          productType: productType),
    );
  }

  void _updatePriceTotals() {
    int totalPrice = 0;
    int totalTax = 0;

    for (final item in cartItems) {
      final qty = localQuantities["${item.productId}-${item.productType}"] ??
          item.quantity;
      totalPrice += (qty * item.sellingPrice).toInt();
      totalTax += (qty * item.taxPriceForEachUnit).toInt();
    }

    context.read<PriceupdateBloc>().add(
          UpdateProductPrice(totalPrice: totalPrice, totalTax: totalTax),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PriceupdateBloc(),
      child: PopScope(
        canPop: false,
        onPopInvoked: (v) => context.pop(true),
        child: CustomScaffold(
          appBar: CustomAppBar(
            title: "My Cart",
            leadingWidget: BackButton(
              onPressed: () => context.pop(true),
            ),
          ),
          body: MultiBlocProvider(
            providers: [
              BlocProvider.value(
                value: BlocProvider.of<CartBloc>(widget.args.context)
                  ..add(GetCart()),
              ),
              BlocProvider(create: (_) => PriceupdateBloc()),
            ],
            child: BlocListener<CartBloc, CartState>(
              listener: (context, state) {
                print("....statacart........$state");
                if (state is PaymentSession) {
                  CashFreePaymentService service = CashFreePaymentService();
                  service.startPayment(
                      orderId: state.data.cashFreeOrderId ?? "",
                      sessionId: state.data.paymentSessionId ?? "",
                      onSuccess: (String text) {
                        print("....payment Failed...su.....");
                        // if (mounted) {
                        //   CustomSnackBar(message: text, context: context)
                        //       .showSuccess();
                        // }

                        cartBloc.add(VerifyPaymentEvent(
                            id: state.data.cashFreeOrderId ?? ""));
                      },
                      onError: (_, text) {
                        if (mounted) {
                          CustomSnackBar(message: text, context: context)
                              .showError();
                        }
                        print("....payment Failed....Error....");
                      });
                }
                if (state is PaymentErrorState) {
                  if (mounted) {
                    CustomSnackBar(message: state.data, context: context)
                        .showError();
                  }

                  print(".......aaaa${state.data}");
                }
                if (state is PaymentVerificationState) {
                  if (!mounted) return;

                  showDialog(
                    context: context,
                    builder: (dialogContext) {
                      Future.delayed(const Duration(seconds: 3), () {
                        if (mounted && Navigator.of(dialogContext).canPop()) {
                          Navigator.of(dialogContext).pop();
                        }
                      });

                      return CustomSuccessDialog(
                        amount: state.data.orderAmount ?? '',
                        isSuccess: state.data.orderStatus == 'PAID',
                      );
                    },
                  ).then((val) {
                    if (mounted && state.data.orderStatus == 'PAID') {
                      if (Navigator.of(context).canPop()) {
                        Navigator.of(context).pop();
                      }
                    }
                  });

                  // if(mounted) {
                  //   showDialog(
                  //     context: context,
                  //     builder: (context) {
                  //       Future.delayed(const Duration(seconds: 3), () {
                  //         if (context.canPop()) {
                  //           context.pop();
                  //         }
                  //       });
                  //
                  //       return CustomSuccessDialog(
                  //         amount: state.data.orderAmount ?? '',
                  //         isSuccess: state.data.orderStatus == 'PAID',
                  //       );
                  //     },
                  //   ).then((val) {
                  //     if (state.data.orderStatus == 'PAID') {
                  //       context.pop();
                  //     }
                  //   });
                  // }
                }
                if (state is Cart) {
                  if (isCartLoading) {
                    cartItems = List.from(state.data.cartItems);
                    localCartItems = state.data;
                    isCartLoading = false;

                    localQuantities.clear();
                    for (var item in cartItems) {
                      final key = "${item.productId}-${item.productType}";
                      localQuantities[key] = item.quantity;
                    }
                  } else {
                    for (var item in state.data.cartItems) {
                      final key = "${item.productId}-${item.productType}";
                      localQuantities[key] = item.quantity;
                    }
                  }
                }
              },
              child: BlocBuilder<CartBloc, CartState>(
                builder: (context, state) {
                  if (isCartLoading) {
                    return const CartShimmer();
                  }
                  if (cartItems.isEmpty) {
                    return const Center(child: Text("No item Found"));
                  }
                  //return const CartShimmer();

                  return SingleChildScrollView(
                    child: Column(
                      children: [
                        ListView.builder(
                            itemCount: cartItems.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              final item = cartItems[index];
                              final key =
                                  "${item.productId}-${item.productType}";
                              final localQty =
                                  localQuantities[key] ?? item.quantity;

                              return KeyedSubtree(
                                key: ValueKey(key),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: MyCartWidget(
                                      cartImage: item.image,
                                      cartPrize: item.sellingPrice,
                                      cartRating: "",
                                      cartName: item.productName,
                                      cartDelivery: item.productName,
                                      cartOffer: item.productName,
                                      quantity: localQty,
                                      productType: item.productType,
                                      productId: item.productId,
                                      mrp: item.price,
                                      tax: item.taxPriceForEachUnit.toInt(),
                                      onTap: () {
                                        context.push(
                                          Routes.productDetailsScreen,
                                          extra: ProductDetailsScreenArgs(
                                            productId: item.productId,
                                            productType: item.productType,
                                            context: context,
                                          ),
                                        );
                                      },
                                      increment: localQuantities[key]! >=
                                              item.quantity
                                          ? () {
                                              CustomSnackBar(
                                                context: context,
                                                message: "Out Of stock",
                                              ).showWarning();
                                            }
                                          : () {
                                              context
                                                  .read<CartBloc>()
                                                  .add(AddToCart(
                                                    productId: item.productId,
                                                    quantity:
                                                        localQuantities[key]!,
                                                    productType:
                                                        item.productType,
                                                  ));
                                            },
                                      decrement: () {
                                        _updatePriceTotals();
                                        if (localQty > 1) {
                                          setState(() {
                                            localQuantities[key] = localQty - 1;
                                          });
                                          context
                                              .read<CartBloc>()
                                              .add(AddToCart(
                                                productId: item.productId,
                                                quantity: localQuantities[key]!,
                                                productType: item.productType,
                                              ));
                                        } else {
                                          // Quantity becomes zero, remove item completely
                                          setState(() {
                                            cartItems.removeWhere((e) =>
                                                e.productId == item.productId &&
                                                e.productType ==
                                                    item.productType);
                                            localQuantities.remove(key);
                                          });
                                          context
                                              .read<CartBloc>()
                                              .add(AddToCart(
                                                productId: item.productId,
                                                quantity: 0,
                                                productType: item.productType,
                                              ));
                                        }

                                        // _updatePriceTotals();
                                      }

                                      // decrement: () {
                                      //   if (localQty > 0) {
                                      //     setState(() {
                                      //       localQuantities[key] = localQty - 1;
                                      //     });
                                      //     context.read<CartBloc>().add(AddToCart(
                                      //           productId: item.productId,
                                      //           quantity: localQuantities[key]!,
                                      //           productType: item.productType,
                                      //         ));
                                      //     _updatePriceTotals();
                                      //   }
                                      // },
                                      ),
                                ),
                              );
                            }),
                        20.hGap,
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 1.w),
                          child: ShippingAddressScreen(
                            redeemText:
                                "Redeem ${localCartItems.mudraSavings ?? 0} Mudras",
                            onAddressFetched: (addressId) {
                              addressIdPayment = int.parse(addressId);
                              // Example: _selectedAddressId = addressId;
                            },
                          ),
                        ),
                        0.hGap,
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12.0),
                          child: Container(
                            height: 60.h,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFFAE6F29),
                                  Color(0xFFF2CF66),
                                  Color(0xFFFFEAAE),
                                  Color(0xFFCD9738),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: const EdgeInsets.all(1.5),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 8),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Image.asset(
                                        AssetsPath.mudrapng,
                                        height: 20,
                                        width: 20,
                                        fit: BoxFit.contain,
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        "Redeem ${localCartItems.mudraSavings ?? 0} Mudras",
                                        style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                            fontFamily: "CabinetGrotesk"),
                                      ),
                                    ],
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        isChecked = !isChecked;
                                      });
                                    },
                                    child: SvgPicture.asset(
                                      isChecked
                                          ? SvgIcons.checkicon
                                          : SvgIcons.checkbox2,
                                      height: 24,
                                      width: 24,
                                      color: isChecked
                                          ? Colors.green
                                          : Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        30.hGap,
                        const Padding(
                          padding: EdgeInsets.only(left: 12.0),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Bill Summary',
                              style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black,
                                  fontFamily: "CabinetGrotesk"),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Padding(
                          padding: const EdgeInsets.only(right: 12, left: 12),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    "Item Total ",
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: "Manrope",
                                      color: Colors.black,
                                    ),
                                  ),
                                  BlocBuilder<PriceupdateBloc,
                                      PriceupdateState>(
                                    builder: (context, state) {
                                      if (state is UpdateProductPriceState) {
                                        return Text(
                                          ' ₹${state.totalPrice}',
                                          style: const TextStyle(
                                              fontWeight: FontWeight.bold),
                                        );
                                      }
                                      return const SizedBox();
                                    },
                                  ),
                                ],
                              ),
                              10.hGap,
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    "Tax ",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: "Manrope",
                                      color: Color(0xff8C5E26),
                                    ),
                                  ),
                                  BlocBuilder<PriceupdateBloc,
                                      PriceupdateState>(
                                    builder: (context, state) {
                                      if (state is UpdateProductPriceState) {
                                        return Text(
                                          ' ₹${state.tax}',
                                          style: const TextStyle(
                                              fontWeight: FontWeight.bold),
                                        );
                                      }
                                      return const SizedBox();
                                    },
                                  ),
                                ],
                              ),
                              10.hGap,
                              if (isChecked)
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      "Saving using Daiv Mudras ",
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w400,
                                        fontFamily: "Manrope",
                                        color: Colors.black,
                                      ),
                                    ),
                                    Text(
                                      "-${localCartItems.mudraSavings}",
                                      style: const TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xff47B881),
                                          fontFamily: "CabinetGrotesk"),
                                    )
                                  ],
                                ),
                              10.hGap,
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    "Total Amount",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: "Manrope",
                                      color: Colors.black,
                                    ),
                                  ),
                                  BlocBuilder<PriceupdateBloc,
                                      PriceupdateState>(
                                    builder: (context, state) {
                                      double value =
                                          localCartItems.mudraSavings ?? 0;

                                      print(
                                          ".....mudra...${localCartItems.mudraSavings}");
                                      if (state is UpdateProductPriceState) {
                                        return Text(
                                          '₹${(state.totalPrice + state.tax) - (isChecked ? value ?? 0 : 0)}',
                                          style: const TextStyle(
                                              fontSize: 19,
                                              fontWeight: FontWeight.w600,
                                              fontFamily: "CabinetGrotesk"),
                                        );
                                      }
                                      return const SizedBox();
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        130.hGap
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          bottomNavigationBar: Container(
            color: Colors.transparent,
            child: Container(
              height: 110.h,
              decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                      topRight: Radius.circular(15),
                      topLeft: Radius.circular(15)),
                  color: Colors.white),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Center(
                  child: CommonElevatedButton(
                    width: MediaQuery.of(context).size.width,
                    onPressed: () {
                      cartBloc.add(InitiatePayment(
                          cartId: localCartItems.cartId ?? 0,
                          addressId: addressIdPayment));
                    },
                    label: 'Proceed to Checkout',
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MyCartWidget extends StatefulWidget {
  final String cartImage;
  final num cartPrize;
  final String cartRating;
  final String cartName;
  final String cartDelivery;
  final String cartOffer;
  final int quantity;
  final int productId;
  final String productType;
  final num mrp;
  final int tax;
  final VoidCallback onTap;
  final VoidCallback increment;
  final VoidCallback decrement;

  const MyCartWidget({
    super.key,
    required this.cartImage,
    required this.cartPrize,
    required this.cartRating,
    required this.cartName,
    required this.cartDelivery,
    required this.cartOffer,
    required this.quantity,
    required this.productType,
    required this.productId,
    required this.tax,
    required this.mrp,
    required this.onTap,
    required this.decrement,
    required this.increment,
  });

  static List<Map<String, dynamic>> productTotalsList = [];

  @override
  State<MyCartWidget> createState() => _MyCartWidgetState();
}

class _MyCartWidgetState extends State<MyCartWidget> {
  int quantity = -1;

  void updateProductTotalsList() {
    final productTotalPrice = quantity * widget.cartPrize;
    final tax = quantity * widget.tax;

    // Always remove the old entry first
    MyCartWidget.productTotalsList.removeWhere((map) =>
        map['productId'] == widget.productId &&
        map['productType'] == widget.productType);

    // Add again only if quantity > 0
    if (widget.quantity > 0) {
      MyCartWidget.productTotalsList.add({
        'productId': widget.productId,
        'productType': widget.productType,
        'totalPrice': productTotalPrice,
        'totalTax': tax,
      });
    }

    final totalSum = MyCartWidget.productTotalsList.fold<num>(
      0,
      (sum, map) => sum + (map['totalPrice'] as num),
    );
    final totalTax = MyCartWidget.productTotalsList.fold<num>(
      0,
      (sum, map) => sum + (map['totalTax'] as num),
    );

    BlocProvider.of<PriceupdateBloc>(context).add(
      UpdateProductPrice(
        totalPrice: totalSum.toInt(),
        totalTax: totalTax.toInt(),
      ),
    );
  }

  @override
  void initState() {
    quantity = widget.quantity;
    updateProductTotalsList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    String off = (((widget.mrp - widget.cartPrize) * 100) / widget.mrp)
        .ceil()
        .toString();
    return CustomPaint(
      painter: GradientBorderPainter(),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Colors.transparent,
          ),
          padding: const EdgeInsets.all(15),
          child: Row(
            children: [
              Container(
                width: 90.w,
                height: 90.w,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    image:
                        DecorationImage(image: NetworkImage(widget.cartImage))),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.cartName.isNotEmpty
                        ? widget.cartName
                        : 'Unknown Item',
                    maxLines: 1,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      fontFamily: 'CabinetGrotesk',
                    ),
                  ),
                  2.hGap,
                  Row(children: [
                    Text(
                      "₹${widget.cartPrize.toStringAsFixed(2)}",
                      style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                          fontFamily: "CabinetGrotesk"),
                    ),
                    4.wGap,
                    Text(
                      "₹${widget.mrp}",
                      style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff8D8E9F),
                          decoration: TextDecoration.lineThrough,
                          fontFamily: "Manrope"),
                    ),
                    2.wGap,
                    Text(
                      "$off% OFF",
                      style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFCD9738),
                          fontFamily: "CabinetGrotesk"),
                    ),
                  ]),
                  const Text(
                    "Delivery By 7 Oct 2025",
                    style: TextStyle(
                        fontSize: 12,
                        color: Colors.black,
                        fontWeight: FontWeight.w600),
                  ),
                  10.hGap,
                  Row(
                    children: [
                      GestureDetector(
                        onTap: widget.quantity > 0
                            ? () {
                                setState(() {
                                  quantity--;
                                });

                                widget.decrement();
                                updateProductTotalsList();
                              }
                            : null,
                        child: Container(
                          width: 29.w,
                          height: 29.w,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: CustomPaint(
                            painter: GradientBorderPainter(),
                            child: Center(
                              child: SvgPicture.asset(
                                SvgIcons.minus,
                                width: 11,
                                color: widget.quantity > 0
                                    ? Colors.black
                                    : Colors.grey,
                              ),
                            ),
                          ),
                        ),
                      ),
                      5.wGap,
                      SizedBox(
                        width: 29.w,
                        height: 29.w,
                        child: Center(
                          child: Text(
                            widget.quantity.toString().padLeft(2, '0'),
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                      5.wGap,
                      GestureDetector(
                        onTap: widget.quantity < 5
                            ? () {
                                setState(() {
                                  quantity++;
                                });

                                widget.increment();
                                updateProductTotalsList();
                              }
                            : null,
                        child: Container(
                          width: 29.w,
                          height: 29.w,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: CustomPaint(
                            painter: GradientBorderPainter(),
                            child: const Center(
                              child: Text(
                                '+',
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
