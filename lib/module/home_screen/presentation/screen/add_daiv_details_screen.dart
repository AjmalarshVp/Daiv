import 'package:country_code_picker/country_code_picker.dart';
import 'package:daiv/module/home_screen/presentation/args/daiv_bharathi_pooja_args.dart';
import 'package:daiv/module/home_screen/presentation/bloc/home_bloc.dart';
import 'package:daiv/module/store/address/data/model/address_model.dart';
import 'package:daiv/module/store/address/domain/address_repo_impl.dart';
import 'package:daiv/module/store/address/presentation/bloc/address_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:flutter/services.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:daiv/module/seva/presentation/widgets/custom_dropdown_field.dart';
import 'package:daiv/module/seva/presentation/widgets/custom_text_field.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/cash_free_pg/cash_free_pg_service.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/constants/routes_name.dart';
import '../../../pujari/presentation/widgets/custom_success_dialog_widget.dart';
import '../../domain/home_repository.dart';

class DaivBharathiDetailsWidget extends StatefulWidget {
  const DaivBharathiDetailsWidget({super.key, required this.args});

  final DaivBharathiPoojaArgs args;

  @override
  _DaivBharathiDetailsWidgetState createState() =>
      _DaivBharathiDetailsWidgetState();
}

class _DaivBharathiDetailsWidgetState extends State<DaivBharathiDetailsWidget> {
  List<DaivCheckoutModel> addresses = [];
  List<Widget> detailsContainers = [];
  int maxContainers = 1;
  int currAddressIdx = 0;
  final _numberController = TextEditingController();
  final _addressController = TextEditingController();
  List<TextEditingController> nameControllers = [TextEditingController()];
  List<TextEditingController> gotraControllers = [TextEditingController()];
  List<TextEditingController> rashiControllers = [TextEditingController()];
  List<TextEditingController> nakshathraControllers = [TextEditingController()];
  int count = 1;
  late AddressBloc _addressBloc;
  late HomeBloc _homeBloc;
  Address? defaultAddress;
  bool isButtonLoading = false;

  @override
  void initState() {
    super.initState();
    maxContainers = widget.args.count;
    _homeBloc = HomeBloc(HomeRepository());
    _addressBloc = AddressBloc(addressRepo: AddressRepoImpl())
      ..add(GetAllAddress());
    detailsContainers.add(buildDetailsContainer(0));
  }

  @override
  void dispose() {
    super.dispose();
  }

  void addNewContainer() {
    final appLocalization = AppLocalizations.of(context)!;
    final lastIndex = nameControllers.length - 1;

    // Validate last container before adding new
    final name = nameControllers[lastIndex].text.trim();

    if (name.isEmpty) {
      CustomSnackBar(
        context: context,
        message:
            "Please enter name for person ${lastIndex + 1} before adding another.",
      ).showError();
      return;
    }

    if (detailsContainers.length < maxContainers) {
      setState(() {
        nameControllers.add(TextEditingController());
        gotraControllers.add(TextEditingController());
        rashiControllers.add(TextEditingController());
        nakshathraControllers.add(TextEditingController());

        detailsContainers
            .add(buildDetailsContainer(nameControllers.length - 1));
        count = detailsContainers.length;
      });
    } else {
      CustomSnackBar(
        context: context,
        message: "You can only add up to $maxContainers people",
      ).showError();
    }
  }

