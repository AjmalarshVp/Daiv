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
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:daiv/utils/text_field_validators.dart';
import 'package:date_format_field/date_format_field.dart';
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

  final ValueNotifier<String> selectDate = ValueNotifier<String>('');
  final ValueNotifier<String> selectedGender = ValueNotifier<String>('');
  final ValueNotifier<bool> validate = ValueNotifier<bool>(false);

  final TextEditingController _dateController = TextEditingController();

  final TextEditingController _emailController = TextEditingController();
  final FocusNode emailFocus = FocusNode();

  List<String> gender = ['Male', 'Female', 'Other'];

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
      child: CustomScaffold(
        resizeToAvoidBottomInset: false,
        appBar: CustomAppBar(title: ''),
        body: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                AssetsPath.signUpCover,
              ),
              fit: BoxFit.fill,
            ),
          ),
          child: SafeArea(
            child: SizedBox(
              height: MediaQuery.of(context).size.height * 0.73,
              child: BlocProvider(
                create: (context) => _bloc,
                child: BlocListener<RegistrationBloc, RegistrationState>(
                  listener: (BuildContext context, RegistrationState state) {
                    if (state is AccountCreated) {
                      context.push(Routes.mainTab);
                    } else if (state is Error) {
                      CustomSnackBar(
                              context: context, message: state.errorMessage)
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
                          alignment: Alignment.center,
                          child: Image.asset(
                            AssetsPath.daivLogo,
                            width: 100.w,
                            height: 100.h,
                            fit: BoxFit.fill,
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
                          child: Column(
                            children: [
                              CustomTextFormField(
                                textEditingController: _nameController,
                                labelText: 'Enter Name*',
                                focusNode: nameFocus,
                                inputFormatters: [
                                  FilteringTextInputFormatter.allow(
                                      RegExp(r'[a-zA-Z\s]')),
                                ],
                                validator: (value) =>
                                    textFieldValidators.validateName(value),
                              ),
                              20.hGap,
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  'Date of Birth*',
                                  style: TextStyle(
                                    color: const Color(0xff2C2C39),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w900,
                                    fontFamily: GoogleFonts.plusJakartaSans()
                                        .fontFamily,
                                  ),
                                ),
                              ),
                              4.hGap,
                              ValueListenableBuilder(
                                valueListenable: selectDate,
                                builder: (BuildContext context, value,
                                    Widget? child) {
                                  return Container(
                                    height: 55.h,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 15),
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color: (value == 'null')
                                            ? Colors.red
                                            : themeData.disabledColor,
                                      ),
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
                                              .extension<
                                                  TextStyleThemeExtension>()!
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
// Validate the date format or range here if needed
                                            selectDate.value =
                                                frontendFormat.format(date);
                                          } else {
// Clear the value if the input is invalid
                                            selectDate.value = '';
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
                                labelText: 'Email ID*',
                                focusNode: emailFocus,
                                validator: (value) =>
                                    textFieldValidators.validateEmail(value),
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
                                    fontFamily: GoogleFonts.plusJakartaSans()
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
                                        MainAxisAlignment.spaceBetween,
                                    children: List.generate(
                                      3,
                                      (index) => GestureDetector(
                                        onTap: () => selectedGender.value =
                                            gender[index],
                                        child: Container(
                                          decoration: BoxDecoration(
                                              color: val == gender[index]
                                                  ? const Color(0xffAE6F29)
                                                  : Colors.white10,
                                              borderRadius:
                                                  BorderRadius.circular(8)),
                                          child: DecoratedBox(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              gradient: val == gender[index]
                                                  ? LinearGradient(
                                                      begin: Alignment.topLeft,
                                                      end:
                                                          Alignment.bottomRight,
                                                      colors: [
                                                        const Color(0xffAE6F29)
                                                            .withOpacity(0.10),
                                                        const Color(0xffF2CF66)
                                                            .withOpacity(0.39),
                                                        const Color(0xffFFEAAE)
                                                            .withOpacity(0.75),
                                                        const Color(0xffCD9738)
                                                            .withOpacity(0.100),
                                                      ],
                                                    )
                                                  : LinearGradient(
                                                      begin: Alignment.topLeft,
                                                      end:
                                                          Alignment.bottomRight,
                                                      colors: [
                                                        const Color(0xffffffff)
                                                            .withOpacity(0.10),
                                                        const Color(0xff1E1E1E)
                                                            .withOpacity(0.100),
                                                        const Color(0xffffffff)
                                                            .withOpacity(0.10),
                                                      ],
                                                    ),
                                            ),
                                            child: Container(
                                              width: 100.w,
                                              height: 32.h,
                                              margin: const EdgeInsets.all(2),
                                              decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(8)),
                                              alignment: Alignment.center,
                                              child: Text(
                                                gender[index],
                                                style: themeData
                                                    .extension<
                                                        TextStyleThemeExtension>()!
                                                    .medium14!
                                                    .copyWith(
                                                        color: Colors.black),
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
                        const Spacer(),
                        ValueListenableBuilder(
                            valueListenable: selectedGender,
                            builder: (context, val, _) {
                              return CommonElevatedButton(
                                onPressed: () {
                                  if (val == '') {
                                    selectDate.value = 'null';
                                  } else {
                                    if (_formKey.currentState!.validate()) {
                                      _bloc.add(CreateAccount(
                                          name: _nameController.text,
                                          email: _emailController.text,
                                          gender: selectedGender.value
                                              .toUpperCase(),
                                          phoneNumber: widget.args.phoneNumber,
                                          dob: backendFormat.format(
                                              frontendFormat
                                                  .parse(selectDate.value)),
                                          languageCode: "en_US"));
                                    }
                                  }
                                },
                                label: 'Continue',
                                isDisable: (_nameController.text.isEmpty ||
                                    _emailController.text.isEmpty ||
                                    val.isEmpty ||
                                    selectDate.value.isEmpty ||
                                    selectDate.value == 'null'),
                              );
                            }),
                        20.hGap,
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
