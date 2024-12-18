import 'package:country_code_picker/country_code_picker.dart';
import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import 'custom_text_field.dart';
import 'custom_dropdown_field.dart';

class NewDetailsWidget extends StatefulWidget {
  @override
  _NewDetailsWidgetState createState() => _NewDetailsWidgetState();
}

class _NewDetailsWidgetState extends State<NewDetailsWidget> {
  List<Widget> detailsContainers = [];
  final int maxContainers = 5;
  final TextEditingController _numberController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Initialize with one container
    detailsContainers.add(buildDetailsContainer());
  }

  Widget buildDetailsContainer() {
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
            label: 'Name',
            isRequired: true,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Name is required';
              }
              return null;
            },
          ),
          CustomTextField(
            label: 'Gotra',
          ),
          CustomDropdownField(
            label: 'Rashi',
            items: ['Aries', 'Taurus', 'Gemini', 'Cancer'],
            onChanged: (value) {},
          ),
          CustomDropdownField(
            label: 'Nakshatra',
            items: ['Ashwini', 'Bharani', 'Krittika', 'Rohini'],
            onChanged: (value) {},
          ),
        ],
      ),
    );
  }

  void addNewContainer() {
    if (detailsContainers.length < maxContainers) {
      setState(() {
        detailsContainers.add(buildDetailsContainer());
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
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ...detailsContainers,
            if (detailsContainers.length < maxContainers)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Maximum 5 people can be added',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey,
                    ),
                  ),
                  GestureDetector(
                    onTap: addNewContainer,
                    child: const Text(
                      '+add more',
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
              label: 'Please enter your address for the prasad',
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
                        // No border here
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
            // PhoneNumberField(
            //   label: 'Phone Number',
            //   isRequired: true,
            //   keyboardType: TextInputType.phone,
            //   validator: (value) {
            //     if (value == null || value.isEmpty) {
            //       return 'Phone number is required';
            //     } else if (value.length != 10) {
            //       return 'Phone number must be exactly 10 digits';
            //     }
            //     return null;
            //   },
            // ),
            const SizedBox(height: 8),
            const Text(
              'Video of the seva will be sent to this whatsapp number',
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
                label: 'Submit',
                color: Colors.white,
                width: MediaQuery.of(context).size.width,
                height: 50,
                onPressed: () {
                  context.push(Routes.sevaCheckout);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
