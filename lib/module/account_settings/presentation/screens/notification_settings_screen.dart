import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/astro/presentation/screens/astro_details_screen.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationSettingsScreen> {
  bool isChannelNotificationsEnabled = false;
  bool isReelNotificationsEnabled = false;
  bool isHoroscopeNotificationsEnabled = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    final appLocalization = AppLocalizations.of(context)!;




    return CustomScaffold(
      appBar: CustomAppBar(title: appLocalization.notification   ),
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
                  NotificationWidget(
                    style: style,
                    title: appLocalization.channelNotifications,
                    theme: theme,
                    isEnabled: isChannelNotificationsEnabled,
                    onTap: () {
                      setState(() {
                        isChannelNotificationsEnabled =
                            !isChannelNotificationsEnabled;
                      });
                    },
                    onChanged: (val) {
                      setState(() {
                        isChannelNotificationsEnabled = val;
                      });
                    },
                  ),
                  20.hGap,
                  NotificationWidget(
                    style: style,
                    title: appLocalization.reelNotifications,

                    theme: theme,
                    isEnabled: isReelNotificationsEnabled,
                    onTap: () {
                      setState(() {
                        isReelNotificationsEnabled =
                            !isReelNotificationsEnabled;
                      });
                    },
                    onChanged: (val) {
                      setState(() {
                        isReelNotificationsEnabled = val;
                      });
                    },
                  ),
                  20.hGap,
                  NotificationWidget(
                    style: style,
                    title: appLocalization.horoscope,

                    theme: theme,
                    isEnabled: isHoroscopeNotificationsEnabled,
                    onTap: () {
                      setState(() {
                        isHoroscopeNotificationsEnabled =
                            !isHoroscopeNotificationsEnabled;
                      });
                    },
                    onChanged: (val) {
                      setState(() {
                        isHoroscopeNotificationsEnabled = val;
                      });
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,
    required this.title,
    this.onTap,
    required this.theme,
    required this.style,
    this.isEnabled = false,
    required this.onChanged,
  });
  final String title;
  final VoidCallback? onTap;
  final ThemeData theme;
  final TextStyleThemeExtension style;
  final bool isEnabled;
  final void Function(bool)? onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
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
            Align(
              alignment: Alignment.center,
              child: CupertinoSwitch(
                thumbColor: Colors.white,
                focusColor: theme.primaryColor,
                value: isEnabled,
                activeColor: theme.primaryColor,
                trackColor: const Color(0xFFFFEAAE),
                onChanged: onChanged,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
