import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/astro/presentation/screens/astro_details_screen.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class AccountSettingsScreen extends StatelessWidget {
  const AccountSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    final appLocalization = AppLocalizations.of(context)!;

    return CustomScaffold(
      appBar: CustomAppBar(

          title: appLocalization.accountSettings,),


      body: SafeArea(
        child: Stack(
          children: [
            // Image.asset(
            //   AssetsPath.signUpCover,
            //   fit: BoxFit.cover,
            //   width: double.maxFinite,
            //   height: size.height,
            // ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  // SettingWidget(
                  //   theme: theme,
                  //   style: style,
                  //   onTap: () {
                  //     context.push(Routes.notificationSettingsScreen);
                  //   },
                  //   title: 'Notifications',
                  // ),
                  // 20.hGap,
                  // SettingWidget(
                  //   theme: theme,
                  //   style: style,
                  //   onTap: () {
                  //     context.push(Routes.ecommAddressLandingScreen);
                  //   },
                  //   title: appLocalization.accountSettings,
                  // ),
                  20.hGap,
                  SettingWidget(
                    theme: theme,
                    style: style,
                    onTap: () {
                      context.push(Routes.deleteAccLandingScreen);
                    },
                    title:  appLocalization.deleteAccount,
                  ),
                  20.hGap,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SettingWidget extends StatelessWidget {
  const SettingWidget({
    super.key,
    required this.theme,
    required this.style,
    required this.title,
    required this.onTap,
  });

  final ThemeData theme;
  final TextStyleThemeExtension style;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(12),
        width: double.maxFinite,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: Colors.white,
          border: Border.all(
            color: theme.disabledColor,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: style.medium14,
            ),
            const Icon(CupertinoIcons.forward),
          ],
        ),
      ),
    );
  }
}
