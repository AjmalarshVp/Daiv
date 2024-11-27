import 'package:country_code_picker/country_code_picker.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode phoneNumberFocusNode = FocusNode();
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return CustomScaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      appBar: CustomAppBar(title: ''),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              AssetsPath.signUpCover,
            ),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                100.hGap,
                Image.asset(
                  AssetsPath.daivLogo,
                  width: 100.w,
                  height: 100.h,
                  fit: BoxFit.fill,
                ),
                Text(
                  'Signup',
                  style: style.bold22?.copyWith(
                    color: Colors.black,
                  ),
                ),
                40.hGap,
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Enter your phone number*',
                    style: style.bold12?.copyWith(color: Colors.black),
                  ),
                ),
                4.hGap,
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
                    crossAxisAlignment: CrossAxisAlignment.center,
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
                      5.wGap,
                      Container(
                        height: 20.h,
                        width: 1.w,
                        color: theme.dividerTheme.color,
                      ),
                      Container(
                        height: 30.h,
                        width: 150.w,
                        padding: const EdgeInsets.only(bottom: 10.0),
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
                            FilteringTextInputFormatter.digitsOnly
                          ],
                          keyboardType: TextInputType.phone,
                          controller: _controller,
                          focusNode: phoneNumberFocusNode,
                        ),
                      )
                    ],
                  ),
                ),
                16.hGap,
                CommonElevatedButton(
                  label: 'Generate OTP',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
