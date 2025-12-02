import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/pujari/data/model/booking_pooja.dart'
    show BookingPooja;
import 'package:daiv/module/pujari/presentation/arguments/my_cart_pujari_args.dart';
import 'package:daiv/module/pujari/presentation/bloc/pujari_bloc.dart';
import 'package:daiv/module/pujari/presentation/widgets/my_cart_widget.dart';
import 'package:daiv/module/store/address/domain/address_repo_impl.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart' show SvgIcons;
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/cash_free_pg/cash_free_pg_service.dart';
import '../../../../utils/common_widgets/custom_snack_bar.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';
import '../../../../utils/constants/routes_name.dart';
import '../../../store/address/presentation/bloc/address_bloc.dart';
import '../../domain/pujari_repo_impl.dart';
import '../widgets/custom_success_dialog_widget.dart';

class MyCartPujariScreen extends StatefulWidget {
  final MyCartPujariArgs args;

  const MyCartPujariScreen({
    super.key,
    required this.args,
  });

  @override
  _MyCartPujariScreenState createState() => _MyCartPujariScreenState();
}

class _MyCartPujariScreenState extends State<MyCartPujariScreen> {
  bool isChecked = true;
  double mudraCoin = 0;
  int addressId = -1;

  late PujariBloc _bloc;

  late AddressBloc _addressBloc;
  final ValueNotifier<bool> isButtonLoading = ValueNotifier(false);

  @override
  void initState() {
    _addressBloc = AddressBloc(addressRepo: AddressRepoImpl())
      ..add(GetAllAddress());

    _bloc = PujariBloc(PujariRepoImpl());
    super.initState();
  }

