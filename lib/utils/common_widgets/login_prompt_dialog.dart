import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

void showLoginPromptDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.transparent.withOpacity(0.8), // Darker background

    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.transparent,
        child: _LoginPromptContent(),
      );
    },
  );
}

class _LoginPromptContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Container(
      height: 420.h,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
            image: AssetImage(AssetsPath.dialogeBg), fit: BoxFit.fill),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10)],
      ),
      child: Stack(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              6.hGap,
              Image.asset(
                AssetsPath.daivLogo,
                height: 100.h,
                fit: BoxFit.fill,
              ),
              20.hGap,
              Text(
                appLocalization.loginDialogText1,
                textAlign: TextAlign.center,
                style: theme
                    .extension<TextStyleThemeExtension>()!
                    .bold16!
                    .copyWith(color: Colors.black),
              ),
              6.hGap,
              Text(
                appLocalization.loginDialogText2,
                textAlign: TextAlign.center,
                style: theme
                    .extension<TextStyleThemeExtension>()!
                    .regular11!
                    .copyWith(color: Colors.black),
              ),
              30.hGap,
              CommonElevatedButton(
                label: appLocalization.loginNow,
                height: 50,
                onPressed: () {
                  context.push(Routes.authenticationScreen);
                },
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: () => context.pop(),
                child: Text(
                  appLocalization.doItLater,
                  style: theme
                      .extension<TextStyleThemeExtension>()!
                      .bold14!
                      .copyWith(color: const Color(0xff8C5E26)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
