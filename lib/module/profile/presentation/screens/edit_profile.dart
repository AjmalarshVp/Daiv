import 'package:country_code_picker/country_code_picker.dart';
import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../config/ui_themes/theme.dart';
import '../../../../utils/common_widgets/custom_app_bar.dart';
import '../../../../utils/common_widgets/custom_bottom_sheet.dart';
import '../../../../utils/common_widgets/custom_button.dart';
import '../../../../utils/common_widgets/custom_scaffold.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/common_widgets/custom_text_field.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';
import '../../../../utils/text_field_validators.dart';
import '../../data/domain/profile_repository_impl.dart';
import '../../data/model/user_profile_post_model.dart';
import '../widgets/ph_otp_widget.dart';
import '../widgets/profile_card.dart';
import 'bloc/edit_profile_bloc.dart';
import 'bloc/edit_profile_event.dart';
import 'bloc/edit_profile_state.dart';

class EditProfilePage extends StatefulWidget {
  @override
  _EditProfilePageState createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _bioController;
  late TextEditingController _addressController;
  late TextEditingController _genderController;
  bool _isOtpSent = false;
  String? _profilePicture;
  final FocusNode nameFocus = FocusNode();
  final FocusNode bioFocus = FocusNode();
  final FocusNode emailFocus = FocusNode();
  final FocusNode phoneNumberFocusNode = FocusNode();
  final ValueNotifier<String> selectDate = ValueNotifier<String>('');
  final DateFormat frontendFormat = DateFormat('dd/MM/yyyy');
  final ValueNotifier<String> countryCode = ValueNotifier<String>('');
  final profileRepository = ProfileRepository();

  String? userImage;
  final ValueNotifier<int> effect = ValueNotifier<int>(0);
  final ValueNotifier<int> effect1 = ValueNotifier<int>(1);
  final ValueNotifier<bool> emailVerified = ValueNotifier<bool>(false);
  final ValueNotifier<int> remainingTimeNotifier = ValueNotifier<int>(30);
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _genderController = TextEditingController();

    _emailController = TextEditingController();
    _phoneController = TextEditingController();
    _bioController = TextEditingController();
    _addressController = TextEditingController();

