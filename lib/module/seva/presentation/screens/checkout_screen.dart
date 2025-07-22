import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/details_args_screen.dart';
import 'package:daiv/module/seva/data/new_details_screen_args.dart';
import 'package:daiv/module/seva/data/seva_cart.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/module/seva/presentation/screens/single_explore_temple_screen.dart';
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
import 'package:flutter_svg/svg.dart';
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
  const CheckoutScreen({super.key, required this.detailScreenArgs});

  final DetailsScreenArgs detailScreenArgs;

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String redeemMudrasSelected = '';
  double totalAmount = 0;
  double shippingCharges = 50;
  double subTotalInclTax = 100;
  final _hundiController = TextEditingController();
  late final SevaBloc _sevaBloc;
  bool isCartLoading = true;
  SevaCart? sevaCart;
  bool isChecked = true;
  double totalPrice = 0.0;
  double hundiAmount = 0.0;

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
        GetSevaCart(),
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
          print("..state......$state");
          if (state is GetSevaCartState) {
            isCartLoading = false;
            sevaCart = state.sevaCart;
            if (sevaCart != null) {
              totalPrice = sevaCart?.totalAmount ?? 0.0;
            }

            print("....sevaCard......${state.sevaCart.cartId}");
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
                      ? Center(child: const CircularProgressIndicator())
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

                                  setState(() {

                                  });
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
                                          'Tax (5%)',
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
                                          '₹${totalAmount}',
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
                          ],
                        );
                },
              ),
            ),
          ),
          bottomNavigationBar: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Divider(
              //   color: Theme.of(context).disabledColor,
              // ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        Text(
                          '₹${widget.detailScreenArgs.totalAmount}',
                          style: style.bold16?.copyWith(
                            fontFamily: "CabinetGrotesk",
                            fontWeight: FontWeight.w700,
                            fontSize: 18,
                          ),
                        ),
                        const Text(
                          '3 Item',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                    CustomSvgIcons(
                        icon: SvgIcons.dropdowncollapse,
                        width: 9.w,
                        height: 16.h,
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            builder: (BuildContext sheetContext) {
                              return Container(
                                height:
                                    MediaQuery.of(context).size.height * 0.65,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(24.0),
                                  child: Column(
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          TextWidget(
                                            textContent: appLocalization.review,
                                            tStyle: style.bold16!.copyWith(
                                              color: Colors.black,
                                            ),
                                          ),
                                          CustomSvgIcons(
                                            onTap: () {
                                              Navigator.of(sheetContext).pop();
                                            },
                                            icon: SvgIcons.closeIcon,
                                          ),
                                        ],
                                      ),
                                      20.hGap,
                                      Expanded(
                                        child: ListView.builder(
                                          itemCount: AllData.sevas.length,
                                          itemBuilder: (context, index) {
                                            final seva = AllData.sevas[index];
                                            return DonationItemCard(
                                              title: appLocalization.seva,
                                              itemName: seva.itemName ?? 'Seva',
                                              amount:
                                                  '₹ ${seva.price?.toString() ?? '0'}',
                                              onAddMorePressed: () {
                                                Navigator.of(context).pop();
                                                // _tabController.animateTo(0); // Seva tab
                                              },
                                            );
                                          },
                                        ),
                                      ),
                                      10.hGap,
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Column(
                                              children: [
                                                Text(
                                                  '₹${widget.detailScreenArgs.totalAmount}',
                                                  style: style.bold16?.copyWith(
                                                    fontFamily:
                                                        "CabinetGrotesk",
                                                    fontWeight: FontWeight.w700,
                                                    fontSize: 18,
                                                  ),
                                                ),
                                                Text(
                                                  '${AllData.sevas.length} Item',
                                                  style: const TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            CustomSvgIcons(
                                              icon: SvgIcons.dropdowncollapse,
                                              width: 9.w,
                                              height: 16.h,
                                              onTap: () {},
                                            ),
                                            Container(
                                              width: 224.w,
                                              height: 70.h,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 10,
                                                      horizontal: 5),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                              child: CommonElevatedButton(
                                                label: AppLocalizations.of(
                                                        context)!
                                                    .proceed,
                                                isDisable: false,
                                                bgColor: null,
                                                onPressed: () {},
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        }),
                    // CustomSvgIcons(
                    //   icon: SvgIcons.dropdowncollapse,
                    //   width: 9.w,
                    //   height: 16.h,
                    //   onTap: () {
                    //     showModalBottomSheet(
                    //       context: context,
                    //       isScrollControlled: true,
                    //       shape: const RoundedRectangleBorder(
                    //         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                    //       ),
                    //       builder: (BuildContext sheetContext) {
                    //         return Container(
                    //           height: MediaQuery.of(sheetContext).size.height * 0.6,
                    //           decoration: BoxDecoration(
                    //             color: Colors.white,
                    //             borderRadius: BorderRadius.circular(20),
                    //           ),
                    //           child: Padding(
                    //             padding: const EdgeInsets.all(24.0),
                    //             child: ListView(
                    //               children: [
                    //                 Row(
                    //                   crossAxisAlignment: CrossAxisAlignment.center,
                    //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //                   children: [
                    //                     TextWidget(
                    //                       textContent: appLocalizations.review,
                    //                       tStyle: style.bold16!.copyWith(color: Colors.black),
                    //                     ),
                    //                     CustomSvgIcons(
                    //                       onTap: () {
                    //                         Navigator.of(sheetContext).pop(); // ✅ Correct context
                    //                       },
                    //                       icon: SvgIcons.closeIcon,
                    //                     ),
                    //                   ],
                    //                 ),
                    //                 20.hGap,
                    //                 DonationItemCard(
                    //                   title: appLocalizations.donation,
                    //                   itemName: 'Anna Danam',
                    //                   amount: '₹ 2000',
                    //                   onAddMorePressed: () {},
                    //                 ),
                    //                 DonationItemCard(
                    //                   title: appLocalizations.seva,
                    //                   itemName: 'Archana Seva',
                    //                   amount: '₹ 800',
                    //                   onAddMorePressed: () {},
                    //                 ),
                    //                 10.hGap,
                    //                 Row(
                    //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //                   children: [
                    //                     Column(
                    //                       children: [
                    //                         Text(
                    //                           '₹$allTotalAmount',
                    //                           style: style.bold16?.copyWith(
                    //                             fontFamily: "CabinetGrotesk",
                    //                             fontWeight: FontWeight.w700,
                    //                             fontSize: 18,
                    //                           ),
                    //                         ),
                    //                         const Text(
                    //                           '3 Item',
                    //                           style: TextStyle(
                    //                             fontSize: 16,
                    //                             fontWeight: FontWeight.w400,
                    //                           ),
                    //                         ),
                    //                       ],
                    //                     ),
                    //                     CustomSvgIcons(
                    //                       icon: SvgIcons.dropdowncollapse,
                    //                       width: 9.w,
                    //                       height: 16.h,
                    //                       onTap: () {},
                    //                     ),
                    //                     Container(
                    //                       width: 224.w,
                    //                       height: 70.h,
                    //                       padding: const EdgeInsets.symmetric(
                    //                           vertical: 10, horizontal: 5),
                    //                       decoration: BoxDecoration(
                    //                         borderRadius: BorderRadius.circular(12),
                    //                       ),
                    //                       child: CommonElevatedButton(
                    //                         label: AppLocalizations.of(context)!.proceed,
                    //                         isDisable: false,
                    //                         bgColor: null,
                    //                         onPressed: () {
                    //
                    //                         },
                    //                       ),
                    //                     ),
                    //                   ],
                    //                 ),
                    //               ],
                    //             ),
                    //           ),
                    //         );
                    //       },
                    //     );
                    //   },
                    // ),
                    Container(
                      width: 190.w,
                      height: 65.h,
                      padding: const EdgeInsets.symmetric(
                          vertical: 10, horizontal: 5),
                      decoration: BoxDecoration(
                        // color: Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: CommonElevatedButton(
                        label: AppLocalizations.of(context)!.proceed,
                        isDisable: false,
                        bgColor: null,
                        onPressed: () {},
                      ),
                    ),
                  ],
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
