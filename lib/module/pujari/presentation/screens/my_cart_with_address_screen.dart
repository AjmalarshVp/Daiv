import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/pujari/data/model/booking_pooja.dart'
    show BookingPooja;
import 'package:daiv/module/pujari/presentation/arguments/my_cart_pujari_args.dart';
import 'package:daiv/module/pujari/presentation/bloc/pujari_bloc.dart';
import 'package:daiv/module/pujari/presentation/widgets/my_cart_widget.dart';
import 'package:daiv/module/pujari/presentation/widgets/pujari_bill_summary_widget.dart';
import 'package:daiv/module/pujari/presentation/widgets/pujari_shipping_address_widget.dart';
import 'package:daiv/module/store/cart/presentation/bloc/price_update/priceupdate_bloc.dart'
    show PriceupdateBloc, PriceupdateState, UpdateProductPriceState;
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
import '../../../../utils/constants/routes_name.dart';
import '../../domain/pujari_repo_impl.dart';
import '../widgets/custom_success_dialog_widget.dart';
import 'cart_without_address_screen.dart';
import 'package:daiv/module/store/cart/presentation/widgets/shipping_address_widget.dart';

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

  late PujariBloc _bloc;

  @override
  void initState() {
    _bloc = PujariBloc(PujariRepoImpl());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    return CustomScaffold(
      backgroundColor: Colors.transparent,
      appBar: CustomAppBar(
        title: 'My Cart',
        backGroundColor: Colors.transparent,
      ),
      body: BlocProvider(
        create: (context) => _bloc,
        child: SingleChildScrollView(
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.only(right: 6.w, left: 6.w),
              child: BlocListener<PujariBloc, PujariState>(
  listener: (context, state) {
    if(state is PaymentVerificationPujaState){
print('---------------------------------PO');
if(mounted) {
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
                        }
                      });
                    }
                  }
   if( state is BookingPujaSuccessState){
     CashFreePaymentService service = CashFreePaymentService();
     service.startPayment(
         orderId: state.data.orderId??'',
         sessionId: state.data.sessionId??'',
         onSuccess: (String text) {
           print('object------------------------------------------------------02');

           _bloc.add(VerifyPaymentEventPuja(id: state.data.orderId??''));

         },
         onError: (_, text) {
print('object------------------------------------------------------09');
           CustomSnackBar(
               message: "Payment Cancelled", context: context)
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
                              selectedPrize:
                                  widget.args.getPujariCart.price.toString(),
                              selectedPreference:
                                  widget.args.selectedPreference,
                              mode:
                                  widget.args.getPujariCart.availabilityMode ??
                                      "",
                              timeslot: widget.args.getPujariCart.time ?? "",
                              scheduleDate:
                                  widget.args.getPujariCart.date.toString() ??
                                      "",
                            ),
                            const SizedBox(height: 12),
                          ],
                        ),
                      );
                    },
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 1.w),
                    child: ShippingAddressScreen(
                      redeemText:
                          "Redeem ${widget.args.getPujariCart.savingsUsingMudras ?? 0} Mudras",
                    ),
                  ),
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
                                color: isChecked ? Colors.green : Colors.black,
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
                  12.hGap,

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
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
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
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                              '₹${(widget.args.getPujariCart.totalAmount! + 50) - (isChecked ? widget.args.getPujariCart.savingsUsingMudras!.toDouble() : 0)}',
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
                  _bloc.add(BookingPujaEvent(
                      bookingPuja: BookingPooja(
                          price:
                              widget.args.getPujariCart.totalAmount!.toInt() ??
                                  0,
                          availabilityMode:
                              widget.args.getPujariCart.availabilityMode ?? "",
                          purohitId: widget.args.getPujariCart.purohitId ?? 0,
                          selectedPujaId:
                              widget.args.getPujariCart.selectedPujaId ?? 0,
                          purohitSamagriStatus:
                              widget.args.getPujariCart.samagriStatus ?? "",
                          bookingAddress: '',
                          samagriDetails: '',
                          pujaDescription: '',
                          specialInstructions: '',
                          bookingDate: widget.args.dateTime.toString() ?? "")));
                },
                label: 'Proceed to Checkout',
              ),
            ),
          ),
        ),
      ),
    );
  }
}