  void _showOutOfStockSnackBar(String error) {
    CustomSnackBar(
      context: context,
      message: error,
    ).showWarning();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => _bloc,
        ),
        BlocProvider(
          create: (context) => _addressBloc,
        )
      ],
      child: CustomScaffold(
        backgroundColor: const Color(0xfff4d5cf),
        appBar: CustomAppBar(
          title: 'My Cart ',
          backGroundColor: Colors.white70,
        ),
        body: MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) => _bloc,
            ),
            BlocProvider(
              create: (context) => _addressBloc,
            )
          ],
          child: SingleChildScrollView(
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: EdgeInsets.only(right: 6.w, left: 6.w),
                child: BlocListener<PujariBloc, PujariState>(
                  listener: (context, state) {
                    if (state is BookingPujariErrorState) {
                      _showOutOfStockSnackBar(state.error);
                    }
                    if (state is PaymentVerificationPujaState) {
                      if (mounted) {
                        showDialog(
                          context: context,
                          builder: (context) {
                            Future.delayed(const Duration(seconds: 3), () {
                              if (context.canPop()) {
                                context.pop();
                              }
                            });

                            return CustomSuccessDialog(
                              amount: state.data.orderAmount ?? '',
                              isSuccess: state.data.orderStatus == 'PAID',
                            );
                          },
                        ).then((val) {
                          if (state.data.orderStatus == 'PAID') {
                            context.pop();
                            context.pop();
                            context.pop();
                          }
                        });
                      }
                    }
                    if (state is BookingPujaSuccessState) {
                      isButtonLoading.value = false;
                      CashFreePaymentService service = CashFreePaymentService();
                      service.startPayment(
                          orderId: state.data.orderId ?? '',
                          sessionId: state.data.sessionId ?? '',
                          onSuccess: (String text) {
                            print(
                                'object------------------------------------------------------02');

                            _bloc.add(VerifyPaymentEventPuja(
                                id: state.data.orderId ?? ''));
                            isButtonLoading.value = false;
                          },
                          onError: (_, text) {
                            isButtonLoading.value = false;
                            print(
                                'object------------------------------------------------------09');
                            CustomSnackBar(
                                    message: "Payment Cancelled",
                                    context: context)
                                .showError();
                          });
                    }
                  },
                  child: Column(
                    children: [
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: 1,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 8.0, horizontal: 12.0),
                            child: Column(
                              children: [
                                MyCartWidget(
                                  cartImage: widget.args.imagepath,
                                  PujariName: widget.args.pujariName,
                                  selectedPrize: widget.args.getPujariCart.price
                                      .toString(),
                                  selectedPreference:
                                      widget.args.selectedPreference,
                                  mode: widget.args.getPujariCart
                                          .availabilityMode ??
                                      "",
                                  timeslot:
                                      widget.args.getPujariCart.time ?? "",
                                  scheduleDate: widget.args.getPujariCart.date
                                          .toString() ??
                                      "",
                                  pujaName: widget.args.poojaName,
                                ),
                                const SizedBox(height: 12),
                              ],
                            ),
                          );
                        },
                      ),
                      !widget.args.isOnline
                          ? Padding(
                              padding: EdgeInsets.symmetric(horizontal: 1.w),
                              child: BlocListener<AddressBloc, AddressState>(
                                listener: (context, state) {
                                  if (state is AddressDeletedState) {
                                    context
                                        .read<AddressBloc>()
                                        .add(GetAllAddress());
                                  }
                                },
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(left: 7.w),
                                      child: const Text(
                                        'Puja Location',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black,
                                          fontFamily: 'CabinetGrotesk',
                                        ),
                                      ),
                                    ),
                                    10.hGap,
                                    BlocBuilder<AddressBloc, AddressState>(
                                      builder: (context, state) {
                                        if (state is ShippingAddressState) {
                                          if (state
                                              .addresses.addresses.isNotEmpty) {
                                            final defaultAddress = state
                                                .addresses.addresses
                                                .firstWhere(
                                              (e) => e.isDefault == true,
                                              orElse: () => state
                                                  .addresses.addresses.first,
                                            );

                                            // WidgetsBinding.instance
                                            //     .addPostFrameCallback((_) {
                                            addressId =
                                                defaultAddress.addressId;
                                            // });

                                            return Padding(
                                              padding: const EdgeInsets.only(
                                                  bottom: 16.0),
                                              child: Column(
                                                children: [
                                                  Container(
                                                    width:
                                                        MediaQuery.of(context)
                                                            .size
                                                            .width,
                                                    decoration: BoxDecoration(
                                                      color: const Color(
                                                          0xffF6F1EB),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12),
                                                      // border: Border.all(
                                                      //     color: Colors.brown.withOpacity(0.3)),
                                                    ),
                                                    padding:
                                                        const EdgeInsets.all(
                                                            16),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        TextWidget(
                                                          textContent:
                                                              '${defaultAddress.addressLine1}, ${defaultAddress.addressLine2}, ${defaultAddress.city ?? ""}, ${defaultAddress.state ?? ""} - ${defaultAddress.pinCode}',
                                                          tStyle: style
                                                              .medium14Black!
                                                              .copyWith(
                                                            color: Colors.black,
                                                            height: 1.5,
                                                          ),
                                                          tAlign:
                                                              TextAlign.start,
                                                        ),
                                                        5.hGap,
                                                        if (defaultAddress
                                                            .phoneNumber
                                                            .isNotEmpty)
                                                          TextWidget(
                                                            textContent:
                                                                'Contact - ${defaultAddress.phoneNumber}',
                                                            tStyle: style
                                                                .medium14!
                                                                .copyWith(
                                                                    color: Colors
                                                                        .black),
                                                          ),
                                                      ],
                                                    ),
                                                  ),
                                                  8.hGap,
                                                  Align(
                                                    alignment:
                                                        Alignment.centerRight,
                                                    child: GestureDetector(
                                                      onTap: () async {
                                                        final result = await context
                                                            .push(Routes
                                                                .ecommAddressLandingScreen);
                                                        if (result == true) {
                                                          context
                                                              .read<
                                                                  AddressBloc>()
                                                              .add(
                                                                  GetAllAddress());
                                                        }
                                                      },
                                                      child: const Text(
                                                        "Change Address",
                                                        style: TextStyle(
                                                            color: Color(
                                                                0xffA06329),
                                                            fontSize: 15,
                                                            decoration:
                                                                TextDecoration
                                                                    .underline),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          } else {
                                            return _buildAddAddressButton(
                                                style, context);
                                          }
                                        }

                                        return const Padding(
                                          padding: EdgeInsets.all(16),
                                          child: Center(
                                              child:
                                                  CircularProgressIndicator()),
                                        );
                                      },
                                    ),
                                    1.hGap,
                                  ],
                                ),
                              ),

                              // ShippingAddressScreen(
                              //   redeemText:
                              //       "Redeem ${widget.args.getPujariCart.savingsUsingMudras ?? 0} Mudras",
                              //   onAddressFetched: (id) =>
                              //       addressId.value = int.parse(id),
                              // ),
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(left: 7.w),
                                  child: const Text(
                                    'Keep a note: ',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black,
                                      fontFamily: 'CabinetGrotesk',
                                    ),
                                  ),
                                ),
                                10.hGap,
                                Container(
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                    color: const Color(0xffF6F1EB),
                                    borderRadius: BorderRadius.circular(12),
                                    // border: Border.all(
                                    //     color: Colors.brown.withOpacity(0.3)),
                                  ),
                                  padding: const EdgeInsets.all(16),
                                  child: const Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                          "Your online puja link, Purohit contact details & Samagri list for your booked puja will be shared post-checkout"),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                      15.hGap,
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
                                    const SizedBox(width: 8),
                                    Text(
                                      "Redeem ${widget.args.getPujariCart.savingsUsingMudras ?? 0} Mudras",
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
                      const SizedBox(
                        height: 16,
                      ),
                      const Padding(
                        padding: EdgeInsets.only(left: 12.0),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Bill Summary',
                            style: TextStyle(
                                fontSize: 21,
                                fontWeight: FontWeight.w700,
                                color: Colors.black,
                                fontFamily: "CabinetGrotesk"),
                          ),
                        ),
                      ),
                      // 12.hGap,

                      // const Padding(
                      //   padding: EdgeInsets.only(left: 12.0),
                      //   child: Align(
                      //     alignment: Alignment.centerLeft,
                      //     child: Text(
                      //       'Bill Summary',
                      //       style: TextStyle(
                      //           fontSize: 18,
                      //           fontWeight: FontWeight.w700,
                      //           color: Colors.black,
                      //           fontFamily: "CabinetGrotesk"),
                      //     ),
                      //   ),
                      // ),
                      const SizedBox(height: 12),

                      Padding(
                        padding: const EdgeInsets.only(right: 12, left: 12),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  "Item Total ",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    fontFamily: "Manrope",
                                    color: Colors.black,
                                  ),
                                ),
                                Text(
                                  ' ₹${widget.args.getPujariCart.price}',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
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

                                Text(
                                  ' ₹${widget.args.getPujariCart.platformFee}',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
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
                            if (isChecked)
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    "Saving using Daiv  Mudras ",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: "Manrope",
                                      color: Colors.black,
                                    ),
                                  ),
                                  Text(
                                    "${widget.args.getPujariCart.savingsUsingMudras}",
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                Text(
                                  '₹${(widget.args.getPujariCart.totalAmount!) - (isChecked ? widget.args.getPujariCart.savingsUsingMudras!.toDouble() : 0)}',
                                  style: const TextStyle(
                                      fontSize: 19,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: "CabinetGrotesk"),
                                )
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
                      //     bool isNegative = itemAmount.contains('-');
                      //     return PujariBillSummaryWidget(
                      //       itemName: items[index]['itemName'] ?? '',
                      //       itemAmount: itemAmount,
                      //       itemAmountColor: isNegative
                      //           ? Colors.green
                      //           : Colors
                      //               .black, // Apply red color for negative amounts
                      //     );
                      //   },
                      // ),
                      125.hGap,
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: BlocBuilder<AddressBloc, AddressState>(
          builder: (context, state) {
            int selectedId = -1;
            if (state is ShippingAddressState) {
              if (state.addresses.addresses.isNotEmpty) {
                selectedId = state.addresses.addresses[0].addressId;
              }
            }
            return Container(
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
                    child: ValueListenableBuilder<bool>(
                        valueListenable: isButtonLoading,
                        builder: (context, loading, _) {
                          return CommonElevatedButton(
                            isDisable: widget.args.isOnline && selectedId == -1,
                            width: MediaQuery.of(context).size.width,
                            isLoading: loading,
                            onPressed: loading
                                ? null
                                : () {
                                    isButtonLoading.value = true;
                                    _bloc.add(BookingPujaEvent(
                                        bookingPuja: BookingPooja(
                                            price: widget.args.getPujariCart
                                                    .totalAmount!
                                                    .toInt() ??
                                                0,
                                            availabilityMode: widget
                                                    .args
                                                    .getPujariCart
                                                    .availabilityMode ??
                                                "",
                                            purohitId: widget.args.getPujariCart
                                                    .purohitId ??
                                                0,
                                            selectedPujaId: widget
                                                    .args
                                                    .getPujariCart
                                                    .selectedPujaId ??
                                                0,
                                            purohitSamagriStatus: widget
                                                    .args
                                                    .getPujariCart
                                                    .samagriStatus ??
                                                "",
                                            bookingAddress: selectedId,
                                            samagriDetails: '',
                                            pujaDescription: '',
                                            specialInstructions: '',
                                            bookingDate:
                                                widget.args.dateTime.toString() ?? "")));
                                  },
                            label: 'Proceed to Checkout',
                          );
                        }),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildAddAddressButton(
      TextStyleThemeExtension style, BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final result = await context.push(Routes.ecommAddressLandingScreen);
        if (result == true) {
          context.read<AddressBloc>().add(GetAllAddress());
        }
      },
      child: Padding(
        padding: EdgeInsets.only(left: 10.w, right: 10.w, bottom: 15.w),
        child: Container(
          height: 60.h,
          decoration: BoxDecoration(
            color: const Color(0xFFFFFFFF),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(2, 2),
              ),
            ],
            borderRadius: BorderRadius.circular(8),
            gradient: const LinearGradient(
              colors: [
                Color(0xffAE6F29),
                Color(0xffF2CF66),
                Color(0xffFFD55D),
                Color(0xffCD9738),
              ],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 0.w),
                  child: SvgPicture.asset(
                    SvgIcons.plus2,
                    height: 13,
                    width: 13,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'Add Address',
                  style: style.bold14,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
