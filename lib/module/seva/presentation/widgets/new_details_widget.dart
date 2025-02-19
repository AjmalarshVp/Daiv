import 'package:country_code_picker/country_code_picker.dart';
import 'package:daiv/module/seva/data/new_details_screen_args.dart';
import 'package:daiv/module/seva/presentation/screens/checkout_screen.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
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
  final NewDetailsScreenArgs args;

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

  @override
  void initState() {
    super.initState();
    detailsContainers.add(buildDetailsContainer());
  }

  @override
  void dispose() {
    super.dispose();
  }

  Widget buildDetailsContainer() {
    final appLocalization = AppLocalizations.of(context)!;


    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16.0,
        vertical: 8.0,
      ),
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
            label:     appLocalization.name,
            isRequired: true,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return   appLocalization.name;
              }
              return null;
            },
            controller: nameControllers[currAddressIdx],
          ),
          CustomTextField(
            label:  'Gotra',
            controller: gotraControllers[currAddressIdx],
          ),
          CustomDropdownField(
            label: 'Rashi',
            items: const [
              'Aquarius',
              'Pisces',
              'Aries',
              'Taurus',
              'Gemini',
              'Cancer',
              'Leo',
              'Virgo',
              'Libra',
              'Scorpio',
              'Sagittarius',
              'Capricorn',
            ],
            onChanged: (value) {
              rashiControllers[currAddressIdx].text = value ?? '';
            },
          ),
          CustomDropdownField(
            label: 'Nakshatra',
            items: const [
              'Ashwini',
              'Bharani',
              'Krittika',
              'Rohini',
              'Mrigashira',
              'Ardra',
              'Punarvasu',
              'Pushya',
              'Ashlesha',
              'Magha',
              'Purva Phalguni',
              'Uttara Phalguni',
              'Hasta',
              'Chitra',
              'Svati',
              'Vishakha',
              'Anuradha',
              'Jyeshtha',
              'Mula',
              'Purva Ashadha',
              'Uttara Ashadha',
              'Sharavana',
              'Dhanishta',
              'Shathabhisha',
              'Purva Bhadrapada',
              'Uttara Bhadrapada',
              'Revati',
              'Abhijit'
            ],
            onChanged: (value) {
              nakshathraControllers[currAddressIdx].text = value ?? '';
            },
          ),
        ],
      ),
    );
  }

  void addNewContainer() {
    if (detailsContainers.length < maxContainers) {

      final appLocalization = AppLocalizations.of(context)!;


      if (_numberController.text.isEmpty) {
        CustomSnackBar(
          context: context,
          message:  appLocalization.enterPhoneNumber,
        ).showError();
        return;
      }
      setState(() {
        addresses.add(
          CheckOutAddressModel(
            name: nameControllers[currAddressIdx].text,
            gotra: gotraControllers[currAddressIdx].text,
            rashi: rashiControllers[currAddressIdx].text,
            nakshatra: nakshathraControllers[currAddressIdx].text,
            phoneNumber: _numberController.text.trim(),
          ),
        );
        detailsContainers.add(buildDetailsContainer());
        currAddressIdx++;
        nameControllers.add(TextEditingController());
        gotraControllers.add(TextEditingController());
        rashiControllers.add(TextEditingController());
        nakshathraControllers.add(TextEditingController());
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('You can only add up to $maxContainers people')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);

    final appLocalization = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...detailsContainers,
          if (detailsContainers.length < maxContainers)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                 Text(   appLocalization.maximum5PeopleCanBeAdded,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                ),
                GestureDetector(
                  onTap: addNewContainer,
                  child:  Text( appLocalization.addNewAddress,
                    style: TextStyle(
                      color: Color(0xFFA06329),
                      decoration: TextDecoration.underline,
                      decorationColor: Color(0xFFA06329),
                      decorationStyle: TextDecorationStyle.solid,
                      decorationThickness: 2,
                    ),
                  ),
                ),
              ],
            ),
          const SizedBox(height: 16),
          CustomTextField(
            label:  appLocalization.pleaseEnterYourAddressForPrasad,
            controller: _addressController,
            isRequired: true,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Address is required';
              }
              return null;
            },
          ),
          const SizedBox(height: 8),
          Container(
            margin: EdgeInsets.zero,
            padding: const EdgeInsets.symmetric(vertical: 5),
            alignment: Alignment.topLeft,
            decoration: BoxDecoration(
              border: Border.all(
                color: theme.disabledColor,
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
                    textStyle:
                        theme.extension<TextStyleThemeExtension>()!.bold16,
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
                    dialogSize: Size((MediaQuery.of(context).size.width * 0.4),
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
           Text( appLocalization.videoOfTheSevaWillBeSentToThisWhatsappNumber,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.all(0),
            child: CommonElevatedButton(
              label: appLocalization.submit,
              color: Colors.white,
              width: MediaQuery.of(context).size.width,
              height: 50,
              onPressed: () {
                if (nameControllers[currAddressIdx].text.isEmpty) {
                  CustomSnackBar(
                    context: context,
                    message: appLocalization.enterName,
                  ).showError();
                  return;
                }
                if (_addressController.text.isEmpty) {
                  CustomSnackBar(
                    context: context,
                    message: appLocalization.addAddress,

                  ).showError();
                  return;
                }
                if (_numberController.text.isEmpty) {
                  CustomSnackBar(
                    context: context,
                    message: appLocalization.phoneNumber,

                  ).showError();
                  return;
                }
                if (addresses.isEmpty &&
                    nameControllers[currAddressIdx].text.isNotEmpty) {
                  addresses.add(
                    CheckOutAddressModel(
                      name: nameControllers[currAddressIdx].text,
                      gotra: gotraControllers[currAddressIdx].text,
                      rashi: rashiControllers[currAddressIdx].text,
                      nakshatra: nakshathraControllers[currAddressIdx].text,
                      phoneNumber: _numberController.text.trim(),
                    ),
                  );
                }
                if (addresses.isNotEmpty) {
                  context.push(
                    Routes.sevaCheckout,
                    extra: CheckoutScreenArgs(
                      newDetailsScreenArgs: widget.args,
                      addresses: addresses,
                      address: _addressController.text,
                      number: _numberController.text,
                    ),
                  );
                }
              },
            ),
          ),
        ],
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
