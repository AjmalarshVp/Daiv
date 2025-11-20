import 'package:country_code_picker/country_code_picker.dart';
import 'package:daiv/module/favourites/presentation/widgets/productitem_widget.dart';
import 'package:daiv/module/home_screen/presentation/widgets/create_temple.dart';
import 'package:daiv/module/seva/data/args/details_args_screen.dart';
import 'package:daiv/module/seva/data/args/new_details_screen_args.dart';
import 'package:daiv/module/seva/presentation/args/add_seva_details_args.dart';
import 'package:daiv/module/seva/presentation/screens/checkout_screen.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'custom_text_field.dart';
import 'custom_dropdown_field.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class NewDetailsWidget extends StatefulWidget {
  const NewDetailsWidget({super.key, required this.args});

  final SevaAddDetailsArgs args;

  @override
  _NewDetailsWidgetState createState() => _NewDetailsWidgetState();
}

class _NewDetailsWidgetState extends State<NewDetailsWidget> {
  List<CheckOutAddressModel> addresses = [];
  List<Widget> detailsContainers = [];
  final int maxContainers = 5;
  int currAddressIdx = 0;
  final _numberController = TextEditingController();
  final _addressController = TextEditingController();
  List<TextEditingController> nameControllers = [TextEditingController()];
  List<TextEditingController> gotraControllers = [TextEditingController()];
  List<TextEditingController> rashiControllers = [TextEditingController()];
  List<TextEditingController> nakshathraControllers = [TextEditingController()];
  int count = 1;

  @override
  void initState() {
    super.initState();
    detailsContainers.add(buildDetailsContainer(0));
  }

