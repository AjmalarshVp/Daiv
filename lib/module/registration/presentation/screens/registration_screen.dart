import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/registration/domain/repositories/registration_repository_impl.dart';
import 'package:daiv/module/registration/presentation/bloc/registration_bloc.dart';
import 'package:daiv/module/registration/presentation/screens/arguments/registration_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/common_widgets/custom_text_field.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/dob_formatter.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:daiv/utils/text_field_validators.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key, required this.args});

  final RegistrationScreenArgs args;

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  late RegistrationBloc _bloc;
  final TextEditingController _nameController = TextEditingController();
  final FocusNode nameFocus = FocusNode();
  final DateFormat frontendFormat = DateFormat('dd/MM/yyyy');
  final DateFormat backendFormat = DateFormat('yyyy-MM-dd');

  final ValueNotifier<String> selectedGender = ValueNotifier<String>('');

  final TextEditingController _dateController = TextEditingController();
  final FocusNode dobFocus = FocusNode();

  final TextEditingController _emailController = TextEditingController();
  final FocusNode emailFocus = FocusNode();

  List<String> gender = ['Male', 'Female', 'Others'];

  @override
  void initState() {
    _bloc = RegistrationBloc(onboardApi: RegistrationApiImpl());
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final TextFieldValidators textFieldValidators =
        TextFieldValidators(context: context);
    final appLocalizations = AppLocalizations.of(context)!;
    final themeData = Theme.of(context);

    return BlocProvider(
      create: (_) => _bloc,
      child: PopScope(
        onPopInvokedWithResult: (v, vv) {
          context.pop();
          context.pop();
          context.pop();
        },
        canPop: false,
        child: CustomScaffold(
          resizeToAvoidBottomInset: true,
          appBar: CustomAppBar(
            title: '',
            onBackPressed: () {
              context.pop();
              context.pop();
              context.pop();
            },
          ),
          body: Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  AssetsPath.signUpCover,
                ),
                fit: BoxFit.fill,
              ),
            ),
            child: Scaffold(
              backgroundColor: Colors.transparent,
              body: SafeArea(
                child: SingleChildScrollView(
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height * 0.73,
                    child: BlocProvider(
                      create: (context) => _bloc,
                      child: BlocListener<RegistrationBloc, RegistrationState>(
                        listener:
                            (BuildContext context, RegistrationState state) {
                          if (state is AccountCreated) {
                            context.push(Routes.mainTab);
                          } else if (state is Error) {
                            CustomSnackBar(
                                    context: context,
                                    message: state.errorMessage)
                                .showError();
                          }
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 15.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // 100.hGap,
                              Align(
                                // alignment: Alignment.center,
                                child: Image.asset(
                                  AssetsPath.daivLogo,
                                  width: 100.w,
                                  height: 100.h,
                                  fit: BoxFit.contain,
                                ),
                              ),
                              16.hGap,
                              Align(
                                alignment: Alignment.center,
                                child: TextWidget(
                                  textContent: 'Please enter your information',
                                  tStyle: themeData
                                      .extension<TextStyleThemeExtension>()!
                                      .bold22!,
                                ),
                              ),

                              24.hGap,
                              Form(
                                key: _formKey,
                                child: Padding(
                                  padding: EdgeInsets.only(
                                      bottom:
                                          MediaQuery.of(context).size.height *
                                              0.04),
                                  child: SingleChildScrollView(
                                    child: Column(
                                      children: [
                                        CustomTextFormField(
                                          textEditingController:
                                              _nameController,
                                          labelText: 'Enter Name*',
                                          focusNode: nameFocus,
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp(r'[a-zA-Z\s]')),
                                          ],
                                          validator: (value) =>
                                              textFieldValidators
                                                  .validateName(value),
                                        ),
                                        20.hGap,
                                        CustomTextFormField(
                                          textEditingController:
                                              _dateController,
                                          labelText: 'Date of Birth*',
                                          hintText: 'DD/MM/YYYY',
                                          focusNode: dobFocus,
                                          validator: (value) =>
                                              textFieldValidators
                                                  .validateDob(value),
                                          textInputType: TextInputType.number,
                                          inputFormatters: [
                                            DateInputFormatter()
                                          ],
                                        ),
                                        20.hGap,
                                        CustomTextFormField(
                                          textEditingController:
                                              _emailController,
                                          labelText: 'Email ID*',
                                          focusNode: emailFocus,
                                          validator: (value) =>
                                              textFieldValidators
                                                  .validateEmail(value),
                                        ),
                                        20.hGap,
                                        Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            'Select Gender*',
                                            style: TextStyle(
                                              color: const Color(0xff2C2C39),
                                              fontSize: 14,
                                              fontWeight: FontWeight.w900,
                                              fontFamily:
                                                  GoogleFonts.plusJakartaSans()
                                                      .fontFamily,
                                            ),
                                          ),
                                        ),
                                        12.hGap,
                                        ValueListenableBuilder(
                                          valueListenable: selectedGender,
                                          builder: (context, val, _) {
                                            return Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: List.generate(
                                                3,
                                                (index) => GestureDetector(
                                                  onTap: () => selectedGender
                                                      .value = gender[index],
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                        color: val ==
                                                                gender[index]
                                                            ? const Color(
                                                                0xffAE6F29)
                                                            : Colors.white10,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8)),
                                                    child: DecoratedBox(
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8),
                                                        gradient: val ==
                                                                gender[index]
                                                            ? LinearGradient(
                                                                begin: Alignment
                                                                    .topLeft,
                                                                end: Alignment
                                                                    .bottomRight,
                                                                colors: [
                                                                  const Color(
                                                                          0xffAE6F29)
                                                                      .withOpacity(
                                                                          0.10),
                                                                  const Color(
                                                                          0xffF2CF66)
                                                                      .withOpacity(
                                                                          0.39),
                                                                  const Color(
                                                                          0xffFFEAAE)
                                                                      .withOpacity(
                                                                          0.75),
                                                                  const Color(
                                                                          0xffCD9738)
                                                                      .withOpacity(
                                                                          0.100),
                                                                ],
                                                              )
                                                            : LinearGradient(
                                                                begin: Alignment
                                                                    .topLeft,
                                                                end: Alignment
                                                                    .bottomRight,
                                                                colors: [
                                                                  const Color(
                                                                          0xffffffff)
                                                                      .withOpacity(
                                                                          0.10),
                                                                  const Color(
                                                                          0xff1E1E1E)
                                                                      .withOpacity(
                                                                          0.100),
                                                                  const Color(
                                                                          0xffffffff)
                                                                      .withOpacity(
                                                                          0.10),
                                                                ],
                                                              ),
                                                      ),
                                                      child: Container(
                                                        width: 100.w,
                                                        height: 32.h,
                                                        margin: const EdgeInsets
                                                            .all(2),
                                                        decoration: BoxDecoration(
                                                            color: Colors.white,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8)),
                                                        alignment:
                                                            Alignment.center,
                                                        child: Text(
                                                          gender[index],
                                                          style: themeData
                                                              .extension<
                                                                  TextStyleThemeExtension>()!
                                                              .medium14!
                                                              .copyWith(
                                                                  color: Colors
                                                                      .black),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              const Spacer(),

                              20.hGap,
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              bottomNavigationBar: Padding(
                padding: const EdgeInsets.all(15.0),
                child: CommonElevatedButton(
                  isDisable: !(_formKey.currentState?.validate() ?? false) ||
                      selectedGender.value.isEmpty,
                  onPressed: () {
                    bool isValid = _formKey.currentState!.validate();
                    print('date ${_dateController.text}');
                    final dob = _dateController.text;
                    final day = dob.split('/')[0];
                    final month = dob.split('/')[1];
                    final year = dob.split('/')[2];
                    if (int.parse(day) > 31) {
                      CustomSnackBar(
                              context: context, message: 'Enter valid day')
                          .showError();
                      return;
                    }
                    if (int.parse(month) > 12) {
                      CustomSnackBar(
                              context: context, message: 'Enter valid month')
                          .showError();
                      return;
                    }
                    if (int.parse(year) >= DateTime.now().year) {
                      CustomSnackBar(
                              context: context, message: 'Enter valid year')
                          .showError();
                      return;
                    }
                    // if (selectedGender.value.isEmpty) {
                    //   CustomSnackBar(context: context, message: 'Select gender')
                    //       .showError();
                    // } else {
                    //   if (isValid) {
                    //     _bloc.add(CreateAccount(
                    //         name: _nameController.text,
                    //         email: _emailController.text,
                    //         gender: selectedGender.value.toUpperCase(),
                    //         phoneNumber: widget.args.phoneNumber,
                    //         dob: backendFormat.format(
                    //             frontendFormat.parse(_dateController.text)),
                    //         languageCode: "en_US"));
                    //   }
                    // }
                  },
                  label: 'Continue',
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
