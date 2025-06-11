import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_button.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';
import '../../../../utils/constants/routes_name.dart';
import 'hamburger_menu.dart';

class LogoutDailogWidget {
  static void show(BuildContext context) {

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        final appLocalization = AppLocalizations.of(context)!;

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextWidget(
                textContent: appLocalization.areYouSureLogout,
                tAlign: TextAlign.center,
                tStyle: style.bold16!.copyWith(
                  color: Colors.black,
                  // White text for 'Follow', black for 'Remove'
                ),
              ),
              20.hGap,
              CommonElevatedButton(
                label: appLocalization.logout,
                onPressed: () async {
                  final SecureStorage prefs = SecureStorage();

                  context.pop();

                  context.go(Routes.splashLanguageScreen);
                  AuthService.setLoginStatus(true);
                  await prefs.deleteAll();
                },
                labelTStyle: style.bold16?.copyWith(
                  color: Colors.white,
                ),
              ),
              20.hGap,
              CommonElevatedButton(
                bgColor: Colors.white,
                onPressed: () {
                  context.pop(context);
                },
                label: appLocalization.cancel,
                shadow: true,
                textColor: Colors.black,
                labelTStyle: style.bold16?.copyWith(),
              ),
            ],
          ),
        );
      },
    );
  }
}
