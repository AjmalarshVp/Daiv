import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/module/store/cart/presentation/bloc/cart_bloc.dart';
import 'package:daiv/module/store/cart/presentation/screens/arguments/cart_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CartIcon extends StatelessWidget {
  const CartIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => !AuthService.isLoggedIn
          ? showLoginPromptDialog(context)
          : context.push(Routes.cartScreen,
              extra: CartScreenArgs(context: context)),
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
                    right: 5.w,
                    child: Container(
                      height: 18.h,
                      width: 18.w,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                          shape: BoxShape.circle, color: Color(0xff810000)),
                      child: Text(
                        '${state.data.cartItems.length}',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          fontFamily: "CabinetGrotesk"

                        ),
                      ),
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
