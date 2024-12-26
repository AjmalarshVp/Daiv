import 'package:daiv/config/ui_themes/style/custom_colors.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/store/address/domain/address_repo_impl.dart';
import 'package:daiv/module/store/address/presentation/bloc/address_bloc.dart';
import 'package:daiv/module/store/cart/data/model/cart_model.dart';
import 'package:daiv/module/store/cart/presentation/bloc/cart_bloc.dart';
import 'package:daiv/module/store/cart/presentation/widgets/cart_item_card.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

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
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListView.separated(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: state.data.cartItems.length,
                      itemBuilder: (BuildContext context, int index) {
                        List<CartItem> cartItems = state.data.cartItems;
                        return ProductItemWidget(
                          product: cartItems[index],
                          onQuantityChanged: (int quantity) {},
                        );
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return Divider(
                          color: themeData.cardColor,
                        );
                      },
                    ),
                    25.hGap,
                    BlocProvider(
                      create: (context) =>
                          AddressBloc(addressRepo: AddressRepoImpl())
                            ..add(GetDefaultAddress()),
                      child: BlocConsumer<AddressBloc, AddressState>(
                        listener: (context, state) {
                          isDisabled.value = false;
                        },
                        builder: (context, state) {
                          if (state is DefaultAddressState) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "Shipping Address",
                                      style: themeData
                                          .extension<TextStyleThemeExtension>()!
                                          .semiBold18!,
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        context
                                            .push(Routes.addressLandingScreen);
                                      },
                                      child: Text(
                                        "Change",
                                        style: themeData
                                            .extension<
                                                TextStyleThemeExtension>()!
                                            .medium20!
                                            .copyWith(
                                                fontSize: 15,
                                                decoration:
                                                    TextDecoration.underline),
                                      ),
                                    )
                                  ],
                                ),
                                10.hGap,
                                Text(
                                  state.address.name,
                                  style: themeData
                                      .extension<TextStyleThemeExtension>()!
                                      .medium20!
                                      .copyWith(
                                        fontSize: 14,
                                      ),
                                ),
                                10.hGap,
                                Text(
                                  "${state.address.addressLine1}, ${state.address.addressLine2}, ${state.address.city}, ${state.address.state} - ${state.address.pinCode}",
                                  style: themeData
                                      .extension<TextStyleThemeExtension>()!
                                      .medium20!
                                      .copyWith(
                                          fontSize: 14,
                                          color: const Color(0xffACAEC3)),
                                ),
                                15.hGap,
                              ],
                            );
                          } else {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "Shipping Address",
                                      style: themeData
                                          .extension<TextStyleThemeExtension>()!
                                          .semiBold18!,
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        context
                                            .push(Routes.addressLandingScreen);
                                      },
                                      child: Text(
                                        "Add",
                                        style: themeData
                                            .extension<
                                                TextStyleThemeExtension>()!
                                            .medium20!
                                            .copyWith(
                                                fontSize: 15,
                                                decoration:
                                                    TextDecoration.underline),
                                      ),
                                    )
                                  ],
                                ),
                                10.hGap,
                                Text(
                                  "No address added.",
                                  style: themeData
                                      .extension<TextStyleThemeExtension>()!
                                      .medium20!
                                      .copyWith(
                                          fontSize: 14,
                                          color: const Color(0xffACAEC3)),
                                ),
                                15.hGap,
                              ],
                            );
                          }
                        },
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextWidget(
                            textContent: 'Pricing details',
                            tStyle: themeData
                                .extension<TextStyleThemeExtension>()!
                                .semiBold18!),
                        12.hGap,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextWidget(
                                textContent: 'Shipping charge',
                                tStyle: themeData
                                    .extension<TextStyleThemeExtension>()!
                                    .regular12!),
                            TextWidget(
                                textContent: 'Free',
                                tStyle: themeData
                                    .extension<TextStyleThemeExtension>()!
                                    .regular12!
                                    .copyWith(color: themeData.primaryColor)),
                          ],
                        ),
                        10.hGap,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                TextWidget(
                                    textContent: 'Amount ',
                                    tStyle: themeData
                                        .extension<TextStyleThemeExtension>()!
                                        .regular12!),
                                TextWidget(
                                    textContent: '(inclusive of taxes)',
                                    tStyle: themeData
                                        .extension<TextStyleThemeExtension>()!
                                        .regular12Grey!),
                              ],
                            ),
                            TextWidget(
                                textContent: '₹ ${state.data.totalCartPrice}',
                                tStyle: themeData
                                    .extension<TextStyleThemeExtension>()!
                                    .regular12!),
                          ],
                        ),
                        10.hGap,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextWidget(
                                textContent: 'You Pay',
                                tStyle: themeData
                                    .extension<TextStyleThemeExtension>()!
                                    .bold16!),
                            TextWidget(
                                textContent: '₹ ${state.data.totalCartPrice}',
                                tStyle: themeData
                                    .extension<TextStyleThemeExtension>()!
                                    .bold16!),
                          ],
                        ),
                        100.hGap,
                      ],
                    )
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
