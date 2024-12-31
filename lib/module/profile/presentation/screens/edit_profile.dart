import 'package:country_code_picker/country_code_picker.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../config/ui_themes/theme.dart';
import '../../../../core/network/network_service.dart';
import '../../../../utils/common_widgets/custom_app_bar.dart';
import '../../../../utils/common_widgets/custom_bottom_sheet.dart';
import '../../../../utils/common_widgets/custom_button.dart';
import '../../../../utils/common_widgets/custom_scaffold.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/common_widgets/custom_text_field.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';
import '../../../../utils/text_field_validators.dart';

import '../../data/domain/aa_profile_repository_impl.dart';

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
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _bioController;
  late TextEditingController _dateController;
  late TextEditingController _emailController;
  String? _profilePicture;
  final FocusNode nameFocus = FocusNode();
  final FocusNode bioFocus = FocusNode();
  final FocusNode emailFocus = FocusNode();
  final FocusNode phoneNumberFocusNode = FocusNode();
  final ValueNotifier<String> selectDate = ValueNotifier<String>('');
  final DateFormat frontendFormat = DateFormat('dd/MM/yyyy');
  final ValueNotifier<String> countryCode = ValueNotifier<String>('+91');

  String? userImage;
  String userGender = 'male';

  bool _isAllFieldsFilled() {
    return _nameController.text.isNotEmpty &&
        _phoneController.text.isNotEmpty &&
        _bioController.text.isNotEmpty &&
        _emailController.text.isNotEmpty;
  }

  final ValueNotifier<int> effect = ValueNotifier<int>(0);
  final ValueNotifier<int> effect1 = ValueNotifier<int>(0);
  final ImagePicker _picker = ImagePicker();

  Future<void> _sendOtp(BuildContext context) async {
    final countryCode = "+91"; // Example, use dynamic values as needed
    final phoneNumber = _phoneController.text;

    // Trigger OTP sending event
    context.read<PhOtpSentBloc>().add(SendOtp(
          countryCode: countryCode,
          phoneNumber: phoneNumber,
        ));
  }

  Future<void> _handleUpdateProfile(BuildContext context) async {
    print("Show modal: Profile update in progress.");

    showModalBottomSheet(
      context: context,
      builder: (ctx) => CustomBottomSheetContent(
        height: 140,
        outerPadding: EdgeInsets.zero,
        widget: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.check_circle_outline, color: Colors.green),
                Text('Updating'),
              ],
            ),
            SizedBox(height: 15),
            const Text(
              'Your profile updated.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );

    final profile = UserProfilePost(
      fullName: _nameController.text,
      phoneNumber: _phoneController.text,
      bio: _bioController.text,
      email: _emailController.text,
      countryCode: '+91',
      address: _bioController.text, // Assuming there's an address controller
      profilePicture:
          userImage ?? '', // Check if you need to handle empty userImage case
    );

    print("Profile data prepared: fullName: ${_nameController.text}, "
        "phoneNumber: ${_phoneController.text}, "
        "email: ${_emailController.text}, "
        "bio: ${_bioController.text}, "
        "address: ${_bioController.text}");

    try {
      final userProfileRepository = UserProfilePostRepository(NetworkService());
      await userProfileRepository.updateUserProfile(profile);
    } catch (e) {}
  }

  // Function to pick an image
  Future<void> _pickImage() async {
    final XFile? pickedFile =
        await _picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        userImage = pickedFile.path; // Update the selected image path
      });
      print("Image picked: ${pickedFile.path}");
    }
  }

  void _showDialog(BuildContext context, String phoneNumber) {
    // Creating a ValueNotifier for remaining time
    ValueNotifier<int> remainingTimeNotifier = ValueNotifier<int>(30);

    // Using setState to ensure the dialog is displayed after the widget tree rebuild
    WidgetsBinding.instance.addPostFrameCallback((_) {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true, // Allows the dialog to resize dynamically
        backgroundColor:
            Colors.transparent, // Transparent background for customization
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
                  // Focus on the OTP field to automatically show the keyboard
                  FocusScope(
                    child: VerifyOtpWidget(
                      phoneNumber:
                          phoneNumber, // Use the passed phone number here
                      countryCode: "+91",
                      remainingTime:
                          remainingTimeNotifier, // Pass ValueNotifier here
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

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _phoneController = TextEditingController();
    _bioController = TextEditingController();
    _dateController = TextEditingController();
    _emailController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _bioController.dispose();
    _dateController.dispose();
    _emailController.dispose();
    nameFocus.dispose();
    bioFocus.dispose();
    emailFocus.dispose();
    phoneNumberFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final TextFieldValidators textFieldValidators =
        TextFieldValidators(context: context);
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);

    return BlocProvider(
        create: (context) => UserProfileBloc(
              UserProfileGetRepositoryImpl(NetworkService()),
            )..add(FetchUserProfileEvent()),
        child: BlocProvider(
            create: (context) => UserProfilePostBloc(
                  UserProfilePostRepository(NetworkService()),
                ),
            child: BlocProvider(
              create: (context) => PhOtpSentBloc(PhOtpSentRepository()),
              child: CustomScaffold(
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
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Stack(
                                  clipBehavior: Clip.none,
                                  children: [],
                                ),
                              ],
                            ),
                            BlocBuilder<UserProfileBloc, UserProfileState>(
                              builder: (context, state) {
                                if (state is UserProfileLoadingState) {
                                  return Center(
                                      child: CircularProgressIndicator());
                                } else if (state is UserProfileLoadedState) {
                                  final profile = state.userProfile;

                                  _nameController.text = profile.fullName ?? '';
                                  _bioController.text = profile.bio ?? '';
                                  _phoneController.text =
                                      profile.phoneNumber ?? '';
                                  _emailController.text = profile.email ?? '';

                                  return Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Stack(
                                              clipBehavior: Clip.none,
                                              children: [
                                                GestureDetector(
                                                  onTap: () {
                                                    _pickImage();
                                                  },
                                                  child: ProfileImageWidget(
                                                    profilepic: userImage ??
                                                        profile
                                                            .profilePicturePath,

                                                    // profilepic: profile.profilePicturePath,
                                                    gender: userGender,
                                                  ),
                                                ),
                                                Positioned(
                                                  bottom: -20,
                                                  right: -20,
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
                                          textEditingController:
                                              _nameController,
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
                                              textFieldValidators
                                                  .validateName(value),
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
                                              textFieldValidators
                                                  .validateName(value),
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
                                          builder: (BuildContext context, value,
                                              Widget? child) {
                                            return Container(
                                              margin: EdgeInsets.zero,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 5),
                                              alignment: Alignment.topLeft,
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                  color: theme.disabledColor,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  SizedBox(
                                                    width: size.width * 0.30,
                                                    child: CountryCodePicker(
                                                      padding: EdgeInsets.only(
                                                          right: 0.w),
                                                      textStyle: theme
                                                          .extension<
                                                              TextStyleThemeExtension>()!
                                                          .bold16,
                                                      onChanged: (code) {},
                                                      flagWidth: 30,
                                                      initialSelection: 'IN',
                                                      hideSearch: true,
                                                      showCountryOnly: false,
                                                      alignLeft: false,
                                                      showDropDownButton: true,
                                                      dialogBackgroundColor:
                                                          Colors.black,
                                                      dialogTextStyle:
                                                          const TextStyle(
                                                        color: Colors.white,
                                                      ),
                                                      closeIcon: const Icon(
                                                        Icons.close,
                                                        color: Colors.white,
                                                      ),
                                                      barrierColor: Colors.black
                                                          .withOpacity(0.20),
                                                      boxDecoration:
                                                          BoxDecoration(
                                                        boxShadow: const [
                                                          BoxShadow(
                                                              color:
                                                                  Colors.black)
                                                        ],
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12),
                                                      ),
                                                      dialogSize: Size(
                                                        MediaQuery.of(context)
                                                                .size
                                                                .width *
                                                            0.4,
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.4,
                                                      ),
                                                    ),
                                                  ),
                                                  // Vertical Divider
                                                  Container(
                                                    height: 20.h,
                                                    width: 1.w,
                                                    color: theme
                                                        .dividerTheme.color,
                                                  ),
                                                  // Mobile Number TextField
                                                  Expanded(
                                                    child: TextField(
                                                      onChanged: (number) {
                                                        // Validate phone number
                                                        if (number.length ==
                                                            10) {
                                                          effect.value =
                                                              1; // Valid number
                                                        } else {
                                                          effect.value =
                                                              0; // Invalid or incomplete number
                                                        }
                                                      },
                                                      decoration:
                                                          const InputDecoration(
                                                        filled: true,
                                                        fillColor:
                                                            Colors.transparent,
                                                        border: InputBorder
                                                            .none, // No border here
                                                        focusedBorder:
                                                            InputBorder.none,
                                                        enabledBorder:
                                                            InputBorder.none,
                                                        errorBorder:
                                                            InputBorder.none,
                                                        hintText:
                                                            "Phone Number",
                                                      ),
                                                      cursorColor: Colors.black,
                                                      style: const TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 17,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        letterSpacing: 4,
                                                      ),
                                                      inputFormatters: [
                                                        LengthLimitingTextInputFormatter(
                                                            10),
                                                        FilteringTextInputFormatter
                                                            .digitsOnly,
                                                      ],
                                                      keyboardType:
                                                          TextInputType.phone,
                                                      controller:
                                                          _phoneController,
                                                    ),
                                                  ),
                                                  if (effect.value == 1)
                                                    GestureDetector(
                                                      onTap: () {
                                                        _sendOtp(context);
                                                      },
                                                      child: TextWidget(
                                                        textContent: "Send OTP",
                                                        tStyle: themeData
                                                            .extension<
                                                                TextStyleThemeExtension>()!
                                                            .semiBold12!
                                                            .copyWith(
                                                                color: const Color(
                                                                    0xff8C5E26),
                                                                decoration:
                                                                    TextDecoration
                                                                        .underline,
                                                                decorationColor:
                                                                    const Color(
                                                                        0xff8C5E26)),
                                                      ),
                                                    ),

                                                  // Bloc Listener to listen for state changes (Success/Error)
                                                  BlocListener<PhOtpSentBloc,
                                                      PhOtpSentState>(
                                                    listener: (context, state) {
                                                      if (state
                                                          is PhOtpSentSuccessState) {
                                                        _showDialog(
                                                            context,
                                                            _phoneController
                                                                .text);
                                                      } else if (state
                                                          is PhOtpSentErrorState) {
                                                        _showDialog(
                                                            context,
                                                            _phoneController
                                                                .text);
                                                      }
                                                    },
                                                    child: Container(),
                                                  ),

                                                  5.wGap
                                                ],
                                              ),
                                            );
                                          },
                                        ),
                                        5.hGap,
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            GestureDetector(
                                              onTap: () {
                                                _phoneController.clear();
                                              },
                                              child: TextWidget(
                                                textContent: 'Change Number',
                                                tStyle: themeData
                                                    .extension<
                                                        TextStyleThemeExtension>()!
                                                    .semiBold12!
                                                    .copyWith(
                                                        color: const Color(
                                                            0xff8C5E26),
                                                        decoration:
                                                            TextDecoration
                                                                .underline,
                                                        decorationColor:
                                                            const Color(
                                                                0xff8C5E26)),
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
                                          builder: (BuildContext context, value,
                                              Widget? child) {
                                            return Container(
                                              margin: EdgeInsets.zero,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 5),
                                              alignment: Alignment.topLeft,
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                  color: theme.disabledColor,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Expanded(
                                                    child: TextField(
                                                      onChanged: (email) {
                                                        // Validate email
                                                        if (textFieldValidators
                                                                .validateEmail(
                                                                    email) ==
                                                            null) {
                                                          effect1.value =
                                                              1; // Valid email
                                                        } else {
                                                          effect1.value =
                                                              0; // Invalid email
                                                        }
                                                      },
                                                      decoration:
                                                          const InputDecoration(
                                                        filled: true,
                                                        fillColor:
                                                            Colors.transparent,
                                                        border: InputBorder
                                                            .none, // No border here
                                                        focusedBorder:
                                                            InputBorder.none,
                                                        enabledBorder:
                                                            InputBorder.none,
                                                        errorBorder:
                                                            InputBorder.none,
                                                        hintText: "Email ID",
                                                      ),
                                                      cursorColor: Colors.black,
                                                      style: const TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                        letterSpacing: 1,
                                                      ),
                                                      focusNode: emailFocus,
                                                      controller:
                                                          _emailController,
                                                    ),
                                                  ),
                                                  if (effect1.value == 1)
                                                    GestureDetector(
                                                      onTap: () {},
                                                      child: TextWidget(
                                                        textContent: 'Verify',
                                                        tStyle: themeData
                                                            .extension<
                                                                TextStyleThemeExtension>()!
                                                            .semiBold12!
                                                            .copyWith(
                                                                color: const Color(
                                                                    0xff8C5E26),
                                                                decoration:
                                                                    TextDecoration
                                                                        .underline,
                                                                decorationColor:
                                                                    const Color(
                                                                        0xff8C5E26)),
                                                      ),
                                                    ),

                                                  // Container(
                                                  //   decoration:
                                                  //       const BoxDecoration(
                                                  //     border: Border(
                                                  //       bottom: BorderSide(
                                                  //         color:
                                                  //             Color(0xff8C5E26),
                                                  //         width: 2.0,
                                                  //       ),
                                                  //     ),
                                                  //   ),
                                                  //   child: TextButton(
                                                  //     onPressed: () {
                                                  //       // Handle verify button click
                                                  //       print(
                                                  //           "Verifying email: ${_emailController.text}");
                                                  //     },
                                                  //     child: const Text(
                                                  //       "Verify",
                                                  //       style: TextStyle(
                                                  //         color:
                                                  //             Color(0xff8C5E26),
                                                  //         fontSize: 16,
                                                  //         fontWeight:
                                                  //             FontWeight.w600,
                                                  //       ),
                                                  //     ),
                                                  //   ),
                                                  // ),
                                                  const SizedBox(width: 5),
                                                ],
                                              ),
                                            );
                                          },
                                        ),
                                        130.hGap,
                                        CommonElevatedButton(
                                          onPressed: () {
                                            _handleUpdateProfile(context);
                                          },
                                          label: 'Submit',
                                        ),
                                        20.hGap,
                                      ],
                                    ),
                                  );
                                } else if (state is UserProfileErrorState) {
                                  return Center(
                                      child: Text('Error: ${state.message}'));
                                } else {
                                  return Center(
                                      child: Text('No data available.'));
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            )));
  }
}
