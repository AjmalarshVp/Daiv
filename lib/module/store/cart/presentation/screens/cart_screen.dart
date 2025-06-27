import 'package:daiv/config/ui_themes/style/custom_colors.dart';
import 'package:daiv/module/pujari/presentation/screens/booked_pujari_screen.dart';
import 'package:daiv/module/store/cart/presentation/bloc/cart_bloc.dart';
import 'package:daiv/module/store/cart/presentation/widgets/my_cart_widget.dart';
import 'package:daiv/module/store/cart/presentation/widgets/shipping_address_widget.dart';
import 'package:daiv/module/store_module/presentation/widget/bill_summary_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../bloc/price_update/priceupdate_bloc.dart';
import 'arguments/cart_screen_args.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({required this.args, super.key});

  final CartScreenArgs args;

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  ValueNotifier<bool> isDisabled = ValueNotifier(true);
  num finalPrice = 0;
  bool isChecked = true;
  double mudraCoin = 0;
  late CartBloc cartBloc;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    return CustomScaffold(
      appBar: CustomAppBar(title: "My Cart"),
      body: MultiBlocProvider(
        providers: [
          BlocProvider.value(
            value: BlocProvider.of<CartBloc>(widget.args.context)
              ..add(GetCart()),
          ),
          BlocProvider(
            create: (context) => PriceupdateBloc(),
          ),
        ],
        child: BlocBuilder<CartBloc, CartState>(builder: (context, state) {
          if (state is Cart) {
            if (state.data.cartItems.isEmpty) {
              return const Center(
                child: Text("No Item Found"),
              );
            }
            return SingleChildScrollView(
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: state.data.cartItems.length,
                        itemBuilder: (context, index) {
                          mudraCoin = state.data.mudraSavings ?? 0;
                          finalPrice =
                              state.data.cartItems[index].sellingPrice *
                                  state.data.cartItems[index].quantity;
                          return Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: MyCartWidget(
                                  cartImage: state.data.cartItems[index].image,
                                  cartPrize:
                                      state.data.cartItems[index].sellingPrice,
                                  cartRating: "",
                                  cartName:
                                      state.data.cartItems[index].productName,
                                  cartDelivery:
                                      state.data.cartItems[index].productName,
                                  cartOffer:
                                      state.data.cartItems[index].productName,
                                  itemAddedIntCard:
                                      state.data.cartItems[index].quantity,
                                  productType:
                                      state.data.cartItems[index].productType,
                                  productId:
                                      state.data.cartItems[index].productId,
                                  mrp: state.data.cartItems[index].price,
                                  tax: state
                                      .data.cartItems[index].taxPriceForEachUnit
                                      .toInt(),
                                ),
                              ),
                              15.hGap,
                            ],
                          );
                        },
                      ),

                      const SizedBox(height: 12),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0),
                        child: ShippingAddressScreen(
                          redeemText:
                              "Redeem ${state.data.mudraSavings ?? 0} Mudras",
                        ),
                      ),
                      4.hGap,
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12.0),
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
                          padding: EdgeInsets.all(1.5),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: EdgeInsets.symmetric(
                                horizontal: 12, vertical: 8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Image.asset(
                                      AssetsPath.mudrapng,
                                      height: 20,
                                      width: 20,
                                      fit: BoxFit.contain,
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      "Redeem ${state.data.mudraSavings ?? 0} Mudras",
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
                                    color:
                                        isChecked ? Colors.green : Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      20.hGap,
                      const Padding(
                        padding: EdgeInsets.only(left: 12.0),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Bill Summary',
                            style: TextStyle(
                                fontSize: 20,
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Item Total ",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    fontFamily: "Manrope",
                                    color: Colors.black,
                                  ),
                                ),
                                BlocBuilder<PriceupdateBloc, PriceupdateState>(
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
                                // Text(
                                //   "₹${finalPrice.toString()}",
                                //   style: TextStyle(
                                //       fontSize: 17,
                                //       fontWeight: FontWeight.w600,
                                //       fontFamily: "CabinetGrotesk"),
                                // )
                              ],
                            ),
                            10.hGap,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  "Tax ",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    fontFamily: "Manrope",
                                    color: Color(0xff8C5E26),
                                  ),
                                ),

                                BlocBuilder<PriceupdateBloc, PriceupdateState>(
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
                                // Text(
                                //   "₹1400",
                                //   style: TextStyle(
                                //     fontSize: 17,
                                //     fontWeight: FontWeight.w600,
                                //     fontFamily: "CabinetGrotesk",
                                //     color: Color(0xff8C5E26),
                                //   ),
                                // )
                              ],
                            ),
                            10.hGap,
                            const Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Saving using Daiv  Mudras ",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    fontFamily: "Manrope",
                                    color: Colors.black,
                                  ),
                                ),
                                Text(
                                  "-50",
                                  style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xff47B881),
                                      fontFamily: "CabinetGrotesk"),
                                )
                              ],
                            ),
                            10.hGap,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Total Amount",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: "Manrope",
                                    color: Colors.black,
                                  ),
                                ),
                                BlocBuilder<PriceupdateBloc, PriceupdateState>(
                                  builder: (context, state) {
                                    if (state is UpdateProductPriceState) {
                                      return Text(
                                        '₹${(state.totalPrice + state.tax) - (isChecked ? mudraCoin : 0)}',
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

                      // ListView.builder(
                      //   shrinkWrap: true,
                      //   physics: const NeverScrollableScrollPhysics(),
                      //   itemCount: items.length,
                      //   itemBuilder: (context, index) {
                      //     String itemAmount = items[index]['itemAmount'] ?? '';
                      //     // Check if the amount is negative
                      //     bool isNegative = itemAmount.contains('-');
                      //
                      //     return BillSummaryWidget(
                      //       itemName: items[index]['itemName'] ?? '',
                      //       itemAmount: itemAmount,
                      //       itemAmountColor: isNegative
                      //           ? Colors.red
                      //           : Colors
                      //               .black, // Apply red color for negative amounts
                      //     );
                      //   },
                      // ),

                      130.hGap
                    ],
                  ),
                ),
              ),
            );
          }
          return const SizedBox();
        }),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Container(
        color: Colors.transparent,
        child: Container(
          height: 110.h,
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                  topRight: Radius.circular(15), topLeft: Radius.circular(15)),
              color: Colors.white),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: CommonElevatedButton(
                width: MediaQuery.of(context).size.width,
                onPressed: () {
                  // context.push(
                  //   Routes.cartWithoutAddressScreen,
                  //   extra: MyCartPujariArgs(
                  //     imagepath: widget.args.imagepath,
                  //     pujariName: widget.args.pujariName,
                  //     selectedPrize: 'selectedPrize',
                  //     selectedPreference: 'selectedPreference',
                  //   ),
                  // );
                },
                label: 'Proceed to Checkout',
              ),
            ),
          ),
        ),
      ),
      // bottomSheet: Container(
      //   height: 84.h,
      //   color: themeData.extension<CustomColors>()!.blackColor.primary,
      //   padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 18.0),
      //   child: ValueListenableBuilder(
      //       valueListenable: isDisabled,
      //       builder: (context, value, _) {
      //         return CommonElevatedButton(
      //           label: "Proceed to Checkout",
      //           width: MediaQuery.of(context).size.width,
      //           isDisable: value,
      //         );
      //       }),
      // ),
      // floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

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
