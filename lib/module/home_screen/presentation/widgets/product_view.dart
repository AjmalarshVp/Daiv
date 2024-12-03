import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class HomeProductView extends StatefulWidget {
  const HomeProductView({super.key});

  @override
  State<HomeProductView> createState() => _HomeProductViewState();
}

class _HomeProductViewState extends State<HomeProductView> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            child: Row(
              children: [
                Container(
                    width: 25,
                    child: Image.asset(
                      "assets/png/Group 3.png",
                      fit: BoxFit.contain,
                    )),
                10.wGap,
                Text(
                  "Samagr Combos & Kits",
                  style: theme
                      .extension<TextStyleThemeExtension>()
                      ?.medium18!
                      .copyWith(color: Colors.black),
                ),
                const Spacer(),
                Text(
                  "See More",
                  style: theme
                      .extension<TextStyleThemeExtension>()
                      ?.medium13!
                      .copyWith(
                          color: Color(0xff8C5E26),
                          decoration: TextDecoration.underline,
                          decorationColor: Color(0xff8C5E26)),
                ),
              ],
            ),
          ),
        ),
        SizedBox(
          height: 300,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 10,
            itemBuilder: (context, index) => const Padding(
                padding: EdgeInsets.all(6.0), child: ProductCard()),
          ),
        ),
      ],
    );
  }
}

class ProductCard extends StatefulWidget {
  const ProductCard({super.key});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width / 2.2,
      decoration: const BoxDecoration(color: Colors.white60),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.all(0.0),
                  child: Container(
                    height: 170,
                    width: MediaQuery.of(context).size.width / 2.2,
                    decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        image: DecorationImage(
                            image: NetworkImage(
                                "https://cycle.in/cdn/shop/files/LS1.jpg?v=1710827785&width=1280"),
                            fit: BoxFit.contain)),
                  ),
                ),
                Positioned(
                    top: 15,
                    right: 15,
                    child: CustomSvgIcons(icon: SvgIcons.favIcon)),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Text(
              "Kalash Kit",
              style: Theme.of(context)
                  .extension<TextStyleThemeExtension>()
                  ?.bold14!,
            ),
            5.hGap,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomSvgIcons(
                  icon: SvgIcons.starIcon,
                  height: 15,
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
            5.hGap,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "₹800 ",
                  style: Theme.of(context)
                      .extension<TextStyleThemeExtension>()
                      ?.bold16!,
                ),
                Text("₹1600",
                    style: Theme.of(context)
                        .extension<TextStyleThemeExtension>()
                        ?.medium13!
                        .copyWith(
                            decoration: TextDecoration.lineThrough,
                            color: Colors.grey)),
                Text(
                  "50% OFF",
                  style: Theme.of(context)
                      .extension<TextStyleThemeExtension>()
                      ?.bold14!
                      .copyWith(color: Color(0xffCD9738)),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
