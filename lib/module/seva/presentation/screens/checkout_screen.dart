import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/details_args_screen.dart';
import 'package:daiv/module/seva/data/new_details_screen_args.dart';
import 'package:daiv/module/seva/data/seva_cart.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/module/seva/presentation/screens/seva_explore_landing_screen.dart';
import 'package:daiv/module/seva/presentation/widgets/donation_items_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/new_details_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_cashfree_pg_sdk/api/cferrorresponse/cferrorresponse.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../../common_import.dart';
import '../../../../core/cash_free_pg/cash_free_pg_service.dart';
import '../../../../utils/common_widgets/custom_button.dart';
import '../../../pujari/presentation/widgets/custom_success_dialog_widget.dart';
import '../../data/donationcard_model.dart';
import '../widgets/customdonationcard_widget.dart';
import '../widgets/hundi_widget.dart';
import '../widgets/paymentdetails_widget.dart';
import 'package:flutter_cashfree_pg_sdk/api/cferrorresponse/cferrorresponse.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key, required this.detailScreenArgs});

  final DetailsScreenArgs detailScreenArgs;

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String redeemMudrasSelected = '';
  double totalAmount = 0;
  double shippingCharges = 50;
  double subTotalInclTax = 0.0;
  final _hundiController = TextEditingController();
  late final SevaBloc _sevaBloc;
  bool isCartLoading = true;
  SevaCart? sevaCart;
  bool isChecked = true;
  double totalPrice = 0.0;
  double hundiAmount = 0.0;
  ValueNotifier<bool> buttonLoading = ValueNotifier(false);

  @override
  void initState() {
    super.initState();
    if (widget.detailScreenArgs.itemType == 'Seva') {
      for (var i in widget.detailScreenArgs.sevas) {
        totalAmount += i.price ?? 0;
      }
      totalAmount += (shippingCharges + subTotalInclTax);
    } else if (widget.detailScreenArgs.itemType == 'Donation') {
      totalAmount = widget.detailScreenArgs.totalAmount.toDouble();
    }
    _sevaBloc = SevaBloc(SevaRepositoryImpl())
      ..add(
        GetSevaCart(
            templeId: widget.detailScreenArgs.temple.templeId?.toInt() ?? 0),
      );
  }

  List<Widget> hundiPayDetails = [];

  Widget _buildHundiPay(String amount) {
    final appLocalization = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            appLocalization.hundiPetti,
            style: const TextStyle(
                fontSize: 14.0,
                fontWeight: FontWeight.bold,
                color: Color(0xFF67687C)),
          ),
          Text(
            '₹$amount',
            style: const TextStyle(fontSize: 14.0, color: Color(0xFF67687C)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    return BlocProvider(
      create: (context) => _sevaBloc,
      child: BlocListener<SevaBloc, SevaState>(
        listener: (context, state) {
          print("....statacart........$state");
          if (state is PaymentSessionSeva) {
            buttonLoading.value = false;
            CashFreePaymentService service = CashFreePaymentService();
            service.startPayment(
                orderId: state.data.cashFreeOrderId ?? "",
                sessionId: state.data.paymentSessionId ?? "",
                onSuccess: (String orderId) {
                  buttonLoading.value = false;
                  print("Payment Success for order: $orderId");
                  if (mounted) {
                    CustomSnackBar(
                            message: "Payment Successful", context: context)
                        .showSuccess();
                  }

                  _sevaBloc.add(VerifyPaymentEventSeva(
                      id: state.data.cashFreeOrderId ?? ""));
                },
                onError: (dynamic error, String orderId) {
                  buttonLoading.value = false;
                  if (mounted) {
                    CustomSnackBar(
                            message:
                                "Payment unsuccessful $totalPrice ${state.data.totalAmount}",
                            context: context)
                        .showError();
                  }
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
                          amount: totalAmount.toString(),
                          isSuccess: false,
                        );
                      },
                    ).then((val) {
                      // if (state.data.orderStatus == 'PAID') {
                      context.pop();
                      context.pop();
                      // }
                    });
                  }
                  print(
                      "Payment cancelled - Status: ${error.status}, Message: ${error.message}");
                });
          }
          if (state is PaymentVerificationSevaState) {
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
                }
              });
            }
          }
          if (state is PaymentErrorStateSeva) {}
          if (state is GetSevaCartState) {
            isCartLoading = false;
            sevaCart = state.sevaCart;
            if (sevaCart != null) {
              totalPrice = sevaCart?.totalAmount ?? 0.0;
            }
          }
        },
        child: CustomScaffold(
          backgroundColor: Colors.white,
          appBar: CustomAppBar(title: appLocalization.checkOut),
          body: SafeArea(
            child: SingleChildScrollView(
              child: BlocBuilder<SevaBloc, SevaState>(
                builder: (context, state) {
                  return isCartLoading
                      ? const Center(child: CircularProgressIndicator())
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Text(
                                widget.detailScreenArgs.temple.templeName ?? '',
                                style: style.bold14?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 20,
                                ),
                              ),
                            ),
                            if (sevaCart != null &&
                                sevaCart!.sevaCartItems != null &&
                                sevaCart!.sevaCartItems!.isNotEmpty)
                              ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: sevaCart!.sevaCartItems!.length,
                                itemBuilder: (context, index) {
                                  final item = sevaCart!.sevaCartItems![index];
                                  return CustomSevaWidget(
                                    selectedDate:
                                        widget.detailScreenArgs.selectedDate!,
                                    seva: item,
                                    addresses:
                                        widget.detailScreenArgs.addresses,
                                  );
                                },
                              ),
                            if (sevaCart != null &&
                                sevaCart!.donationCartItems != null &&
                                sevaCart!.donationCartItems!.isNotEmpty)
                              ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: sevaCart!.donationCartItems!.length,
                                itemBuilder: (context, index) {
                                  final item =
                                      sevaCart!.donationCartItems![index];
                                  print(
                                      "........Dontaion........${item.amount}");

                                  return CustomDonationWidget(
                                    selectedDate:
                                        widget.detailScreenArgs.selectedDate!,
                                    seva: item,
                                    addresses:
                                        widget.detailScreenArgs.addresses,
                                  );
                                },
                              ),
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: HundiWidget(
                                amountController: _hundiController,
                                onAddClick: () {
                                  hundiAmount =
                                      double.parse(_hundiController.text);

                                  setState(() {});
                                  // print(_hundiController.text);
                                  // if (_hundiController.text.isNotEmpty &&
                                  //     hundiPayDetails.isEmpty) {
                                  //   setState(() {
                                  //     hundiPayDetails.add(
                                  //       _buildHundiPay(
                                  //         _hundiController.text,
                                  //       ),
                                  //     );
                                  //     totalAmount += double.parse(
                                  //       _hundiController.text.trim(),
                                  //     );
                                  //     _hundiController.text = '';
                                  //   });
                                  // }
                                },
                              ),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12.0),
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
                                            "Redeem ${sevaCart?.coinsRedeemResponse?.redeemableCoins ?? 0} Daiv Mudras",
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
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    appLocalization.paymentDetails,
                                    style: style.bold22?.copyWith(
                                      fontFamily: "CabinetGrotesk",
                                      fontWeight: FontWeight.w700,
                                      color: Colors.black,
                                    ),
                                  ),
                                  16.hGap,
                                  ...hundiPayDetails,
                                  if (sevaCart != null &&
                                      sevaCart!.totalDonationAmount != null &&
                                      sevaCart!.totalDonationAmount != 0.0)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 5),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            appLocalization.donation,
                                            style: style.bold16?.copyWith(
                                              fontFamily: "CabinetGrotesk",
                                              fontWeight: FontWeight.w700,
                                              color: const Color(0xFF67687C),
                                            ),
                                          ),
                                          Text(
                                            '₹${sevaCart!.totalDonationAmount}',
                                            style: style.bold18?.copyWith(
                                              fontFamily: "CabinetGrotesk",
                                              fontWeight: FontWeight.w700,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  if (sevaCart != null &&
                                      sevaCart!.totalSevaAmount != null &&
                                      sevaCart!.totalSevaAmount != 0.0)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 5),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            appLocalization.seva,
                                            style: style.bold16?.copyWith(
                                              fontFamily: "CabinetGrotesk",
                                              fontWeight: FontWeight.w700,
                                              color: const Color(0xFF67687C),
                                            ),
                                          ),
                                          Text(
                                            '₹${sevaCart!.totalSevaAmount}',
                                            style: style.bold18?.copyWith(
                                              fontFamily: "CabinetGrotesk",
                                              fontWeight: FontWeight.w700,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  if (hundiAmount != 0.0)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 5),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            appLocalization.hundi,
                                            style: style.bold16?.copyWith(
                                              fontFamily: "CabinetGrotesk",
                                              fontWeight: FontWeight.w700,
                                              color: const Color(0xFF67687C),
                                            ),
                                          ),
                                          Text(
                                            '₹${_hundiController.text}',
                                            style: style.bold18?.copyWith(
                                              fontFamily: "CabinetGrotesk",
                                              fontWeight: FontWeight.w700,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  Padding(
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 5),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Tax',
                                          style: style.bold16?.copyWith(
                                            fontFamily: "CabinetGrotesk",
                                            fontWeight: FontWeight.w700,
                                            color: const Color(0xFF67687C),
                                          ),
                                        ),
                                        Text(
                                          '₹$subTotalInclTax',
                                          style: style.bold16?.copyWith(
                                            fontFamily: "CabinetGrotesk",
                                            fontWeight: FontWeight.w700,
                                            color: const Color(0xFF67687C),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 5),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          appLocalization.totalAmount,
                                          style: style.bold18?.copyWith(
                                            fontFamily: "CabinetGrotesk",
                                            fontWeight: FontWeight.w700,
                                            color: Colors.black,
                                          ),
                                        ),
                                        Text(
                                          '₹${(isChecked ? totalPrice - (sevaCart?.coinsRedeemResponse?.redeemableCoins ?? 0) + (hundiAmount ?? 0) : totalPrice + (hundiAmount ?? 0)).toStringAsFixed(2)}',
                                          style: style.bold18?.copyWith(
                                            fontFamily: "CabinetGrotesk",
                                            fontWeight: FontWeight.w700,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            20.hGap,
                          ],
                        );
                },
              ),
            ),
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.all(8.0),
            child: ValueListenableBuilder<bool>(
                valueListenable: buttonLoading,
                builder: (context, loading, _) {
                  return CommonElevatedButton(
                    label: AppLocalizations.of(context)!.proceed,
                    isDisable: buttonLoading.value,
                    bgColor: null,
                    onPressed: () {
                      buttonLoading.value = true;
                      _sevaBloc.add(InitiatePaymentSeva(
                          id: sevaCart?.cartId ?? 0,
                          mudraUsed: isChecked,
                          hundiAmount: _hundiController.text.isNotEmpty
                              ? int.parse(_hundiController.text)
                              : 0));
                    },
                  );
                }),
          ),
        ),
      ),
    );
  }
}

class CheckoutScreenArgs {
  final DetailsScreenArgs newDetailsScreenArgs;
  final List<CheckOutAddressModel> addresses;
  final String address;
  final String number;

  CheckoutScreenArgs({
    required this.newDetailsScreenArgs,
    required this.addresses,
    required this.address,
    required this.number,
  });
}
