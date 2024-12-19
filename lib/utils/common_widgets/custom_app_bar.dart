// ignore_for_file: must_be_immutable

import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import 'custom_text_widget.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool leading;
  final List<Widget>? action; // Corrected here
  final bool centerTitle;
  void Function()? onBackPressed;
  final Color? backGroundColor;
  final Widget? leadingWidget;
  final bool isSearchVisible;
  final bool isFavVisible;
  final bool isNotificationVisible;
  final bool? leadingExpand;
  final PreferredSizeWidget? bottom;
  final TextStyle? titleStyle;
  final Brightness? statusBarBrightness;
  final Color? statusBarColor;
  final Brightness? statusBarIconBrightness;

  CustomAppBar({
    super.key,
    required this.title,
    this.leading = true,
    this.action, // Corrected here
    this.onBackPressed,
    this.centerTitle = false,
    this.leadingWidget,
    this.backGroundColor,
    this.isFavVisible = true,
    this.isNotificationVisible = true,
    this.isSearchVisible = true,
    this.leadingExpand = false,
    this.bottom,
    this.titleStyle,
    this.statusBarBrightness,
    this.statusBarColor,
    this.statusBarIconBrightness,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: centerTitle,
      automaticallyImplyLeading: false,
      leading: leadingWidget ??
          (leading
              ? IconButton(
                  onPressed: onBackPressed ??
                      () {
                        context.pop();
                      },
                  icon: const Icon(
                    CupertinoIcons.back,
                    size: 25,
                    color: Colors.black,
                  ),
                )
              : null),
      backgroundColor: backGroundColor ?? Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      leadingWidth: leadingExpand! ? 70 : 50,
      title: TextWidget(
        textContent: title,
        tStyle: titleStyle != null
            ? titleStyle!
            : centerTitle
                ? Theme.of(context)
                    .extension<TextStyleThemeExtension>()!
                    .regular18!
                    .copyWith(color: Colors.black)
                : Theme.of(context)
                    .extension<TextStyleThemeExtension>()!
                    .regular18!
                    .copyWith(color: Colors.black),
      ),
      actions: action, // Corrected here
      systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: statusBarColor ?? Colors.transparent,
          statusBarBrightness: statusBarBrightness ?? Brightness.light,
          statusBarIconBrightness: statusBarIconBrightness ?? Brightness.dark),
      bottom: bottom,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
