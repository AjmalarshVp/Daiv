import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

void showLoginPromptDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.transparent.withOpacity(0.7),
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

void bookPujaPaymentSucess(BuildContext context, String amount) {
  showDialog(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.transparent.withOpacity(0.7),
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.transparent,
        child: _LoginPromptContent2(
          amount: amount,
        ),
      );
    },
  );
}

class _LoginPromptContent2 extends StatelessWidget {
  final String amount;

  _LoginPromptContent2({required this.amount});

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
                "Payment successful",
                textAlign: TextAlign.center,
                style: theme
                    .extension<TextStyleThemeExtension>()!
                    .bold16!
                    .copyWith(color: Colors.black),
              ),
              6.hGap,
              Text(
                amount,
                textAlign: TextAlign.center,
                style: theme
                    .extension<TextStyleThemeExtension>()!
                    .bold16!
                    .copyWith(color: Colors.black),
              ),
              Text(
                "Join Daiv Community Channel And Get Blessed",
                textAlign: TextAlign.center,
                style: theme
                    .extension<TextStyleThemeExtension>()!
                    .bold16!
                    .copyWith(color: Colors.black),
              ),
              30.hGap,
              CommonElevatedButton(
                label: "Join",
                height: 50,
                onPressed: () async {
                  // context.pop();
                  // context.pop();
                  // context.pop();
                  final Uri url = Uri.parse(
                      'https://api.whatsapp.com/send?phone=918951264763');

                  if (!await launchUrl(url)) {
                    throw Exception('Could not launch $url');
                  }
                },
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: () {
                  context.pop();
                  context.pop();
                  context.pop();
                },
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
