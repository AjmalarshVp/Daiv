import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class PurohitCard extends StatelessWidget {
  const PurohitCard({super.key});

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
              textContent: 'Purohit',
              tStyle: style.bold16!,
            ),
            TextWidget(
              textContent: 'See More',
              tStyle: style.medium14!.copyWith(
                color: const Color(0xff8C5E26),
                decoration: TextDecoration.underline,
                decorationColor: const Color(0xff8C5E26),
              ),
            ),
          ],
        ),
        12.hGap,
        SizedBox(
          height: 266.h,
          child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 10,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: theme
                          .extension<CustomCardTheme>()!
                          .outLineDisableBorderGradient,
                    ),
                    child: Container(
                      height: 266.h,
                      width: MediaQuery.of(context).size.width / 2.2,
                      margin: const EdgeInsets.all(2),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 100.h,
                            width: 108.w,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10)),
                              image: DecorationImage(
                                  image: AssetImage('assets/png/artist_1.png'),
                                  fit: BoxFit.contain),
                            ),
                            alignment: Alignment.topRight,
                            child: CustomSvgIcons(icon: SvgIcons.favIcon),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          Text(
                            "Ramkishan Ji",
                            style: Theme.of(context)
                                .extension<TextStyleThemeExtension>()
                                ?.bold14!,
                          ),
                          5.hGap,
                          TextWidget(
                            textContent: 'Experience: 8 Years',
                            tStyle: style.regular10!.copyWith(
                              color: Colors.black,
                            ),
                          ),
                          5.hGap,
                          TextWidget(
                            textContent: 'Brahmin',
                            tStyle: style.medium14!.copyWith(
                              color: Colors.black,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CustomSvgIcons(
                                icon: SvgIcons.starIcon,
                                height: 15.h,
                              ),
                              Text(
                                "4.9",
                                style: Theme.of(context)
                                    .extension<TextStyleThemeExtension>()
                                    ?.greyRegular10!
                                    .copyWith(fontSize: 14),
                              ),
                              Text(
                                "(1205) Ratings",
                                style: Theme.of(context)
                                    .extension<TextStyleThemeExtension>()
                                    ?.greyRegular10!
                                    .copyWith(fontSize: 14),
                              ),
                            ],
                          ),
                          const Spacer(),
                          TextWidget(
                            textContent: 'See more',
                            tStyle: style.medium14!.copyWith(
                              color: const Color(0xffA06329),
                              decoration: TextDecoration.underline,
                              decorationColor: const Color(0xffA06329),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
        ),
      ],
    );
  }
}
