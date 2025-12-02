import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/store/address/domain/address_repo_impl.dart'
    show AddressRepoImpl;
import 'package:daiv/module/store/address/presentation/bloc/address_bloc.dart'
    show
        AddressBloc,
        AddressDeletedState,
        AddressState,
        GetAllAddress,
        ShippingAddressState;
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart'
    show TextWidget;
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class ShippingAddressScreen extends StatefulWidget {
  final String redeemText;
  final void Function(String addressId)? onAddressFetched;

  const ShippingAddressScreen({
    super.key,
    required this.redeemText,
    this.onAddressFetched,
  });

  @override
  State<ShippingAddressScreen> createState() => _ShippingAddressScreenState();
}

class _ShippingAddressScreenState extends State<ShippingAddressScreen> {
  late AddressBloc _bloc;

  @override
  void initState() {
    _bloc = AddressBloc(addressRepo: AddressRepoImpl())..add(GetAllAddress());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    return BlocProvider(
      create: (context) => _bloc,
      child: BlocListener<AddressBloc, AddressState>(
        listener: (context, state) {
          if (state is AddressDeletedState) {
            context.read<AddressBloc>().add(GetAllAddress());
          }
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 16.w),
              child: const Text(
                'Shipping Address',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                  fontFamily: 'CabinetGrotesk',
                ),
              ),
            ),
            8.hGap,
            BlocBuilder<AddressBloc, AddressState>(
              builder: (context, state) {
                if (state is ShippingAddressState) {
                  if (state.addresses.addresses.isNotEmpty) {
                    final defaultAddress = state.addresses.addresses.firstWhere(
                      (e) => e.isDefault == true,
                      orElse: () => state.addresses.addresses.first,
                    );
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      widget.onAddressFetched
                          ?.call(defaultAddress.addressId.toString());
                    });

                    return Padding(
                      padding:  EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              color:  Colors.transparent,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            // padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextWidget(
                                  textContent:
                                      '${defaultAddress.addressLine1}, ${defaultAddress.addressLine2}, ${defaultAddress.city}, ${defaultAddress.state} - ${defaultAddress.pinCode}',
                                  tStyle: style.medium14Black!.copyWith(
                                    color: Colors.black,
                                    height: 1.5,
                                  ),
                                  tAlign: TextAlign.start,
                                ),
                                5.hGap,
                                if (defaultAddress.phoneNumber.isNotEmpty)
                                  TextWidget(
                                    textContent:
                                        'Contact - ${defaultAddress.phoneNumber}',
                                    tStyle: style.medium14!
                                        .copyWith(color: Colors.black),
                                  ),
                              ],
                            ),
                          ),
                          8.hGap,
                          Align(
                            alignment: Alignment.centerRight,
                            child: GestureDetector(
                              onTap: () async {
                                final result = await context
                                    .push(Routes.ecommAddressLandingScreen);
                                if (result == true) {
                                  context
                                      .read<AddressBloc>()
                                      .add(GetAllAddress());
                                }
                              },
                              child: const Text(
                                "Change Address",
                                style: TextStyle(
                                  color: Color(0xffA06329),
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  decoration: TextDecoration.underline,
                                  fontFamily: 'CabinetGrotesk',
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  } else {
                    return _buildAddAddressButton(style, context);
                  }
                }

                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: CircularProgressIndicator()),
                );
              },
            ),
            15.hGap,
          ],
        ),
      ),
    );
  }

  Widget _buildAddAddressButton(
      TextStyleThemeExtension style, BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final result = await context.push(Routes.ecommAddressLandingScreen);
        if (result == true) {
          context.read<AddressBloc>().add(GetAllAddress());
        }
      },
      child: Padding(
        padding: EdgeInsets.only(left: 10.w, right: 10.w, bottom: 15.w),
        child: Container(
          height: 60.h,
          decoration: BoxDecoration(
            color: const Color(0xFFFFFFFF),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(2, 2),
              ),
            ],
            borderRadius: BorderRadius.circular(8),
            gradient: const LinearGradient(
              colors: [
                Color(0xffAE6F29),
                Color(0xffF2CF66),
                Color(0xffFFD55D),
                Color(0xffCD9738),
              ],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 0.w),
                  child: SvgPicture.asset(
                    SvgIcons.plus2,
                    height: 13,
                    width: 13,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'Add Address',
                  style: style.bold14,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}