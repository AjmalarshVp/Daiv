// ignore_for_file: must_be_immutable

import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/module/notification_all/domain/notification_repo_impl.dart';
import 'package:daiv/module/notification_all/presentation/bloc/notification_bloc.dart';
import 'package:daiv/module/store/cart/domain/repositories/cart_api_impl.dart';
import 'package:daiv/module/store/cart/presentation/bloc/cart_bloc.dart';
import 'package:daiv/module/store/cart/presentation/widgets/cart_icon.dart';
import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'custom_svg_icons.dart';
import 'custom_text_widget.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool leading;
  final List<Widget>? action; // Corrected here
  final List<Widget>? addNewAction; // Corrected here
  final bool centerTitle;
  void Function()? onBackPressed;
  final Color? backGroundColor;
  final Widget? leadingWidget;
  final double? leadingWidth;
  final PreferredSizeWidget? bottom;
  final TextStyle? titleStyle;
  final Brightness? statusBarBrightness;
  final Color? statusBarColor;
  final Brightness? statusBarIconBrightness;
  final bool searchIcon;
  final bool notificationIcon;
  final bool favIcon;
  final bool cartIcon;
  final Widget? titleWidget;
 
  CustomAppBar({
    super.key,
    required this.title,
    this.leading = true,
    this.searchIcon = false,
    this.notificationIcon = false,
    this.cartIcon = false,
    this.favIcon = false,
    this.action, // Corrected here
    this.addNewAction, // Corrected here
    this.onBackPressed,
    this.centerTitle = false,
    this.leadingWidget,
    this.backGroundColor,
    this.leadingWidth,
    this.bottom,
    this.titleStyle,
    this.statusBarBrightness,
    this.statusBarColor,
    this.statusBarIconBrightness,
    this.titleWidget,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: centerTitle,
      automaticallyImplyLeading: false,
      leading: leadingWidget ??
          (leading
              ? Padding(
                  padding: const EdgeInsets.only(left: 5),
                  child: IconButton(
                    onPressed: onBackPressed ??
                        () {
                          context.pop();
                        },
                    icon: const Icon(
                      CupertinoIcons.back,
                      size: 25,
                      color: Colors.black,
                    ),
                  ),
                )
              : null),
      backgroundColor: backGroundColor ?? Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      leadingWidth: leadingWidth ?? 27,
      title: titleWidget ??
          TextWidget(
            textContent: title,
            tStyle: titleStyle != null
                ? titleStyle!
                : centerTitle
                    ? Theme.of(context)
                        .extension<TextStyleThemeExtension>()!
                        .medium15!
                        .copyWith(color: Colors.black)
                    : Theme.of(context)
                        .extension<TextStyleThemeExtension>()!
                        .medium15!
                        .copyWith(
                          color: Colors.black,
                fontWeight: FontWeight.w700
                        ),
          ),
      actions: action ??
          [
            if (searchIcon)
              Row(
                children: [
                  15.wGap,
                  CustomSvgIcons(
                    icon: SvgIcons.searchIcon,
                    onTap: !AuthService.isLoggedIn
                        ? () => showLoginPromptDialog(context)
                        : () => context.push(Routes.globalSearchScreen),
                  ),
                ],
              ),
            if (notificationIcon)
              Row(
                children: [
                  15.wGap,
                  BlocProvider(
                    create: (context) =>
                        NotificationBloc(NotificationRepoImpl())
                          ..add(GetNotification(type: '')),
                    child: BlocBuilder<NotificationBloc, NotificationState>(
                      builder: (context, state) {
                        if (state is AllNotificationState) {
                          return CustomSvgIcons(
                            icon: (state.data.today.isEmpty)
                                ? SvgIcons.notificationIcon
                                : SvgIcons.notificationdot,
                            onTap: () => !AuthService.isLoggedIn
                                ? showLoginPromptDialog(context)
                                : context.push(Routes.notificationAllPage),
                          );
                        } else {
                          return CustomSvgIcons(
                            icon: SvgIcons.notificationIcon,
                            onTap: () => !AuthService.isLoggedIn
                                ? showLoginPromptDialog(context)
                                : context.push(Routes.notificationAllPage),
                          );
                        }
                      },
                    ),
                  ),
                ],
              ),
            if (favIcon)
              Row(
                children: [
                  15.wGap,
                  CustomSvgIcons(
                    icon: SvgIcons.heart,
                    onTap: () => !AuthService.isLoggedIn
                        ? showLoginPromptDialog(context)
                        : context.push(Routes.savedItemsScreen),
                  ),
                ],
              ),
            if (cartIcon)
              Row(
                children: [
                  15.wGap,
                  BlocProvider(
                    create: (BuildContext context) =>
                        CartBloc(cartApi: CartApiImpl())..add(GetCart()),
                    child: const CartIcon(),
                  ),
                ],
              ),
            ...?addNewAction,
            15.wGap,
          ],
      // Corrected here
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
