import 'package:daiv/module/profile/presentation/screens/my_orders.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/constants/routes_name.dart';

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

              ),
            ],
          ),
        );
      },
    );
  }
}
