import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/registration/domain/repositories/registration_repository_impl.dart';
import 'package:daiv/module/registration/presentation/bloc/registration_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({
    super.key,
  });

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  late RegistrationBloc _bloc;
  final TextEditingController _nameController = TextEditingController();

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
                    if (state is InitiateRegistration) {
                      // _scrollToIndex(0);
                    } else if (state is GenderState) {
                      // _scrollToIndex(1);
                    } else if (state is SelectDOBState) {
                      // _scrollToIndex(2);
                    } else if (state is AccountCreated) {
                      // context.push(Routes.registrationCompleteScreen);
                    } else if (state is Error) {
                      // CustomSnackBar(
                      //         context: context, message: state.errorMessage)
                      //     .showError();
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
                        Container(
                          height: 50.h,
                          padding: const EdgeInsets.all(12),
                          margin: EdgeInsets.only(top: 4.h),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: themeData.disabledColor,
                              )),
                          child: TextField(
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              focusedErrorBorder: InputBorder.none,
                              errorBorder: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              hintText: '',
                            ),
                            style: themeData
                                .extension<TextStyleThemeExtension>()!
                                .bold14!
                                .copyWith(color: Colors.black),
                            controller: _nameController,
                          ),
                        ),
                        24.hGap,
                        TextWidget(
                          textContent: 'Enter Name*',
                          tStyle: themeData
                              .extension<TextStyleThemeExtension>()!
                              .bold14!
                              .copyWith(color: Colors.black),
                        ),
                        Container(
                          height: 50.h,
                          padding: const EdgeInsets.all(12),
                          margin: EdgeInsets.only(top: 4.h),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: themeData.disabledColor,
                              )),
                          child: TextField(
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              focusedErrorBorder: InputBorder.none,
                              errorBorder: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              hintText: '',
                            ),
                            style: themeData
                                .extension<TextStyleThemeExtension>()!
                                .bold14!
                                .copyWith(color: Colors.black),
                            controller: _nameController,
                          ),
                        ),
                        24.hGap,
                        TextWidget(
                          textContent: 'Date of Birth*',
                          tStyle: themeData
                              .extension<TextStyleThemeExtension>()!
                              .bold14!
                              .copyWith(color: Colors.black),
                        ),
                        Container(
                          height: 50.h,
                          padding: const EdgeInsets.all(12),
                          margin: EdgeInsets.only(top: 4.h),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: themeData.disabledColor,
                              )),
                          child: TextField(
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              focusedErrorBorder: InputBorder.none,
                              errorBorder: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              hintText: '',
                            ),
                            style: themeData
                                .extension<TextStyleThemeExtension>()!
                                .bold14!
                                .copyWith(color: Colors.black),
                            controller: _nameController,
                          ),
                        ),
                        24.hGap,
                        TextWidget(
                          textContent: 'Email ID',
                          tStyle: themeData
                              .extension<TextStyleThemeExtension>()!
                              .bold14!
                              .copyWith(color: Colors.black),
                        ),
                        Container(
                          height: 50.h,
                          padding: const EdgeInsets.all(12),
                          margin: EdgeInsets.only(top: 4.h),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: themeData.disabledColor,
                              )),
                          child: TextField(
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              focusedErrorBorder: InputBorder.none,
                              errorBorder: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              hintText: '',
                            ),
                            style: themeData
                                .extension<TextStyleThemeExtension>()!
                                .bold14!
                                .copyWith(color: Colors.black),
                            controller: _nameController,
                          ),
                        ),
                        24.hGap,
                        TextWidget(
                          textContent: 'Select Gender*',
                          tStyle: themeData
                              .extension<TextStyleThemeExtension>()!
                              .bold14!
                              .copyWith(color: Colors.black),
                        ),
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
