import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_colors.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/module/language/domain/use_case.dart';
import 'package:daiv/module/language/presentation/bloc/change_language_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/enums.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SplashLanguageScreen extends StatefulWidget {
  const SplashLanguageScreen({super.key});

  @override
  State<SplashLanguageScreen> createState() => _SplashLanguageScreenState();
}

class _SplashLanguageScreenState extends State<SplashLanguageScreen> {
  final ValueNotifier<String> selectedLanguage = ValueNotifier("");
  final ChangeLanguageBloc bloc = ChangeLanguageBloc();

  @override
  void initState() {
    super.initState();
    getDefaultSelectedLanguage();
  }

  // void getDefaultSelectedLanguage() async {
  //   final locale = await SecureStorage()
  //           .read(key: SecureStorageEnum.selectedLocale.name) ??
  //       'en_US';
  //   selectedLanguage.value = LanguageUseCase.getLanguage(locale);
  // }

  void getDefaultSelectedLanguage() async {
    selectedLanguage.value = "";
    // final storedLocale = await SecureStorage().read(key: SecureStorageEnum.selectedLocale.name);
    // if (storedLocale != null && getLocale.containsValue(storedLocale)) {
    //   selectedLanguage.value = LanguageUseCase.getLanguage(storedLocale);
    // } else {
    //   selectedLanguage.value = ""; // Explicitly show nothing is selected
    // }
  }

  void _handleTap(int index, BuildContext context, String item) async {
    final appLocalization = AppLocalizations.of(context)!;

    final locale = getLocale[item.toLowerCase()];
    if (locale != null && context.mounted) {
      selectedLanguage.value = languageList1[index];
      context.read<ChangeLanguageBloc>().add(OnLanguageSelectionEvent(locale));
    } else {
      if (context.mounted) {
        CustomSnackBar(
                context: context,
                message: appLocalization.thelanguagenotavailable)
            .showError();
      }
    }
  }

  static final List<String> languageList1 = [
    'English',
    'हिन्दी',
    'ಕನ್ನಡ',
  ];

  String currSelectedLang = '';

  var getLocale = <String, String>{
    'english': 'en_US',
    'ಕನ್ನಡ': 'kn_IN',
    'हिन्दी': 'hi_IN',
  };

  @override
  Widget build(BuildContext context) {
    final AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    final ThemeData themeData = Theme.of(context);
    return BlocBuilder<ChangeLanguageBloc, ChangeLanguageState>(
      builder: (context, state) {
        return CustomScaffold(
          isLoginBg: true,
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Column(
                children: [
                  50.hGap,
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      appLocalizations.pleaseSelectLanguage,
                      style: themeData
                          .extension<TextStyleThemeExtension>()!
                          .medium18!
                          .copyWith(
                            color: Colors.black,
                          ),
                    ),
                  ),
                  40.hGap,
                  ValueListenableBuilder(
                    valueListenable: selectedLanguage,
                    builder: (context, value, child) {
                      return SizedBox(
                        width: MediaQuery.of(context).size.width,
                        height: 385.h,
                        child: ListView.separated(
                          itemBuilder: (context, index) {
                            final item = languageList1[index];
                            return GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () {
                                _handleTap(index, context, item);
                                // context.push(Routes.boardingScreen);
                              },
                              child: Row(
                                children: [
                                  Container(
                                    height: 16.h,
                                    width: 16.w,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: value == item
                                            ? themeData
                                                .extension<CustomColors>()!
                                                .orangeColors
                                                .primary!
                                            : const Color(0xff1D1D27),
                                      ),
                                    ),
                                    child: value == item
                                        ? Container(
                                            margin: const EdgeInsets.all(2),
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: themeData
                                                  .extension<CustomColors>()!
                                                  .orangeColors
                                                  .primary!,
                                            ),
                                          )
                                        : null,
                                  ),
                                  8.wGap,
                                  TextWidget(
                                    textContent: item,
                                    tStyle: themeData
                                        .extension<TextStyleThemeExtension>()!
                                        .semiBold14!
                                        .copyWith(color: Colors.black),
                                  ),
                                ],
                              ),
                            );
                          },
                          separatorBuilder: (context, index) {
                            return 34.hGap;
                          },
                          itemCount: languageList1.length,
                        ),
                      );
                    },
                  ),
                  const Spacer(),
                  ValueListenableBuilder(
                      valueListenable: selectedLanguage,
                      builder: (context, value, child) {
                        return CommonElevatedButton(
                            label: appLocalizations.continueText,
                            isDisable: value.isEmpty,
                            onPressed: () {
                              if (value.isNotEmpty) {
                                context.push(Routes.authenticationScreen);
                              }
                            });
                      }),
                  20.hGap,
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
