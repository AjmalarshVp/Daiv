import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/favourites/presentation/screens/book_seemore_screen.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/constants/assets_path.dart';
import '../../../../utils/constants/routes_name.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class PujariShippingAddressWidget extends StatefulWidget {
  final String redeemText;

  const PujariShippingAddressWidget({Key? key, required this.redeemText})
      : super(key: key);

  @override
  _PujariShippingAddressWidgetState createState() =>
      _PujariShippingAddressWidgetState();
}

class _PujariShippingAddressWidgetState
    extends State<PujariShippingAddressWidget> {
  bool isChecked = false;
  final TextEditingController _usernameController =
      TextEditingController(); // Controller for the username text field

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Puja Location',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                  fontFamily: 'CabinetGrotesk',
                ),
              ),
              14.hGap,
              Container(
                height: 55.h,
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
                    gradient: const LinearGradient(colors: [
                      Color(0xffAE6F29),
                      Color(0xffF2CF66),
                      Color(0xffFFD55D),
                      Color(0xffCD9738),
                    ])
                    // image: DecorationImage(
                    //     image: AssetImage(AssetsPath.goldenButtonBG,),fit: BoxFit.fill),
                    ),
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: Container(
                        width: 20,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      child: GestureDetector(
                        onTap: () {
                          context.push(Routes.ecommAddressLandingScreen);
                          // context.push(Routes.pujariAddAddressScreen);
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              SvgIcons.plus2,
                              height: 16,
                              width: 16,
                              color: Colors.black,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Add Address',
                              style: style.bold16,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              25.hGap,
              Container(
                height: 60.h,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFAE6F29),
                      Color(0xFFF2CF66),
                      Color(0xFFFFEAAE),
                      Color(0xFFCD9738),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.all(1.5),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            AssetsPath.mudrapng,
                            height: 20,
                            width: 20,
                            fit: BoxFit.contain,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            widget.redeemText,
                            style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                                fontFamily: "CabinetGrotesk"),
                          ),
                        ],
                      ),
                      SvgPicture.asset(
                        isChecked
                            ? 'assets/icons/tick_icon.svg'
                            : SvgIcons.checkbox2,
                        height: 24,
                        width: 24,
                        color: Colors.black,
                      ),
                    ],
                  ),
                ),
              ),
              18.hGap,
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      'Add special puja instructions',
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                          fontFamily: "CabinetGrotesk"),
                    ),
                  ),
                ],
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width,
                child: TextField(
                  controller: _usernameController,
                  decoration: InputDecoration(
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.grey.shade500,
                        width: 0.5,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.grey.shade500,
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.grey.shade500,
                        width: 1,
                      ),
                    ),
                    hintText: 'Text',
                    hintStyle: const TextStyle(color: Colors.grey),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ],
      ),
    );
  }
}
