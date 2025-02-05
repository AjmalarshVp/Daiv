import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/new_details_screen_args.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/module/seva/presentation/widgets/new_details_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../common_import.dart';
import '../../../../utils/common_widgets/custom_button.dart';
import '../../data/donationcard_model.dart';
import '../widgets/customdonationcard_widget.dart';
import '../widgets/hundi_widget.dart';
import '../widgets/paymentdetails_widget.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key, required this.checkoutScreenArgs});

  final CheckoutScreenArgs checkoutScreenArgs;

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String redeemMudrasSelected = '';
  double totalAmount = 0;
  double shippingCharges = 50;
  double subTotalInclTax = 100;
  final _hundiController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.checkoutScreenArgs.newDetailsScreenArgs.orderType ==
        OrderType.seva) {
      for (var i
          in widget.checkoutScreenArgs.newDetailsScreenArgs.selectedSevas!) {
        totalAmount += i.price ?? 0;
      }
      totalAmount += (shippingCharges + subTotalInclTax);
    } else if (widget.checkoutScreenArgs.newDetailsScreenArgs.orderType ==
        OrderType.prasadham) {
      totalAmount = widget.checkoutScreenArgs.newDetailsScreenArgs.totalAmount;
    } else if (widget.checkoutScreenArgs.newDetailsScreenArgs.orderType ==
        OrderType.donation) {
      totalAmount = widget.checkoutScreenArgs.newDetailsScreenArgs.totalAmount;
    }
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
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: appLocalization.checkOut),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  widget.checkoutScreenArgs.newDetailsScreenArgs.temple
                          .templeName ??
                      '',
                  style: style.bold14?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
              if (widget.checkoutScreenArgs.newDetailsScreenArgs.orderType ==
                  OrderType.seva)
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: widget.checkoutScreenArgs.newDetailsScreenArgs
                      .selectedSevas?.length,
                  itemBuilder: (context, index) {
                    final item = widget.checkoutScreenArgs.newDetailsScreenArgs
                        .selectedSevas?[index];
                    return CustomDonationWidget(
                      selectedDate: widget.checkoutScreenArgs
                          .newDetailsScreenArgs.selectedDate!,
                      seva: item!,
                    );
                  },
                ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                       appLocalization.paymentDetails,
                      style: const TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (widget.checkoutScreenArgs.newDetailsScreenArgs
                            .selectedSevas !=
                        null)
                      for (var i in widget.checkoutScreenArgs
                          .newDetailsScreenArgs.selectedSevas!)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                i.itemName ?? '',
                                style: const TextStyle(
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF67687C)),
                              ),
                              Text(
                                '₹${i.price}',
                                style: const TextStyle(
                                    fontSize: 14.0, color: Color(0xFF67687C)),
                              ),
                            ],
                          ),
                        ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                           Text(
                            appLocalization.subtotalInclusiveTax,
                            style: TextStyle(
                                fontSize: 14.0,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF67687C)),
                          ),
                          Text(
                            '₹$subTotalInclTax',
                            style: const TextStyle(
                                fontSize: 14.0, color: Color(0xFF67687C)),
                          ),
                        ],
                      ),
                    ),
                    ...hundiPayDetails,
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                           Text(
                            // 'Shipping Charges',
                             appLocalization.shippingCharges,
                            style: TextStyle(
                                fontSize: 14.0,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF67687C)),
                          ),
                          Text(
                            '₹$shippingCharges',
                            style: const TextStyle(
                                fontSize: 14.0, color: Color(0xFF67687C)),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                           Text(
                            appLocalization.totalAmount,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '₹$totalAmount',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: HundiWidget(
                  amountController: _hundiController,
                  onAddClick: () {
                    print(_hundiController.text);
                    if (_hundiController.text.isNotEmpty &&
                        hundiPayDetails.isEmpty) {
                      setState(() {
                        hundiPayDetails.add(
                          _buildHundiPay(
                            _hundiController.text,
                          ),
                        );
                        totalAmount += double.parse(
                          _hundiController.text.trim(),
                        );
                      });
                    }
                  },
                ),
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 70,
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(
              color: Color(0xFFDFE2E8),
              width: 1.0,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 6.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(
                        '₹$totalAmount',
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
              BlocProvider(
                create: (context) => SevaBloc(SevaRepositoryImpl()),
                child: BlocConsumer<SevaBloc, SevaState>(
                  listener: (context, state) {
                    if (state is SevaOrderErrorState) {
                      CustomSnackBar(context: context, message: state.error)
                          .showError();
                    }
                    if (state is PrasadhamOrderErrorState) {
                      CustomSnackBar(context: context, message: state.error)
                          .showError();
                    }
                    if (state is DonationOrderErrorState) {
                      CustomSnackBar(context: context, message: state.error)
                          .showError();
                    }
                    if (state is SevaOrderSuccessState ||
                        state is PrasadhamOrderSuccessState ||
                        state is DonationOrderSuccessState) {
                      CustomSnackBar(
                              context: context, message:
                      appLocalization.sevaOrderSuccess
                      )
                          .showSuccess();
                    }
                  },
                  builder: (context, state) {
                    if (state is SevaLoadingState) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (state is SevaOrderSuccessState ||
                        state is PrasadhamOrderSuccessState ||
                        state is DonationOrderSuccessState) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CommonElevatedButton(
                          label: appLocalization.goToHome,
                          color: Colors.white,
                          width: 200,
                          height: 55,
                          onPressed: () {
                            while (context.canPop()) {
                              context.pop();
                            }
                            context.push(Routes.mainTab);
                          },
                        ),
                      );
                    }
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CommonElevatedButton(
                        label: appLocalization.checkOut,
                        color: Colors.white,
                        width: 200,
                        height: 55,
                        onPressed: () {
                          if (widget.checkoutScreenArgs.newDetailsScreenArgs
                                  .orderType ==
                              OrderType.seva) {
                            context.read<SevaBloc>().add(
                                  OrderSevaEvent(
                                    sevaId: widget.checkoutScreenArgs
                                        .newDetailsScreenArgs.itemId,
                                    participants:
                                        widget.checkoutScreenArgs.addresses,
                                    name: widget.checkoutScreenArgs.addresses
                                        .first.name,
                                    addressLine1:
                                        widget.checkoutScreenArgs.address,
                                    country: 'IN',
                                    sevaDate: DateFormat('yyyy-MM-dd').format(
                                        widget
                                            .checkoutScreenArgs
                                            .newDetailsScreenArgs
                                            .selectedDate!),
                                    countryCode: '+91',
                                    phoneNumber:
                                        widget.checkoutScreenArgs.number,
                                  ),
                                );
                          } else if (widget.checkoutScreenArgs
                                  .newDetailsScreenArgs.orderType ==
                              OrderType.prasadham) {
                            context.read<SevaBloc>().add(
                                  OrderPrasadhamEvent(
                                    templeId: widget.checkoutScreenArgs
                                        .newDetailsScreenArgs.temple.templeId
                                        .toString(),
                                    itemName: widget
                                            .checkoutScreenArgs
                                            .newDetailsScreenArgs
                                            .prasadhamName ??
                                        '',
                                    quantity: widget.checkoutScreenArgs
                                        .newDetailsScreenArgs.quantity
                                        .toString(),
                                    price: widget.checkoutScreenArgs
                                        .newDetailsScreenArgs.totalAmount
                                        .toString(),
                                    name: widget.checkoutScreenArgs.addresses
                                        .first.name,
                                    phoneNumber:
                                        widget.checkoutScreenArgs.number,
                                    addressLine1:
                                        widget.checkoutScreenArgs.address,
                                  ),
                                );
                          } else if (widget.checkoutScreenArgs
                                  .newDetailsScreenArgs.orderType ==
                              OrderType.donation) {
                            context.read<SevaBloc>().add(
                                  OrderDonationEvent(
                                    fullName: widget.checkoutScreenArgs
                                        .addresses.first.name,
                                    phoneNumber:
                                        widget.checkoutScreenArgs.number,
                                    email: '',
                                    amount: widget.checkoutScreenArgs
                                        .newDetailsScreenArgs.totalAmount,
                                    campaignId: widget.checkoutScreenArgs
                                        .newDetailsScreenArgs.itemId,
                                  ),
                                );
                          }
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CheckoutScreenArgs {
  final NewDetailsScreenArgs newDetailsScreenArgs;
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