  @override
  void dispose() {
    for (final c in [
      _numberController,
      _addressController,
      ...nameControllers,
      ...gotraControllers,
      ...rashiControllers,
      ...nakshathraControllers,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  void addNewContainer() {
    // final appLocalization = AppLocalizations.of(context)!;
    // if (_numberController.text.isEmpty) {
    //   CustomSnackBar(
    //     context: context,
    //     message: appLocalization.enterPhoneNumber,
    //   ).showError();
    //   return;
    // }

    if (detailsContainers.length < maxContainers) {
      setState(() {
        // Add new controllers
        nameControllers.add(TextEditingController());
        gotraControllers.add(TextEditingController());
        rashiControllers.add(TextEditingController());
        nakshathraControllers.add(TextEditingController());

        // Add new UI container with latest index
        detailsContainers.add(
          buildDetailsContainer(nameControllers.length - 1),
        );
        count++;
        // currAddressIdx++;
      });
    } else {
        CustomSnackBar(context: context,message: 'You can only add up to $maxContainers people').showError();
    }
  }

  void removeContainer() {
    if (detailsContainers.length >1) {
      setState(() {
        // Remove the last container and associated data
        detailsContainers.removeLast();
        // addresses.removeLast();

        nameControllers.removeLast();
        gotraControllers.removeLast();
        rashiControllers.removeLast();
        nakshathraControllers.removeLast();
        count--;
      });

    } else {
      if (mounted) {
          CustomSnackBar(context: context,message: 'At least one person is required').showError();
        }
    }


  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    final appLocalization = AppLocalizations.of(context)!;
    return CustomScaffold(
      appBar: CustomAppBar(title: "Enter Family Details"),
      body: Stack(children: [
        SingleChildScrollView(
          padding: EdgeInsets.only(bottom: 0, top: 120.h, right: 10, left: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(left: 16.0.w, right: 16.0.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'No of Tickets (Max 5):',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Row(
                      children: [
                        SizedBox(
                          width: 40.w,
                          height: 40.h,
                          child: UnicornOutlineButton(
                            onPressed: count > 1 ? removeContainer : (){
                              print("Hello thus is Tommmm m::::: ");
                              CustomSnackBar(context: context,message: 'At least one person is required').showError();
                            },
                            strokeWidth: 1.0,
                            radius: 12,
                            gradient: count > 1
                                ? const LinearGradient(
                                    colors: [
                                      Color(0xFFAE6F29),
                                      Color(0xFFF2CF66),
                                      Color(0xFFFFEAAE),
                                      Color(0xFFCD9738),
                                    ],
                                  )
                                : const LinearGradient(
                                    colors: [
                                      Color(0xFFACAEC3),
                                      Color(0xFFACAEC3),
                                    ],
                                  ),
                            child: CustomSvgIcons(
                              icon: SvgIcons.minusIcon,
                              height: 20.w,
                              width: 20.h,
                            ),
                          ),
                        ),
                        16.wGap,
                        Text(
                          count.toString(),
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 20,
                          ),
                        ),
                        16.wGap,
                        SizedBox(
                          width: 40.w,
                          height: 40.h,
                          child: UnicornOutlineButton(
                            // onPressed:addNewContainer,
                             onPressed: count < 5 ? addNewContainer : (){
                               print("Hello thus is Tommmm m:::::111 ");
                               CustomSnackBar(context: context,message: 'You can only add up to $maxContainers people').showError();
                             },
                            strokeWidth: 1.0,
                            radius: 12,
                            gradient: count < 5
                                ? const LinearGradient(
                                    colors: [
                                      Color(0xFFAE6F29),
                                      Color(0xFFF2CF66),
                                      Color(0xFFFFEAAE),
                                      Color(0xFFCD9738),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  )
                                : const LinearGradient(
                                    colors: [
                                      Color(0xFFACAEC3),
                                      Color(0xFFACAEC3),
                                    ],
                                  ),
                            child: CustomSvgIcons(
                              icon: SvgIcons.plusIcon,
                              height: 20.w,
                              width: 20.h,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              24.hGap,
              ...detailsContainers,
              if (detailsContainers.length < maxContainers)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        appLocalization.maximum5PeopleCanBeAdded,
                        style: style.bold16?.copyWith(
                          fontFamily: "CabinetGrotesk",
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF67687C),
                        ),
                      ),
                      // GestureDetector(
                      //   onTap: addNewContainer,
                      //   child: Text(
                      //     appLocalization.addNewAddress,
                      //     style: TextStyle(
                      //       color: Color(0xFFA06329),
                      //       decoration: TextDecoration.underline,
                      //       decorationColor: Color(0xFFA06329),
                      //       decorationStyle: TextDecorationStyle.solid,
                      //       decorationThickness: 2,
                      //     ),
                      //   ),
                      // ),
                    ],
                  ),
                ),
              24.hGap,
              // CustomTextField(
              //   label:  appLocalization.pleaseEnterYourAddressForPrasad,
              //   controller: _addressController,
              //   isRequired: true,
              //   validator: (value) {
              //     if (value == null || value.isEmpty) {
              //       return 'Address is required';
              //     }
              //     return null;
              //   },
              // ),
              // const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Phone number*',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    8.hGap,
                    Container(
                      margin: EdgeInsets.zero,
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      alignment: Alignment.topLeft,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          width: 0.5,
                          color: Color(0xFFACAEC3),
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: size.width * 0.35,
                            child: CountryCodePicker(
                              padding: EdgeInsets.only(right: 0.w),
                              textStyle: theme
                                  .extension<TextStyleThemeExtension>()!
                                  .bold16,
                              onChanged: (code) {
                                // countryCode.value = code.code ?? '+91';
                              },
                              flagWidth: 30,
                              initialSelection: 'IN',
                              hideSearch: true,
                              showCountryOnly: false,
                              alignLeft: false,
                              showDropDownButton: true,
                              dialogBackgroundColor: Colors.black,
                              dialogTextStyle: const TextStyle(
                                color: Colors.white,
                              ),
                              closeIcon: const Icon(
                                Icons.close,
                                color: Colors.white,
                              ),
                              barrierColor: Colors.black.withOpacity(0.20),
                              boxDecoration: BoxDecoration(boxShadow: const [
                                BoxShadow(
                                  color: Colors.black,
                                ),
                              ], borderRadius: BorderRadius.circular(12)),
                              dialogSize: Size(
                                  (MediaQuery.of(context).size.width * 0.4),
                                  MediaQuery.of(context).size.height * 0.4),
                            ),
                          ),
                          Container(
                            height: 20.h,
                            width: 1.w,
                            color: theme.dividerTheme.color,
                          ),
                          SizedBox(
                            width: 160.w,
                            // padding: const EdgeInsets.only(bottom: 10.0),
                            child: TextField(
                              onChanged: (number) {
                                // if (number.length < 10) {
                                //   effect.value = 0;  // Invalid or incomplete number
                                // } else if (number.length == 10) {
                                //   effect.value = 1;  // Valid number
                                //   phoneNumberFocusNode.unfocus();
                                // }
                              },
                              decoration: const InputDecoration(
                                filled: true,
                                fillColor: Colors.transparent,
                                border: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                errorBorder: InputBorder.none,
                              ),
                              cursorColor: Colors.black,
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                letterSpacing: 4,
                              ),
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(10),
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              keyboardType: TextInputType.phone,
                              controller: _numberController,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      appLocalization
                          .videoOfTheSevaWillBeSentToThisWhatsappNumber,
                      style: style.bold16?.copyWith(
                        fontFamily: "CabinetGrotesk",
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        24.hGap,
      ]),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: CommonElevatedButton(
            label: appLocalization.proceed,
            color: Colors.white,
            width: MediaQuery.of(context).size.width,
            height: 50,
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
                  CheckOutAddressModel(
                    name: nameControllers[i].text,
                    gotra: gotraControllers[i].text,
                    rashi: rashiControllers[i].text,
                    nakshatra: nakshathraControllers[i].text,
                    phoneNumber: _numberController.text.trim(),
                  ),
                );
              }
              if (_numberController.text.isEmpty) {
                isValid = false;
                CustomSnackBar(
                  context: context,
                  message: appLocalization.phoneNumber,
                ).showError();
              }
              if (isValid) {
                context.push(Routes.SevaPreviewScreen,
                    extra: SevaAddDetailsArgsAddress(
                        id: widget.args.id,
                        seva: widget.args.seva,
                        date: widget.args.date,
                        timeSlot: widget.args.timeSlot,
                        addresses: addresses,
                        sevaContent: widget.args.sevaContent,
                        phoneNumber: _numberController.text));
              }
            }),
      ),
    );
  }

  Widget buildDetailsContainer(int index) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0, right: 8.0),
      child: Container(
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
    );
  }
}

class CheckOutAddressModel {
  final String name;
  final String gotra;
  final String rashi;
  final String nakshatra;
  final String phoneNumber;

  CheckOutAddressModel({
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
