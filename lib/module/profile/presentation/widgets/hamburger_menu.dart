import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/constants/routes_name.dart';
import 'logout_dailog.dart';

class HamburgerMenu {
  static void show(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    // final buttonData1 = [
    //   {'label': 'Saved', 'icon': SvgIcons.heart},
    //
    //   // {'label': 'My Orders', 'icon': SvgIcons.myorders},
    //   {'label': 'Temple Community', 'icon': SvgIcons.languages},
    //   // {'label': 'Coupons', 'icon': SvgIcons.coupons},
    //   {'label': 'Languages', 'icon': SvgIcons.languageIcon},
    //   {'label': 'Account Setting', 'icon': SvgIcons.setting},
    //   // {'label': 'My Donations', 'icon': SvgIcons.donations},
    //   {'label': 'Help Centre', 'icon': SvgIcons.help},
    // ];
    //
    // final buttonData2 = [
    //   {'label': 'Terms & Conditions'},
    //   {'label': 'Privacy Policy'},
    //   {'label': 'Logout'},
    // ];
    final buttonData1 = [
      {'label': appLocalization.myOrder, 'icon': SvgIcons.myorders},
      {'label': appLocalization.myDonations, 'icon': SvgIcons.donations},
      {'label': appLocalization.saved, 'icon': SvgIcons.heart},
      {'label': appLocalization.communityChannels, 'icon': SvgIcons.languages},
      {'label': appLocalization.languages, 'icon': SvgIcons.languageIcon},
      {'label': appLocalization.accountSettings, 'icon': SvgIcons.setting},
      {'label': appLocalization.helpCentre, 'icon': SvgIcons.help},
    ];

    final buttonData2 = [
      {'label': appLocalization.termsConditions},
      {'label': appLocalization.privacyPolicy},
      {'label': appLocalization.logout},
    ];

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    void handleButtonPress(String label) {
      if (label == appLocalization.saved) {
        context.push(Routes.savedItemsScreen);
      } else if (label == appLocalization.myOrder) {
        context.push(Routes.myOrdersScreen);
      } else if (label == appLocalization.communityChannels) {
        context.push(Routes.communityLandingPage);
      } else if (label == appLocalization.languages) {
        // context.pop();
        context.push(Routes.languageSelectionScreen);
      } else if (label == appLocalization.accountSettings) {
        context.push(Routes.accountSettingsScreen);
      } else if (label == appLocalization.myDonations) {
        context.push(Routes.donationCertificateScreen);
      } else if (label == appLocalization.helpCentre) {
        context.push(Routes.helpCenterScreen);
      } else if (label == appLocalization.termsConditions) {
        context.push(Routes.termsAndCondition);
        // break;
      } else if (label == appLocalization.privacyPolicy) {
        context.push(Routes.privacyPolicy);
        // break;
      } else if (label == appLocalization.logout) {
        context.pop();
        LogoutDailogWidget.show(context); // Show the logout confirmation dialog
        // break;
      } else {
        print("No action defined for $label");
      }
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.only(right: 15, top: 15),
                  child: CustomSvgIcons(
                    onTap: () {
                      context.pop();
                    },
                    icon: SvgIcons.closeIcon,
                    size: 20,
                    width: 10,
                    height: 15,
                  ),
                ),
              ),
              5.hGap,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: buttonData1.map((button) {
                  return TextButton.icon(
                    icon: CustomSvgIcons(
                      icon: button['icon'] as String,
                      height: 20,
                      width: 20,
                    ),
                    label: Text(
                      button['label'] ?? '',
                      style: style.bold14!.copyWith(
                        color: Colors.black,
                      ),
                    ),
                    onPressed: () => handleButtonPress(button['label']!),
                    style: TextButton.styleFrom(
                      alignment: Alignment.centerLeft,
                    ),
                  );
                }).toList(),
              ),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 1,
                      color: Colors.grey.withOpacity(0.5),
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: buttonData2.map((button) {
                  return TextButton(
                    onPressed: () => handleButtonPress(button['label']!),
                    style: TextButton.styleFrom(
                      alignment: Alignment.centerLeft,
                    ),
                    child: Text(
                      button['label']!,
                      style: style.bold14!.copyWith(
                        color: Colors.black,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        );
      },
    );
  }
}
