import 'package:daiv/module/profile/presentation/screens/my_orders.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/constants/routes_name.dart';
import 'logout_dailog.dart';

class HamburgerMenu {
  static void show(BuildContext context) {
    final buttonData1 = [
      {'label': 'My Orders', 'icon': SvgIcons.myorders},
      {'label': 'Community Channel', 'icon': SvgIcons.languages},
      {'label': 'Coupons', 'icon': SvgIcons.coupons},
      {'label': 'Languages', 'icon': SvgIcons.languages},
      {'label': 'Account Setting', 'icon': SvgIcons.setting},
      {'label': 'Donations', 'icon': SvgIcons.donations},
      {'label': 'Help Centre', 'icon': SvgIcons.help},
    ];

    final buttonData2 = [
      {'label': 'Terms & Conditions'},
      {'label': 'Privacy Policy'},
      {'label': 'Logout'},
    ];

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    void handleButtonPress(String label) {
      switch (label) {
        case 'My Orders':


          context.go(Routes.myOrdersScreen);


          break;
        case 'Community Channel':
          break;
        case 'Coupons':
          break;
        case 'Languages':
          break;
        case 'Account Setting':
          break;
        case 'Donations':
          break;
        case 'Help Centre':
          break;
        case 'Terms & Conditions':
          break;
        case 'Privacy Policy':
          context.go(Routes.termsAndCondition);

          break;
        case 'Logout':
          LogoutDailogWidget();

          Navigator.of(context).pop();

          print("close dilog");


          break;
        default:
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
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: CustomSvgIcons(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  icon: SvgIcons.closeIcon,
                ),
              ),
              const SizedBox(height: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: buttonData1.map((button) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: TextButton.icon(
                      icon: CustomSvgIcons(
                        icon: button['icon'] as String,
                        height: 30,
                        width: 30,
                      ),
                      label: Text(
                        button['label']! as String,
                        style: style.bold18!.copyWith(
                          color: Colors.black,
                        ),
                      ),
                      onPressed: () => handleButtonPress(button['label']!),
                      style: TextButton.styleFrom(
                        alignment: Alignment.centerLeft,
                      ),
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
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: TextButton(
                      onPressed: () => handleButtonPress(button['label']!),
                      style: TextButton.styleFrom(
                        alignment: Alignment.centerLeft,
                      ),
                      child: Text(
                        button['label']!,
                        style: style.bold18!.copyWith(
                          color: Colors.black,
                        ),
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
