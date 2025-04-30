import 'dart:developer';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_text_field.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// import 'package:geolocator/geolocator.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class AddNewAddressScreen extends StatefulWidget {
  const AddNewAddressScreen({super.key});

  @override
  State<AddNewAddressScreen> createState() => _AddNewAddressScreenState();
}

class _AddNewAddressScreenState extends State<AddNewAddressScreen> {
  final _pinCodeController = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();
  final _flatNoBuildingNoController = TextEditingController();
  final _localityStreetAreaController = TextEditingController();
  final _nameController = TextEditingController();
  final _numberController = TextEditingController();
  bool _isSwitchOn = false;
  final ValueNotifier<String> selectDate = ValueNotifier<String>('');
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nameController.dispose();
    _cityController.dispose();
    _stateController.dispose();

    _flatNoBuildingNoController.dispose();
    _localityStreetAreaController.dispose();
    _numberController.dispose();
    super.dispose();
  }

  // Future<void> getCurrentLocation() async {
  //   LocationPermission permission = await Geolocator.checkPermission();
  //
  //   if (permission == LocationPermission.denied ||
  //       permission == LocationPermission.deniedForever) {
  //     LocationPermission ask = await Geolocator.requestPermission();
  //
  //     if (ask == LocationPermission.whileInUse ||
  //         ask == LocationPermission.always) {
  //       Position currentPosition = await Geolocator.getCurrentPosition(
  //         desiredAccuracy: LocationAccuracy.best,
  //       );
  //       log("Latitude=${currentPosition.latitude}");
  //       log("Longitude=${currentPosition.longitude}");
  //     } else {
  //       log("Location permission denied");
  //     }
  //   } else {
  //     Position currentPosition = await Geolocator.getCurrentPosition(
  //       desiredAccuracy: LocationAccuracy.best,
  //     );
  //     log("Latitude=${currentPosition.latitude}");
  //     log("Longitude=${currentPosition.longitude}");
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    final appLocalization = AppLocalizations.of(context)!;
    return CustomScaffold(
      appBar: CustomAppBar(
        title: appLocalization.addAddress,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            // Image.asset(
            //   AssetsPath.signUpCover,
            //   fit: BoxFit.cover,
            //   width: double.maxFinite,
            //   height: size.height,
            // ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // GestureDetector(
                    //   onTap: getCurrentLocation,
                    //   child: Container(
                    //     decoration: BoxDecoration(
                    //       color: Colors.white,
                    //       borderRadius: BorderRadius.circular(13),
                    //       border: Border.all(
                    //         color: theme.disabledColor,
                    //       ),
                    //     ),
                    //     padding: EdgeInsets.all(8),
                    //     child: Row(
                    //       children: [
                    //         Icon(
                    //           Icons.my_location,
                    //           color: theme.primaryColor,
                    //         ),
                    //         5.wGap,
                    //         Text(
                    //           appLocalization.useMyCurrentlocation,
                    //           style: style.bold14,
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    // ),
                    20.hGap,
                    Text(
                      appLocalization.pincode,
                      style: style.bold14,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextFormField(
                            textEditingController: _pinCodeController,
                          ),
                        ),
                      ],
                    ),
                    20.hGap,
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${appLocalization.city}*',
                                style: style.bold14,
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: CustomTextFormField(
                                      textEditingController: _cityController,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        10.wGap,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${appLocalization.state}*',
                                style: style.bold14,
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: CustomTextFormField(
                                      textEditingController: _stateController,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    20.hGap,
                    Text(
                      appLocalization.flatNoBuildingName,
                      style: style.bold14,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextFormField(
                            textEditingController: _flatNoBuildingNoController,
                          ),
                        ),
                      ],
                    ),
                    20.hGap,
                    Text(
                      appLocalization.localityStreetArea,
                      style: style.bold14,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextFormField(
                            textEditingController:
                                _localityStreetAreaController,
                          ),
                        ),
                      ],
                    ),
                    10.hGap,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('${appLocalization.useasDefaultAddress}*'),
                        Align(
                          alignment: Alignment.center,
                          child: CupertinoSwitch(
                            thumbColor: Colors.white,
                            focusColor: theme.primaryColor,
                            value: _isSwitchOn, // Use the state variable
                            activeColor: theme.primaryColor,
                            trackColor: const Color(0xFFFFEAAE),
                            onChanged: (bool value) {
                              setState(() {
                                _isSwitchOn =
                                    value; // Update the state when toggled
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                    40.hGap,
                    Text(
                      appLocalization.contactName,
                      style: style.bold14,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextFormField(
                            textEditingController: _nameController,
                          ),
                        ),
                      ],
                    ),
                    20.hGap,
                    Text(
                      appLocalization.phoneNumber,
                      style: style.bold14,
                    ),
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
                                border: InputBorder.none, // No border here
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
                              // focusNode: phoneNumberFocusNode,
                            ),
                          ),
                        ],
                      ),
                    ),
                    10.hGap,
                    10.hGap,
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: ValueListenableBuilder(
                        valueListenable: _numberController,
                        builder: (context, val, _) {
                          return CommonElevatedButton(
                            onPressed: () async {
                              if (val == '') {
                                selectDate.value = 'null';
                              } else {
                                if (_formKey.currentState!.validate()) {}
                              }
                            },
                            label: appLocalization.saveAddress,
                            isDisable: (_pinCodeController.text.isEmpty ||
                                _localityStreetAreaController.text.isEmpty ||
                                _stateController.text.isEmpty ||
                                _numberController.text.isEmpty ||
                                _nameController.text.isEmpty),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
