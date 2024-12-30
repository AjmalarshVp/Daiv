import 'package:daiv/config/ui_themes/style/custom_colors.dart';
import 'package:daiv/module/store/cart/presentation/bloc/cart_bloc.dart';
import 'package:daiv/module/store/cart/presentation/widgets/my_cart_widget.dart';
import 'package:daiv/module/store/cart/presentation/widgets/shipping_address_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'arguments/cart_screen_args.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({required this.args, super.key});

  final CartScreenArgs args;

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  ValueNotifier<bool> isDisabled = ValueNotifier(true);

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    return CustomScaffold(
      appBar: CustomAppBar(title: "My Cart"),
      body: BlocProvider.value(
        value: BlocProvider.of<CartBloc>(widget.args.context),
        child: BlocBuilder<CartBloc, CartState>(builder: (context, state) {
          if (state is Cart) {
            if (state.data.cartItems.isEmpty) {
              return const SizedBox();
            }
            return SingleChildScrollView(
              child: SafeArea(
                child: Column(
                  children: [
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state.data.cartItems.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 8.0, horizontal: 12.0),
                          child: Column(
                            children: [
                              MyCartWidget(
                                  cartImage: state.data.cartItems[index].image,
                                  cartPrize: state.data.cartItems[index].price
                                      .toString(),
                                  cartRating: "",
                                  cartName:
                                      state.data.cartItems[index].productName,
                                  cartDelivery:
                                      state.data.cartItems[index].productName,
                                  cartOffer:
                                      state.data.cartItems[index].productName),
                              12.hGap,
                            ],
                          ),
                        );
                      },
                    ),
                    // SizedBox(height: 12),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12.0),
                      child: ShippingAddress(
                        redeemText: 'Redeem 50 Mudras',
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(left: 12.0),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Bill Summary(2 Items)',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 12),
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
                  ],
                ),
              ),
            );
          }
          return const SizedBox();
        }),
      ),
      bottomSheet: Container(
        height: 84.h,
        color: themeData.extension<CustomColors>()!.blackColor.primary,
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 18.0),
        child: ValueListenableBuilder(
            valueListenable: isDisabled,
            builder: (context, value, _) {
              return CommonElevatedButton(
                label: "Proceed to Checkout",
                width: MediaQuery.of(context).size.width,
                isDisable: value,
              );
            }),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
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