  void removeContainer(int index) {
    if (detailsContainers.length > 1) {
      setState(() {
        nameControllers.removeAt(index);
        gotraControllers.removeAt(index);
        rashiControllers.removeAt(index);
        nakshathraControllers.removeAt(index);

        detailsContainers.removeAt(index);

        // rebuild list so indexes stay consistent
        detailsContainers = List.generate(
          nameControllers.length,
          (i) => buildDetailsContainer(i),
        );

        count = detailsContainers.length;
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('At least one person is required')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    final appLocalization = AppLocalizations.of(context)!;

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => _homeBloc,
        ),
        BlocProvider(
          create: (context) => _addressBloc,
        ),
      ],
      child: BlocListener<HomeBloc, HomeState>(
        listener: (context, state) {
          if (state is PaymentVerificationHomePujaState) {
            if (state.data.orderStatus == 'PAID') {
              bookPujaPaymentSucess(context, state.data.orderAmount ?? "");
            } else {
              if (mounted) {
                showDialog(
                  context: context,
                  builder: (context) {
                    Future.delayed(const Duration(seconds: 3), () {
                      if (context.canPop()) context.pop();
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
          }
          if (state is HomeBookingPujaSuccessState) {
            isButtonLoading = true;
            CashFreePaymentService service = CashFreePaymentService();
            service.startPayment(
              orderId: state.data.orderId ?? '',
              sessionId: state.data.sessionId ?? '',
              onSuccess: (String text) {
                _homeBloc.add(
                    VerifyPaymentHomePujaEvent(id: state.data.orderId ?? ''));
              },
              onError: (_, text) {
                CustomSnackBar(
                  message: "Payment Cancelled",
                  context: context,
                ).showError();
              },
            );
          }
        },
        child: CustomScaffold(
          appBar: CustomAppBar(title: "Enter Family Details"),
          body: Stack(children: [
            SingleChildScrollView(
              padding:
                  EdgeInsets.only(bottom: 0, top: 120.h, right: 10, left: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  24.hGap,
                  ...detailsContainers,
                  10.hGap,
                  Text(
                    "Maximum $maxContainers people can be added.",
                    style: style.bold16?.copyWith(
                      fontFamily: "CabinetGrotesk",
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF67687C),
                    ),
                  ),
                  10.hGap,
                  const Text(
                    "Shipping Address*",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  10.hGap,
                  BlocBuilder<AddressBloc, AddressState>(
                    builder: (context, state) {
                      if (state is ShippingAddressState) {
                        if (state.addresses?.addresses?.isNotEmpty ?? false) {
                          defaultAddress =
                              state.addresses!.addresses!.firstWhere(
                            (e) => e.isDefault,
                            orElse: () => state.addresses!.addresses!
                                .first, // always returns Address
                          );
                        } else {
                          defaultAddress = null; // no addresses
                        }

                        if (defaultAddress == null) {
                          return GestureDetector(
                            onTap: () {
                              context
                                  .push(
                                    Routes.addAddressScreen,
                                  )
                                  .then(
                                      (v) => _addressBloc.add(GetAllAddress()));
                            },
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12.w),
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
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 14),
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
                        final data = defaultAddress;

                        return Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              // width: MediaQuery.of(context).size.width - 40,
                              padding: const EdgeInsets.all(10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      TextWidget(
                                        textContent: data?.name ?? "",
                                        tStyle: style.bold14!,
                                      ),
                                      7.wGap,
                                    ],
                                  ),
                                  5.hGap,
                                  TextWidget(
                                    textContent:
                                        '${data?.addressLine1 ?? ""}, ${data?.addressLine2} ${data?.pinCode}',
                                    tStyle: style.medium14Black!
                                        .copyWith(color: Colors.black),
                                    tAlign: TextAlign.left,
                                    overFlow: TextOverflow.ellipsis,
                                  ),
                                  5.hGap,
                                  TextWidget(
                                    textContent: data?.addressLine2 ?? "",
                                    tStyle: style.medium14!,
                                  ),
                                ],
                              ),
                            ),
                            10.hGap,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                GestureDetector(
                                  onTap: () => context
                                      .push(
                                        Routes.ecommAddressLandingScreen,
                                        extra: data,
                                      )
                                      .then((val) =>
                                          _addressBloc.add(GetAllAddress())),

                                  // context
                                  //     .push(
                                  //       Routes.addAddressScreen,
                                  //       extra: data,
                                  //     )
                                  //     .then((val) => _addressBloc
                                  //         .add(GetAllAddress())),
                                  child: const Text(
                                    "Change Address",
                                    style: TextStyle(
                                        color: Color(0xffA06329),
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        decoration: TextDecoration.underline,
                                        decorationColor: Color(0xffA06329),
                                        decorationThickness: 2),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                      } else {
                        return Center(child: const CircularProgressIndicator());
                      }
                    },
                  ),
                ],
              ),
            ),
            24.hGap,
          ]),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.all(20.0),
            child: CommonElevatedButton(
                label: appLocalization.proceedToPayment,
                color: Colors.white,
                width: MediaQuery.of(context).size.width,
                isLoading: isButtonLoading,
                height: 60,
                onPressed: () {
                  final appLocalization = AppLocalizations.of(context)!;
                  bool isValid = true;

                  addresses.clear(); // clear previous values

                  for (int i = 0; i < nameControllers.length; i++) {
                    if (nameControllers[i].text.isEmpty) {
                      isValid = false;
                      CustomSnackBar(
                        context: context,
                        message: "Please enter name for person ${i + 1}",
                      ).showError();
                      break;
                    }

                    addresses.add(
                      DaivCheckoutModel(
                        name: nameControllers[i].text,
                        gotra: gotraControllers[i].text,
                        rashi: rashiControllers[i].text,
                        nakshatra: nakshathraControllers[i].text,
                        phoneNumber: _numberController.text.trim(),
                      ),
                    );
                  }

                  if (defaultAddress == null) {
                    isValid = false;
                    CustomSnackBar(
                      context: context,
                      message: "Please Enter Your Address",
                    ).showError();
                  }
                  if (isValid) {
                    _homeBloc.add(BookPoojaEvent(
                      pujaType:
                          widget.args.isFamilyPooja ? "FAMILY" : "INDIVIDUAL",
                      pujaId: widget.args.id,
                      addresses: addresses,
                      addressId: defaultAddress?.addressId ?? 0,
                    ));
                  }
                }),
          ),
        ),
      ),
    );
  }

  Widget buildDetailsContainer(int index) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0, right: 8.0),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16.0),
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  spreadRadius: 2,
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (index > 0)
                      GestureDetector(
                        onTap: () => removeContainer(index),
                        child: const Text(
                          "Remove",
                          style: TextStyle(
                              color: Color(0xffA06329),
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              decoration: TextDecoration.underline,
                              decorationColor: Color(0xffA06329),
                              decorationThickness: 2),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                CustomTextField(
                  label: 'Name',
                  isRequired: true,
                  controller: nameControllers[index],
                ),
                CustomTextField(
                  label: 'Gotra',
                  controller: gotraControllers[index],
                ),
                CustomDropdownField(
                  label: 'Rashi',
                  items: const [
                    'MESHA',
                    'VRISHABHA',
                    'MITHUNA',
                    'SIMHA',
                    'KANYA',
                    'TULA',
                    'VRISCHIKA',
                    'DHANUS',
                    'MAKARA',
                    'KUMBHA',
                    'MEENA',
                  ],
                  onChanged: (value) {
                    rashiControllers[index].text = value ?? '';
                  },
                ),
                CustomDropdownField(
                  label: 'Nakshatra',
                  items: const [
                    'ASHWINI',
                    'BHARANI',
                    'KRITTIKA',
                    'ROHINI',
                    'MRIGASHIRA',
                    'ARDRA',
                    'PUNARVASU',
                    'PUSHYA',
                    'ASHLESHA',
                    'MAGHA',
                    'PURVA PHALGUNI',
                    'UTTARA PHALGUNI',
                    'HASTA',
                    'CHITRA',
                    'SVATI',
                    'VISHAKHA',
                    'ANURADHA',
                    'JYESHTHA',
                    'MULA',
                    'PURVA ASHADHA',
                    'UTTARA ASHADHA',
                    'SHARAVANA',
                    'DHANISHTA',
                    'SHATHABHISHA',
                    'PURVA BHADRAPADA',
                    'UTTARA BHADRAPADA',
                    'REVATI',
                  ],
                  onChanged: (value) {
                    nakshathraControllers[index].text = value ?? '';
                  },
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              10.wGap,
              maxContainers > index + 1
                  ? GestureDetector(
                      onTap: addNewContainer,
                      child: const Text(
                        "Add More",
                        style: TextStyle(
                            color: Color(0xffA06329),
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.underline,
                            decorationColor: Color(0xffA06329),
                            decorationThickness: 2),
                      ),
                    )
                  : const SizedBox(),
            ],
          ),
          10.hGap,
        ],
      ),
    );
  }
}

class DaivCheckoutModel {
  final String name;
  final String gotra;
  final String rashi;
  final String nakshatra;
  final String phoneNumber;

  DaivCheckoutModel({
    required this.name,
    required this.gotra,
    required this.rashi,
    required this.nakshatra,
    required this.phoneNumber,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'gotra': gotra,
      'rashi': rashi,
      'nakshatra': nakshatra,
    };
  }
}
