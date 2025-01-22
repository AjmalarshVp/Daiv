import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class SevaCard extends StatelessWidget {
  const SevaCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextWidget(
              textContent: 'Ganesha Temples (Seva, Donation & Prasadam)',
              tStyle: style.bold14!,



            ),
            // TextWidget(
            //   textContent: 'See More',
            //   tStyle: style.medium14!.copyWith(
            //     color: const Color(0xff8C5E26),
            //     decoration: TextDecoration.underline,
            //     decorationColor: const Color(0xff8C5E26),
            //   ),
            // ),
          ],
        ),
        12.hGap,
        SizedBox(
          height: 298.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.only(right: 7.w),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.white,
                ),
                width: 282.w,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 190.h,
                      width: 250.w,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: const DecorationImage(
                          image: AssetImage(
                            AssetsPath.domeImg2,
                          ),
                          fit: BoxFit.fill,
                        ),
                      ),
                      alignment: Alignment.topRight,
                      child: CustomSvgIcons(
                        icon: SvgIcons.heartIcon,
                      ),
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextWidget(
                              textContent: 'Shri Ram Mandir',
                              maxLines: 1,
                              overFlow: TextOverflow.ellipsis,
                              tStyle: style.bold14!,
                            ),
                            TextWidget(
                              textContent: 'Ganesha',
                              maxLines: 1,
                              overFlow: TextOverflow.ellipsis,
                              tStyle: style.regular12!.copyWith(
                                color: const Color(0xff67687C),
                              ),
                            ),
                            Row(
                              children: [
                                CustomSvgIcons(
                                    height: 15.h, icon: SvgIcons.locationIcon),
                                5.wGap,
                                TextWidget(
                                  textContent: 'Maharashtra',
                                  maxLines: 1,
                                  overFlow: TextOverflow.ellipsis,
                                  tStyle: style.regular12!.copyWith(
                                    color: const Color(0xff67687C),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        CustomSvgIcons(
                          icon: SvgIcons.rightArrowIcon,
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        )
      ],
    );
  }
}
