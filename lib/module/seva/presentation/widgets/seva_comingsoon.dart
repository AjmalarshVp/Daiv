import 'package:daiv/module/account_settings/presentation/screens/account_settings_screen.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';

class SevaComingsoon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Container(
          width: double.infinity,
          // height: MediaQuery.of(context).size.height * 0.5,
          height: 430.h,
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius:  BorderRadius.circular(12),
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFAE6F29),
                      Color(0xFFF2CF66),
                      Color(0xFFFFEAAE),
                      Color(0xFFCD9738),
                    ],

                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.all(1),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:  BorderRadius.circular(12)
                ),
                child: Column(
                  children: [
                    Container(
                      height: 70.h,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(AssetsPath.flower),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                     Padding(
                      padding: EdgeInsets.symmetric(vertical: 8.0),
                      child: Container(
                        height: 29.h,
                        width: 167.w,
                        decoration: BoxDecoration(
                          color: Color(0xff181822),
                          borderRadius: BorderRadius.circular(3.58)
                        ),
                        child: Center(
                          child: ShaderMask(
                            shaderCallback: (bounds) => const LinearGradient(
                              colors: [
                                Color(0xFFAE6F29),
                                Color(0xFFF2CF66),
                                Color(0xFFFFEAAE),
                                Color(0xFFCD9738),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ).createShader(bounds),
                            blendMode: BlendMode.srcIn,

                            child: TextWidget(
                                textContent: 'Coming Soon',
                                tStyle: style.regular12! ),
                          ),
                        ),
                      ),
                     ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildIconCard(style,AssetsPath.seva, 'Seva'),
                          _buildIconCard(style,AssetsPath.prasad, 'Prasad'),
                          _buildIconCard(style,AssetsPath.donation, 'Donation'),
                          _buildIconCard(style,AssetsPath.state, 'State'),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextWidget(textContent: '"Our Seva section is launching soon! Prepare for personalized spiritual services and doorstep delivery of blessings."',
                          tStyle: style.bold10!.copyWith(
                            color: Color(0xff020101),
                          )),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildDeityCard(style,AssetsPath.godlakshmi, 'Lakshmi'),
                          _buildDeityCard(style,AssetsPath.godGanesha, 'Ganesh'),
                          _buildDeityCard(style,AssetsPath.godVishnu, 'Vishnu'),
                          _buildDeityCard(style,AssetsPath.godShiva, 'Shiva'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIconCard(TextStyleThemeExtension style,String imagePath, String title) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              width: 67.w,
              height: 75.w,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFFAE6F29),
                    Color(0xFFF2CF66),
                    Color(0xFFFFEAAE),
                    Color(0xFFCD9738),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            Positioned.fill(
              child: Container(
                margin: EdgeInsets.all(1),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Center(
                  child: SizedBox(
                    height: 39.h,
                      width: 37.w,
                      child: Image.asset(imagePath)),
                ),
              ),
            ),
          ],
        ),
       4.hGap,
        TextWidget(
          textContent: title,
          tStyle: style.bold10!,
        ),
      ],
    );
  }


  Widget _buildDeityCard(TextStyleThemeExtension style,String imagePath, String name) {
    return Column(
      children: [
        Container(
          width: 60.w,
          height: 60.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            image: DecorationImage(
              image: AssetImage(imagePath),
              fit: BoxFit.cover,
            ),
          ),
        ),
        4.hGap,
        TextWidget(
          textContent: name,
          tStyle: style.bold10!,
        ),
      ],
    );
  }
}