    BlocProvider.of<ProfileBloc>(context).add(FetchUserProfileEvent());
  }

  Future<void> _pickImage() async {
    final XFile? pickedFile =
        await _picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {

      // _cropImage(pickedFile.path);
      setState(() {
        userImage = pickedFile.path; // Update the selected image path
      });
      print("Image picked: ${pickedFile.path}");
    }
  }

  Future<void> _cropImage(String cropImage) async {
    final croppedFile = await ImageCropper().cropImage(
      sourcePath: cropImage,
      compressFormat: ImageCompressFormat.jpg,
      compressQuality: 100,
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: '',
          hideBottomControls: true,
          toolbarColor: Theme.of(context).primaryColor,
          toolbarWidgetColor: Colors.white,
          initAspectRatio: CropAspectRatioPreset.square,
          lockAspectRatio: false,
          aspectRatioPresets: [
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.square,
            CropAspectRatioPreset.ratio4x3,
            CropAspectRatioPresetCustom(),
          ],
        ),
        IOSUiSettings(
          title: '',
          hidesNavigationBar: true,
          aspectRatioPresets: [
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.square,
            CropAspectRatioPreset.ratio4x3,
            CropAspectRatioPresetCustom(),
          ],
        ),
        WebUiSettings(
          context: context,
          presentStyle: WebPresentStyle.dialog,
          size: const CropperSize(
            width: 520,
            height: 520,
          ),
        ),
      ],
    );
    if (croppedFile != null) {
      setState(() {
        userImage = croppedFile.path;
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    final TextFieldValidators textFieldValidators =
        TextFieldValidators(context: context);
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);

    return BlocConsumer<ProfileBloc, ProfileState>(
      listener: (context, state) {
        if (state is PhOtpSentSuccessState) {
          setState(() {
            _isOtpSent = true;
          });
        }
        if (state is VerificationMailSent) {
          if (state.error) {
            CustomSnackBar(context: context, message: 'Email sent.')
                .showSuccess();
          }
        }
        if (state is UserProfileLoadedState) {
          _nameController.text = state.userProfile.fullName ?? '';
          _emailController.text = state.userProfile.email ?? '';
          _phoneController.text = state.userProfile.phoneNumber ?? '';
          _bioController.text = state.userProfile.bio ?? '';
          _addressController.text = state.userProfile.address ?? '';
          _profilePicture = state.userProfile.profilePicturePath ?? '';
          if (state.userProfile.signUpStage == 'EMAIL_NOT_VERIFIED') {
            emailVerified.value = true;
          } else if (state.userProfile.signUpStage == 'EMAIL_VERIFIED') {
            emailVerified.value = false;
          }
        }
      },
      builder: (context, state) {
        if (state is UserProfileLoadingState) {
          return Center(child: CircularProgressIndicator());
        }

        return CustomScaffold(
          backgroundColor: Colors.white,
          appBar: CustomAppBar(
            title: 'Profile',
            titleStyle: style.bold18!,
            favIcon: false,
            notificationIcon: false,
            cartIcon: false,
            searchIcon: false,
          ),
          body: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
            ),
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  _pickImage();
                                },
                                child: ProfileImageWidget(
                                  profilepic: userImage ?? _profilePicture,
                                  gender: _genderController.text,
                                ),
                              ),
                              Positioned(
                                bottom: -20,
                                right: -10,
                                child: IconButton(
                                  onPressed: _pickImage,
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
                        labelText: 'Name',
                        labelStyle: style.bold14!,
                        focusNode: nameFocus,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                              RegExp(r'[a-zA-Z\s]')),
                        ],
                        validator: (value) =>
                            textFieldValidators.validateName(value),
                        style: style.bold14!,
                      ),
                      20.hGap,
                      CustomTextFormField(
                        textEditingController: _bioController,
                        labelText: 'Bio',
                        labelStyle: style.bold14!,
                        focusNode: bioFocus,
                        // validator: (value) =>
                        //     textFieldValidators.validateBio(value),
                        style: style.bold14!,
                      ),
                      20.hGap,
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextWidget(
                          textContent: 'Phone Number*',
                          tStyle: style.bold14!,
                        ),
                      ),
                      10.hGap,
                      ValueListenableBuilder(
                        valueListenable: effect,
                        builder:
                            (BuildContext context, value, Widget? child) {
                          return Container(
                            margin: EdgeInsets.zero,
                            padding: const EdgeInsets.symmetric(vertical: 5),
                            alignment: Alignment.topLeft,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: theme.disabledColor,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: size.width * 0.30,
                                  child: CountryCodePicker(
                                    padding: EdgeInsets.only(right: 0.w),
                                    textStyle: theme
                                        .extension<TextStyleThemeExtension>()!
                                        .bold16,
                                    onChanged: (code) {},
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
                          labelText: 'Name',
                          labelStyle: const TextStyle(
                            color: Colors.black,
                            fontSize: 19,
                            fontWeight: FontWeight.w700,
                          ),
                          focusNode: nameFocus,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                                RegExp(r'[a-zA-Z\s]')),
                          ],
                          validator: (value) =>
                              textFieldValidators.validateName(value),
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 19,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        20.hGap,
                        CustomTextFormField(
                          textEditingController: _bioController,
                          labelText: 'Bio',
                          labelStyle: const TextStyle(
                            color: Colors.black,
                            fontSize: 19,
                            fontWeight: FontWeight.w700,
                          ),
                          focusNode: bioFocus,
                          validator: (value) =>
                              textFieldValidators.validateName(value),
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 19,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        20.hGap,
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: TextWidget(
                            textContent: 'Phone Number*',
                            tStyle: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        10.hGap,
                        ValueListenableBuilder(
                          valueListenable: effect,
                          builder:
                              (BuildContext context, value, Widget? child) {
                            return Container(
                              margin: EdgeInsets.zero,
                              padding: const EdgeInsets.symmetric(vertical: 5),
                              alignment: Alignment.topLeft,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: theme.disabledColor,
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: size.width * 0.30,
                                    child: CountryCodePicker(
                                      padding: EdgeInsets.only(right: 0.w),
                                      textStyle: theme
                                          .extension<TextStyleThemeExtension>()!
                                          .bold16,
                                      onChanged: (code) {
                                        if (code != null && code.dialCode!.isNotEmpty) {
                                          countryCode.value = code.dialCode!;
                                        } else {
                                          countryCode.value = '+91';
                                        }
                                      },
                                      flagWidth: 30,
                                      initialSelection: '',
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
                                          BoxShadow(color: Colors.black)
                                        ],
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      dialogSize: Size(
                                        MediaQuery.of(context).size.width * 0.4,
                                        MediaQuery.of(context).size.height *
                                            0.4,
                                      ),
                                    ),
                                    barrierColor:
                                        Colors.black.withOpacity(0.20),
                                    boxDecoration: BoxDecoration(
                                      boxShadow: const [
                                        BoxShadow(color: Colors.black)
                                      ],
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    dialogSize: Size(
                                      MediaQuery.of(context).size.width * 0.4,
                                      MediaQuery.of(context).size.height *
                                          0.4,
                                    ),
                                  ),
                                  if (effect.value == 1)
                                    BlocListener<ProfileBloc, ProfileState>(
                                      listener: (context, state) {
                                        if (state is PhOtpSentLoadingState) {
                                          // Show loading indicator while OTP is being sent
                                          print("Sending OTP...");
                                          showDialog(
                                            context: context,
                                            barrierDismissible: false,
                                            builder: (context) => Center(
                                              child:
                                                  CircularProgressIndicator(),
                                            ),
                                          );
                                        } else if (state
                                            is PhOtpSentSuccessState) {
                                          // OTP sent successfully, close the loading dialog
                                          Navigator.of(context,
                                                  rootNavigator: true)
                                              .pop(); // Close the loading dialog
                                          _showOtpDialog(
                                              context,
                                              _phoneController
                                                  .text); // Show OTP verification dialog
                                          print("OTP sent successfully.");
                                        } else if (state
                                            is PhOtpSentErrorState) {
                                          Navigator.of(context,
                                                  rootNavigator: true)
                                              .pop(); // Close the loading dialog
                                          _showOtpDialog(
                                              context,
                                              _phoneController
                                                  .text); // Show OTP dialog for user input
                                          // Display error message
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                                content: Text(state.message)),
                                          );
                                          print(
                                              "Error while sending OTP: ${state.message}");
                                        }
                                      },
                                      child: GestureDetector(
                                        onTap: () {
                                          // Directly dispatch the SendOtpEvent to the Bloc
                                          String phoneNumber =
                                              _phoneController.text;
                                          String selectedCountryCode =
                                              countryCode.value;
                                          print(
                                              "Phone number on tap: $phoneNumber");

                                          // Dispatching the event to send OTP
                                          BlocProvider.of<ProfileBloc>(context)
                                              .add(
                                            SendOtpEvent(
                                              countryCode: selectedCountryCode,
                                              phoneNumber: phoneNumber,
                                            ),
                                          );
                                        },
                                        child: TextWidget(
                                          textContent: "Send OTP",
                                          tStyle: themeData
                                              .extension<
                                                  TextStyleThemeExtension>()!
                                              .semiBold12!
                                              .copyWith(
                                                color: const Color(0xff8C5E26),
                                                decoration:
                                                    TextDecoration.underline,
                                                decorationColor:
                                                    const Color(0xff8C5E26),
                                              ),
                                        ),
                                      ),
                                    ),

                                  // BlocListener<ProfileBloc, ProfileState>(
                                  //   listener: (context, state) {
                                  //     String phoneNumber = _phoneController.text;
                                  //     print("Phone number entered: $phoneNumber");
                                  //
                                  //     if (state is PhOtpSentSuccessState) {
                                  //       // OTP sent successfully, show the OTP dialog
                                  //       if (phoneNumber.isNotEmpty) {
                                  //         print("OTP sent successfully to: $phoneNumber");
                                  //
                                  //         // Navigate or show the VerifyOtpWidget here
                                  //
                                  //
                                  //         _showOtpDialog(
                                  //             context,
                                  //             _phoneController
                                  //                 .text);
                                  //       } else {
                                  //         print('Error: Phone number is empty!');
                                  //       }
                                  //     } else if (state is PhOtpSentErrorState) {
                                  //       showDialog(
                                  //         context: context,
                                  //         barrierDismissible: false,
                                  //         builder: (context) => Center(child: CircularProgressIndicator()),
                                  //       );// Close the loading dialog
                                  //       ScaffoldMessenger.of(context).showSnackBar(
                                  //         SnackBar(content: Text(state.message)), // Display error message
                                  //       );
                                  //       print("Error while sending OTP: ${state.message}");
                                  //     } else if (state is PhOtpSentLoadingState) {
                                  //       // Show loading indicator while OTP is being sent
                                  //       print("Sending OTP...");
                                  //       showDialog(
                                  //         context: context,
                                  //         barrierDismissible: false,
                                  //         builder: (context) => Center(child: CircularProgressIndicator()),
                                  //       );
                                  //     }
                                  //   },
                                  //   child: GestureDetector(
                                  //     onTap: () {
                                  //       String phoneNumber = _phoneController.text;
                                  //       print("Phone number on tap: $phoneNumber");
                                  //
                                  //       if (phoneNumber.isNotEmpty) {
                                  //         // Dispatch the SendOtpEvent to the Bloc
                                  //         print("Dispatching SendOtpEvent for $phoneNumber");
                                  //         BlocProvider.of<ProfileBloc>(context).add(
                                  //           SendOtpEvent(
                                  //             countryCode: '+91',
                                  //             phoneNumber: phoneNumber,
                                  //           ),
                                  //         );
                                  //       } else {
                                  //         print('Phone number is empty');
                                  //         showDialog(
                                  //           context: context,
                                  //           barrierDismissible: false,
                                  //           builder: (context) => Center(child: CircularProgressIndicator()),
                                  //         );                                            ScaffoldMessenger.of(context).showSnackBar(
                                  //           SnackBar(content: Text("Please enter a valid phone number")),
                                  //         );
                                  //       }
                                  //     },
                                  //     child: TextWidget(
                                  //       textContent: "Send OTP",
                                  //       tStyle: themeData
                                  //           .extension<TextStyleThemeExtension>()!
                                  //           .semiBold12!
                                  //           .copyWith(
                                  //         color: const Color(0xff8C5E26),
                                  //         decoration: TextDecoration.underline,
                                  //         decorationColor: const Color(0xff8C5E26),
                                  //       ),
                                  //     ),
                                  //   ),
                                  // ),
                                ],
                              ),
                            );
                          },
                        ),
                        5.hGap,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            GestureDetector(
                              onTap: () {
                                _phoneController.clear();
                              },
                              child: TextWidget(
                                textContent: 'Change Number',
                                tStyle: themeData
                                    .extension<TextStyleThemeExtension>()!
                                    .semiBold12!
                                    .copyWith(
                                        color: const Color(0xff8C5E26),
                                        decoration: TextDecoration.underline,
                                        decorationColor:
                                            const Color(0xff8C5E26)),
                              ),
                            ),
                          ],
                        ),
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: TextWidget(
                            textContent: 'Email id',
                            tStyle: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        10.hGap,
                        ValueListenableBuilder<int>(
                          valueListenable: effect1,
                          builder:
                              (BuildContext context, value, Widget? child) {
                            return Container(
                              margin: EdgeInsets.zero,
                              padding: const EdgeInsets.symmetric(vertical: 5),
                              alignment: Alignment.topLeft,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: theme.disabledColor,
                                ),
                                // Vertical Divider
                                Container(
                                  height: 20.h,
                                  width: 1.w,
                                  color: theme.dividerTheme.color,
                                ),
                                // Mobile Number TextField
                                SizedBox(
                                  width: 225.w,
                                  child: TextField(
                                    onChanged: (number) {
                                      // Validate phone number
                                      if (number.length == 10) {
                                        effect.value = 1; // Valid number
                                      } else {
                                        effect.value =
                                            0; // Invalid or incomplete number
                                      }
                                    },
                                    decoration: const InputDecoration(
                                      filled: true,
                                      fillColor: Colors.transparent,
                                      border: InputBorder.none,
                                      // No border here
                                      focusedBorder: InputBorder.none,
                                      enabledBorder: InputBorder.none,
                                      errorBorder: InputBorder.none,
                                      hintText: "Phone Number",
                                    ),
                                    cursorColor: Colors.black,
                                    style: style.bold14!,
                                    inputFormatters: [
                                      LengthLimitingTextInputFormatter(10),
                                      FilteringTextInputFormatter.digitsOnly,
                                    ],
                                    keyboardType: TextInputType.phone,
                                    controller: _phoneController,
                                  ),
                                ),
                                if (effect.value == 1)
                                  BlocListener<ProfileBloc, ProfileState>(
                                    listener: (context, state) {
                                      if (state is PhOtpSentLoadingState) {
                                        // Show loading indicator while OTP is being sent
                                        print("Sending OTP...");
                                        showDialog(
                                          context: context,
                                          barrierDismissible: false,
                                          builder: (context) => Center(
                                            child:
                                                CircularProgressIndicator(),
                                          ),
                                        );
                                      } else if (state
                                          is PhOtpSentSuccessState) {
                                        // OTP sent successfully, close the loading dialog
                                        Navigator.of(context,
                                                rootNavigator: true)
                                            .pop(); // Close the loading dialog
                                        _showOtpDialog(
                                            context,
                                            _phoneController
                                                .text); // Show OTP verification dialog
                                        print("OTP sent successfully.");
                                      } else if (state
                                          is PhOtpSentErrorState) {
                                        Navigator.of(context,
                                                rootNavigator: true)
                                            .pop(); // Close the loading dialog
                                        _showOtpDialog(
                                            context,
                                            _phoneController
                                                .text); // Show OTP dialog for user input
                                        // Display error message
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                              content: Text(state.message)),
                                        );
                                        print(
                                            "Error while sending OTP: ${state.message}");
                                      }
                                    },
                                    child: GestureDetector(
                                      onTap: () {
                                        // Directly dispatch the SendOtpEvent to the Bloc
                                        String phoneNumber =
                                            _phoneController.text;
                                        print(
                                            "Phone number on tap: $phoneNumber");

                                        // Dispatching the event to send OTP
                                        BlocProvider.of<ProfileBloc>(context)
                                            .add(
                                          SendOtpEvent(
                                            countryCode: '+91',
                                            phoneNumber: phoneNumber,
                                          ),
                                        );
                                      },
                                      child: TextWidget(
                                        textContent: "Send OTP",
                                        tStyle: themeData
                                            .extension<
                                                TextStyleThemeExtension>()!
                                            .semiBold12!
                                            .copyWith(
                                              color: const Color(0xff8C5E26),
                                              decoration:
                                                  TextDecoration.underline,
                                              decorationColor:
                                                  const Color(0xff8C5E26),
                                            ),
                                      ),
                                    ),
                                  ),

                                // BlocListener<ProfileBloc, ProfileState>(
                                //   listener: (context, state) {
                                //     String phoneNumber = _phoneController.text;
                                //     print("Phone number entered: $phoneNumber");
                                //
                                //     if (state is PhOtpSentSuccessState) {
                                //       // OTP sent successfully, show the OTP dialog
                                //       if (phoneNumber.isNotEmpty) {
                                //         print("OTP sent successfully to: $phoneNumber");
                                //
                                //         // Navigate or show the VerifyOtpWidget here
                                //
                                //
                                //         _showOtpDialog(
                                //             context,
                                //             _phoneController
                                //                 .text);
                                //       } else {
                                //         print('Error: Phone number is empty!');
                                //       }
                                //     } else if (state is PhOtpSentErrorState) {
                                //       showDialog(
                                //         context: context,
                                //         barrierDismissible: false,
                                //         builder: (context) => Center(child: CircularProgressIndicator()),
                                //       );// Close the loading dialog
                                //       ScaffoldMessenger.of(context).showSnackBar(
                                //         SnackBar(content: Text(state.message)), // Display error message
                                //       );
                                //       print("Error while sending OTP: ${state.message}");
                                //     } else if (state is PhOtpSentLoadingState) {
                                //       // Show loading indicator while OTP is being sent
                                //       print("Sending OTP...");
                                //       showDialog(
                                //         context: context,
                                //         barrierDismissible: false,
                                //         builder: (context) => Center(child: CircularProgressIndicator()),
                                //       );
                                //     }
                                //   },
                                //   child: GestureDetector(
                                //     onTap: () {
                                //       String phoneNumber = _phoneController.text;
                                //       print("Phone number on tap: $phoneNumber");
                                //
                                //       if (phoneNumber.isNotEmpty) {
                                //         // Dispatch the SendOtpEvent to the Bloc
                                //         print("Dispatching SendOtpEvent for $phoneNumber");
                                //         BlocProvider.of<ProfileBloc>(context).add(
                                //           SendOtpEvent(
                                //             countryCode: '+91',
                                //             phoneNumber: phoneNumber,
                                //           ),
                                //         );
                                //       } else {
                                //         print('Phone number is empty');
                                //         showDialog(
                                //           context: context,
                                //           barrierDismissible: false,
                                //           builder: (context) => Center(child: CircularProgressIndicator()),
                                //         );                                            ScaffoldMessenger.of(context).showSnackBar(
                                //           SnackBar(content: Text("Please enter a valid phone number")),
                                //         );
                                //       }
                                //     },
                                //     child: TextWidget(
                                //       textContent: "Send OTP",
                                //       tStyle: themeData
                                //           .extension<TextStyleThemeExtension>()!
                                //           .semiBold12!
                                //           .copyWith(
                                //         color: const Color(0xff8C5E26),
                                //         decoration: TextDecoration.underline,
                                //         decorationColor: const Color(0xff8C5E26),
                                //       ),
                                //     ),
                                //   ),
                                // ),
                              ],
                            ),
                          );
                        },
                      ),
                      5.hGap,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          GestureDetector(
                            onTap: () {
                              _phoneController.clear();
                            },
                            child: TextWidget(
                              textContent: 'Change Number',
                              tStyle: themeData
                                  .extension<TextStyleThemeExtension>()!
                                  .semiBold12!
                                  .copyWith(
                                      color: const Color(0xff8C5E26),
                                      decoration: TextDecoration.underline,
                                      decorationColor:
                                          const Color(0xff8C5E26)),
                            ),
                          ),
                        ],
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextWidget(
                          textContent: 'Email ID',
                          tStyle: style.bold14!,
                        ),
                      ),
                      10.hGap,
                      ValueListenableBuilder<int>(
                        valueListenable: effect1,
                        builder:
                            (BuildContext context, value, Widget? child) {
                          return Container(
                            margin: EdgeInsets.zero,
                            padding: const EdgeInsets.symmetric(vertical: 5),
                            alignment: Alignment.topLeft,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: theme.disabledColor,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width:290.w
                ,                                    child: TextField(
                                    onChanged: (email) {
                                      // Validate email
                                      if (textFieldValidators
                                              .validateEmail(email) ==
                                          null) {
                                        effect1.value = 1; // Valid email
                                      } else {
                                        effect1.value = 0; // Invalid email
                                      }
                                    },
                                    decoration: const InputDecoration(
                                      filled: true,
                                      fillColor: Colors.transparent,
                                      border: InputBorder.none,
                                      // No border here
                                      focusedBorder: InputBorder.none,
                                      enabledBorder: InputBorder.none,
                                      errorBorder: InputBorder.none,
                                      hintText: "Email ID",
                                    ),
                                    cursorColor: Colors.black,
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1,
                                    ),
                                    focusNode: emailFocus,
                                    controller: _emailController,
                                  ),
                                ),
                                const Spacer(),
                                ValueListenableBuilder(
                                    valueListenable: emailVerified,
                                    builder: (context, isVerified, _) {
                                      if (effect1.value == 1 && isVerified) {
                                        return GestureDetector(
                                          onTap: () {
                                            BlocProvider.of<ProfileBloc>(
                                                    context)
                                                .add(
                                              VerifyEmailEvent(),
                                            );
                                          },
                                          child: Padding(
                                            padding: const EdgeInsets.only(right: 8.0),
                                            child: TextWidget(
                                              textContent: 'Verify',
                                              tStyle: themeData
                                                  .extension<
                                                      TextStyleThemeExtension>()!
                                                  .semiBold12!
                                                  .copyWith(
                                                      color: const Color(
                                                          0xff8C5E26),
                                                      decoration: TextDecoration
                                                          .underline,
                                                      decorationColor:
                                                          const Color(
                                                              0xff8C5E26)),
                                            ),
                                          ),
                                        );
                                      }
                                      return const SizedBox(width: 5);
                                    })
                              ],
                            ),
                          );
                        },
                      ),
                      // 150.hGap,
                      const Spacer(),
                      CommonElevatedButton(
                        onPressed: () async {
                          if (_formKey.currentState?.validate() ?? false) {
                            final profile = UserProfilePost(
                              fullName: _nameController.text,
                              email: _emailController.text,
                              phoneNumber: _phoneController.text,
                              bio: _bioController.text,
                              address: _addressController.text,
                              countryCode: '+91',
                              profilePicture: userImage ?? '',
                            );

                            final profileRepository = ProfileRepository();

                            String message = await profileRepository
                                .updateUserProfile(profile);

                            if (message.contains("successfully")) {
                              showCustomBottomSheet(
                                context: context,
                                message: 'Updated',
                                description:
                                    'Your profile updated successfully.',
                                icon: Icons.check_circle_outline,
                                iconColor: Colors.green,
                              );
                            } else {
                              showCustomBottomSheet(
                                context: context,
                                message: 'Error',
                                description: 'Failed to update profile.',
                                icon: Icons.error_outline,
                                iconColor: Colors.red,
                              );
                            }

                            Future.delayed(const Duration(milliseconds: 300),).then((onValue){
                              context.pop();
                              context.pop();
                            });

                          }
                        },
                        label: 'Update',
                      ),
                      SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _genderController.dispose();

    _phoneController.dispose();
    _bioController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void showCustomBottomSheet({
    required BuildContext context,
    required String message,
    required String description,
    required IconData icon,
    required Color iconColor,
  }) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => CustomBottomSheetContent(
        height: 140,
        outerPadding: EdgeInsets.zero,
        widget: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: iconColor),
                SizedBox(width: 8),
                Text(message),
              ],
            ),
            SizedBox(height: 15),
            Text(
              description,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  void _showOtpDialog(BuildContext context, String phoneNumber) {
    ValueNotifier<int> remainingTimeNotifier = ValueNotifier<int>(30);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (BuildContext context) {
          return Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Colors.white, // White background for the dialog
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.0),
                topRight: Radius.circular(16.0),
              ),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FocusScope(
                    child: VerifyOtpWidget(
                      phoneNumber: phoneNumber,
                      countryCode: countryCode.value,
                      remainingTime: remainingTimeNotifier,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    });
  }
}


class CropAspectRatioPresetCustom implements CropAspectRatioPresetData {
  @override
  (int, int)? get data => (2, 3);

  @override
  String get name => '2x3 (customized)';
}
