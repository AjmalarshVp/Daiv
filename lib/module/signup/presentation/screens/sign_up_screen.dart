import 'package:country_code_picker/country_code_picker.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return CustomScaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Image.asset(
            AssetsPath.signUpCover,
            width: double.maxFinite,
            height: double.maxFinite,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  CupertinoIcons.back,
                ),
                SizedBox(
                  height: 50,
                  width: size.width,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      AssetsPath.daivLogo,
                      width: 180,
                      height: 150,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),
                Center(
                  child: Text(
                    'Signup',
                    style: style.bold24?.copyWith(
                      color: Colors.black,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 40,
                ),
                Row(
                  children: [
                    Text(
                      'Enter your phone number*',
                      style: style.bold12?.copyWith(color: Colors.black),
                    )
                  ],
                ),
                const SizedBox(height: 5),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.white,
                    border: Border.all(
                      color: theme.primaryColor,
                    ),
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.4,
                        height: MediaQuery.of(context).size.height * 0.05,
                        child: CountryCodePicker(
                          padding: const EdgeInsets.all(0),
                          textStyle: theme
                              .extension<TextStyleThemeExtension>()!
                              .bold14!
                              .copyWith(
                                color: Colors.black,
                              ),
                          onChanged: (code) {
                            // countryCode.value = code.code ?? '+91';
                          },
                          flagWidth: 23,
                          initialSelection: 'In',
                          hideSearch: true,
                          showCountryOnly: false,
                          alignLeft: true,
                          showDropDownButton: true,
                          dialogBackgroundColor: Colors.black,
                          dialogTextStyle: const TextStyle(
                            color: Colors.white,
                          ),
                          closeIcon: const Icon(
                            Icons.close,
                            color: Colors.white,
                          ),
                          dialogSize: Size(
                              (MediaQuery.of(context).size.width * 0.4),
                              MediaQuery.of(context).size.height * 0.4),
                          // margin: EdgeInsets.all(),
                        ),
                      ),
                      const VerticalDivider(
                        color: Colors.black,
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.33,
                        height: MediaQuery.of(context).size.height * 0.05,
                        child: TextField(
                          onChanged: (number) {
                            // if (number.length < 10) {
                            //   effect.value = 0;
                            // } else if (number.length == 10) {
                            //   effect.value = 1;
                            //   phoneNumberFocusNode.unfocus();
                            // }
                          },
                          decoration: const InputDecoration(
                            filled: true,
                            fillColor: Colors.transparent,
                            contentPadding: EdgeInsets.all(10),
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
                            // LengthLimitingTextInputFormatter(10),
                            // FilteringTextInputFormatter.digitsOnly
                          ],
                          keyboardType: TextInputType.phone,
                          // controller: _controller,
                          // focusNode: phoneNumberFocusNode,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
