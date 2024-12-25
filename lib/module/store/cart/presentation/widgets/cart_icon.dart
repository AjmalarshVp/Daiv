import 'package:daiv/config/ui_themes/style/custom_colors.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/store/cart/presentation/bloc/cart_bloc.dart';
import 'package:daiv/module/store/cart/presentation/screens/arguments/cart_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CartIcon extends StatelessWidget {
  const CartIcon({super.key});

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);

    return GestureDetector(
      onTap: () {
        context.push(Routes.cartScreen,
            extra: CartScreenArgs(context: context));
      },
      child: SizedBox(
        height: 32.h,
        width: 32.w,
        child: Stack(
          alignment: Alignment.centerLeft,
          children: [
            CustomSvgIcons(
              icon: SvgIcons.cart_icon,
            ),
            BlocBuilder<CartBloc, CartState>(
              buildWhen: (previous, current) {
                return current is Cart;
              },
              builder: (context, state) {
                if (state is Cart && state.data.cartItems.isNotEmpty) {
                  return Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      height: 20.h,
                      width: 20.w,
                      decoration: BoxDecoration(
                        color: themeData
                            .extension<CustomColors>()!
                            .redColors
                            .secondColor!,
                        borderRadius: const BorderRadius.all(
                          Radius.circular(9),
                        ),
                      ),
                      child: TextWidget(
                          textContent: '${state.data.cartItems.length}',
                          tStyle: themeData
                              .extension<TextStyleThemeExtension>()!
                              .regular12!),
                    ),
                  );
                }
                return const SizedBox();
              },
            ),
          ],
        ),
      ),
    );
  }
}
