import 'package:country_code_picker/country_code_picker.dart';
import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:date_format_field/date_format_field.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../../../config/ui_themes/theme.dart';
import '../../../../utils/common_widgets/custom_button.dart';
import '../../../../utils/common_widgets/custom_text_field.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';
import '../../../../utils/text_field_validators.dart';

import '../../../authentication/model/sign_in_res_model.dart';
import '../../../authentication/presentation/widgets/otp_widget.dart';
import '../widgets/Panchang_dd.dart';
import '../widgets/profile_card.dart';

class Edir_PrPage extends StatefulWidget {
  const Edir_PrPage({super.key});

  @override
  State<Edir_PrPage> createState() => _Edir_PrPageState();
}

class _Edir_PrPageState extends State<Edir_PrPage> {
  @override
  Widget build(BuildContext context) {
    final TextFieldValidators textFieldValidators =
        TextFieldValidators(context: context);
    final FocusNode nameFocus = FocusNode();
    final FocusNode BioFocus = FocusNode();
    final FocusNode emailFocus = FocusNode();
    final FocusNode phoneNumberFocusNode = FocusNode();
    final SignInResModel model;

    final TextEditingController _phonecontroller = TextEditingController();
    final TextEditingController _nameController = TextEditingController();
    final TextEditingController _bioController = TextEditingController();
    final TextEditingController _dateController = TextEditingController();
    final ValueNotifier<String> selectDate = ValueNotifier<String>('');
    final DateFormat frontendFormat = DateFormat('dd/MM/yyyy');
    final ValueNotifier<String> countryCode = ValueNotifier<String>('+91');

    final TextEditingController _emailController = TextEditingController();

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    // Variables for user data
    String? userImage;
    String userGender = 'male';
    String? _selectedPanchang;

    List<String> panchangItems = [
      'Panchang 1',
      'Panchang 2',
      'Panchang 3',
    ];
    final ValueNotifier<int> effect = ValueNotifier<int>(
        0); // 0 is for disable , 1 is for enable , 2 is for Error
    SignInResModel dummyModel = SignInResModel(
      userExists: false,
      languageCode: "en",
    );

    bool isButtonVisible = false;

    @override
    void initState() {
      super.initState();
      _phonecontroller.addListener(() {
        setState(() {
          isButtonVisible = _phonecontroller.text.length == 10;
        });
      });
    }

    @override
    void dispose() {
      _phonecontroller.dispose();
      countryCode.dispose();
      phoneNumberFocusNode.dispose();
      effect.dispose();
      _phonecontroller.dispose();
      super.dispose();
    }

    final ImagePicker _picker = ImagePicker();

    Future<void> _openGallery() async {
      final XFile? pickedFile =
          await _picker.pickImage(source: ImageSource.gallery);

      if (pickedFile != null) {
        print('Picked image path: ${pickedFile.path}');
      } else {
        print('No image selected.');
      }
    }

    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Profile',
      ),
      body: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
        ),
        child: SafeArea(
          child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              child: ProfileImageWidget(
                                profilepic: userImage,
                                gender: userGender,
                              ),
                            ),
                            Positioned(
                              bottom: -20,
                              right: -20,
                              child: IconButton(
                                onPressed:
                                    _openGallery, // Call the method to open the gallery

                                icon: CustomSvgIcons(
                                  icon: SvgIcons.camera,
                                  height: 30,
                                  width: 30,
                                ),
                                iconSize: 100,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    24.hGap,
                    CustomTextFormField(
                      textEditingController: _nameController,
                      labelText: 'Enter Name',
                      focusNode: nameFocus,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                            RegExp(r'[a-zA-Z\s]')),
                      ],
                      validator: (value) =>
                          textFieldValidators.validateName(value),
                    ),
                    20.hGap,
                    CustomTextFormField(
                      textEditingController: _bioController,
                      labelText: 'Bio',
                      focusNode: BioFocus,
                      validator: (value) =>
                          textFieldValidators.validateName(value),
                    ),
                    20.hGap,
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: TextWidget(
                        textContent: 'Phone number*',
                        tStyle: TextStyle(
                          color: const Color(0xff2C2C39),
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    10.hGap,
                    ValueListenableBuilder(
                      valueListenable: effect,
                      builder: (BuildContext context, value, Widget? child) {
                        return Column(
                          children: [
                            DecoratedBox(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: (value == 0)
                                      ? theme.disabledColor
                                      : (value != 1)
                                          ? Colors.red
                                          : Colors.black.withOpacity(
                                              0.20), // Valid number (can change to any color)
                                ),
                              ),
                              child: Container(
                                margin: const EdgeInsets.all(1.8),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 5),
                                child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        width:
                                            MediaQuery.of(context).size.width *
                                                0.25,
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.05,
                                        child: CountryCodePicker(
                                          padding: EdgeInsets.only(right: 0.w),
                                          textStyle: theme
                                              .extension<
                                                  TextStyleThemeExtension>()!
                                              .bold16!
                                              .copyWith(
                                                color: const Color(0xffACAEC3),
                                              ),
                                          onChanged: (code) {
                                            countryCode.value =
                                                code.code ?? '+91';
                                          },
                                          flagWidth: 23,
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
                                          barrierColor:
                                              Colors.black.withOpacity(0.20),
                                          boxDecoration: BoxDecoration(
                                              boxShadow: const [
                                                BoxShadow(
                                                  color: Colors.black,
                                                ),
                                              ],
                                              borderRadius:
                                                  BorderRadius.circular(12)),
                                          dialogSize: Size(
                                              (MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.4),
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.4),
                                        ),
                                      ),
                                      // Divider
                                      Container(
                                        height: 20.h,
                                        width: 1.w,
                                        color: theme.dividerTheme.color,
                                      ),
                                      // Phone number input field
                                      Center(
                                        child: Container(
                                          height: 40.h,
                                          width: 160.w,
                                          // padding: const EdgeInsets.only(bottom: 10.0),
                                          child: TextField(
                                            onChanged: (number) {
                                              if (number.length < 10) {
                                                effect.value =
                                                    0; // Invalid or incomplete number
                                              } else if (number.length == 10) {
                                                effect.value =
                                                    1; // Valid number
                                                phoneNumberFocusNode.unfocus();
                                              }
                                            },
                                            decoration: const InputDecoration(
                                              filled: true,
                                              fillColor: Colors.transparent,
                                              border: InputBorder
                                                  .none, // No border here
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
                                              LengthLimitingTextInputFormatter(
                                                  10),
                                              FilteringTextInputFormatter
                                                  .digitsOnly,
                                            ],
                                            keyboardType: TextInputType.phone,
                                            controller: _phonecontroller,
                                            focusNode: phoneNumberFocusNode,
                                          ),
                                        ),
                                      ),
                                      if (value == 1)
                                        TextButton(
                                          onPressed: () {
                                            if (_phonecontroller
                                                .text.isNotEmpty) {
                                              showModalBottomSheet(
                                                context: context,
                                                isScrollControlled: true,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.vertical(
                                                    top: Radius.circular(20),
                                                  ),
                                                ),
                                                builder: (context) {
                                                  return FractionallySizedBox(
                                                    heightFactor: 0.6,
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              horizontal: 16,
                                                              vertical: 16),
                                                      child: OtpWidget(
                                                        triggerEvent: (event,
                                                            {isReverse =
                                                                false}) {},
                                                        model: dummyModel,
                                                        countryCode: "+91",
                                                        remainingTime:
                                                            ValueNotifier<int>(
                                                                30),
                                                        phoneNumber: int.tryParse(
                                                                _phonecontroller
                                                                    .text) ??
                                                            0,
                                                      ),
                                                    ),
                                                  );
                                                },
                                              );
                                            } else {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                    content: Text(
                                                        'Please enter a valid phone number')),
                                              );
                                            }
                                          },
                                          style: TextButton.styleFrom(
                                            padding: EdgeInsets.zero,
                                            alignment: Alignment.centerLeft,
                                          ),
                                          child: Container(
                                            decoration: const BoxDecoration(
                                              border: Border(
                                                bottom: BorderSide(
                                                  color: Color(0xffAE6F29),
                                                  width:
                                                      1.0, // Thickness of underline
                                                ),
                                              ),
                                            ),
                                            padding: const EdgeInsets.only(
                                                bottom:
                                                    2), // Space between text and underline
                                            child: Text(
                                              'Send OTP',
                                              style: style.bold14!.copyWith(
                                                color: Color(0xffAE6F29),
                                              ),
                                            ),
                                          ),
                                        ),
                                    ]),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    20.hGap,
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextWidget(
                        textContent: 'Date of Birth*',
                        tStyle: style.medium12!.copyWith(
                          color: Colors.black,
                          overflow: TextOverflow.ellipsis,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    4.hGap,
                    ValueListenableBuilder(
                      valueListenable: selectDate,
                      builder: (BuildContext context, value, Widget? child) {
                        return Container(
                          height: 55.h,
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                                color: (value.isEmpty)
                                    ? Colors.black.withOpacity(0.20)
                                    : (value.length < 10)
                                        ? Colors.red
                                        : Colors.black.withOpacity(0.20)),
                          ),
                          child: Theme(
                            data: ThemeData(
                              textTheme: const TextTheme(
                                displayMedium: TextStyle(
                                  color: Colors.black,
                                ),
                              ),
                            ),
                            child: DateFormatField(
                              addCalendar: false,
                              type: DateFormatType.type2,
                              decoration: InputDecoration(
                                hintText: 'DD/MM/YYYY',
                                hintStyle: themeData
                                    .extension<TextStyleThemeExtension>()!
                                    .medium11!
                                    .copyWith(color: Colors.black),
                                border: InputBorder.none,
                                focusedErrorBorder: InputBorder.none,
                                disabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                errorBorder: InputBorder.none,
                                enabledBorder: InputBorder.none,
                              ),
                              controller: _dateController,
                              onComplete: (date) {
                                if (date != null) {
                                  selectDate.value =
                                      frontendFormat.format(date);
                                  // print(date.toString);
                                }
                              },
                            ),
                          ),
                        );
                      },
                    ),
                    20.hGap,
                    CustomTextFormField(
                      textEditingController: _emailController,
                      labelText: 'Email ID',
                      focusNode: emailFocus,
                      validator: (value) =>
                          textFieldValidators.validateEmail(value),
                    ),
                    20.hGap,
                    PanchangDropdownWidget(
                      items: panchangItems,
                      selectedItem: _selectedPanchang,
                      onChanged: (newValue) {
                        setState(() {
                          _selectedPanchang = newValue;
                        });
                      },
                      label: "Select your Panchang",
                    ),
                    20.hGap,
                    CommonElevatedButton(
                      onPressed: () {},
                      label: 'Update',
                      isDisable: false,
                    ),
                    20.hGap,
                  ],
                ),
              )),
        ),
      ),
    );
  }
}
