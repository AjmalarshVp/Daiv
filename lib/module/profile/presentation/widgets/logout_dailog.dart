import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/module/profile/presentation/screens/my_orders.dart';
import 'package:daiv/utils/constants/enums.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_button.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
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
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextWidget(
                textContent: "Are you sure you want to  Logout?",
                tAlign: TextAlign.center,
                tStyle: style.bold16!.copyWith(
                  color: Colors.black,
                  // White text for 'Follow', black for 'Remove'
                ),
              ),
              20.hGap,
              CommonElevatedButton(
                label: 'Log Out',
                onPressed: () async {
                  final SecureStorage prefs = SecureStorage();

                  await prefs.deleteAll();
                  context.pop();

                  context.go(Routes.authenticationScreen);
                },
                labelTStyle: style.bold16?.copyWith(
                  color: Colors.white,
                ),
              ),

              20.hGap,
              CommonElevatedButton(
                bgColor: Colors.white,
                onPressed: () {
                  context.pop();

                  HamburgerMenu.show(context);
                },
                label: 'Cancel',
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
