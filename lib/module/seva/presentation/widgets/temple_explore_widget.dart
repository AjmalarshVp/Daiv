import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class TempleExploreWidget extends StatelessWidget {
  const TempleExploreWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      shrinkWrap: true,
      itemBuilder: (BuildContext context, int index) {
        return Padding(
          padding: const EdgeInsets.all(10.0),
          child: Container(
            width: size.width / 1.95,
            decoration: BoxDecoration(
                // image: const DecorationImage(
                //   image: AssetImage("assets/png/seva_png.png"),
                // ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF000000).withOpacity(0.14),
                    blurRadius: 3,
                    spreadRadius: 1,
                    offset: const Offset(0, 5),
                  ),
                ],
                color: Colors.white,
                borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                            right: 10, left: 1, top: 10, bottom: 10),
                        child: Image.asset(
                          "assets/png/exlore_temple.png",
                          fit: BoxFit.fill,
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
                  Padding(
                    padding: const EdgeInsets.only(left: 0),
                    child: Text(
                      "Shri Ram Mandir",
                      style: Theme.of(context)
                          .extension<TextStyleThemeExtension>()
                          ?.bold14!,
                    ),
                  ),
                  5.hGap,
                  Row(
                    // mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(
                        "Lord Ram",
                        style: Theme.of(context)
                            .extension<TextStyleThemeExtension>()
                            ?.bold14!,
                      ),
                      5.wGap,
                      CustomSvgIcons(
                        icon: SvgIcons.starIcon,
                        height: 15,
                      ),
                      5.wGap,
                      Text(
                        "4.9",
                        style: Theme.of(context)
                            .extension<TextStyleThemeExtension>()
                            ?.greyRegular10!
                            .copyWith(fontSize: 14),
                      ),
                      Text(
                        " Ratings",
                        style: Theme.of(context)
                            .extension<TextStyleThemeExtension>()
                            ?.greyRegular10!
                            .copyWith(fontSize: 14),
                      ),
                    ],
                  ),
                  5.hGap,
                  Row(
                    children: [
                      CustomSvgIcons(icon: SvgIcons.locationIcon),
                      5.wGap,
                      Text("Varanasi",
                          style: Theme.of(context)
                              .extension<TextStyleThemeExtension>()
                              ?.medium13!
                              .copyWith(color: Colors.black)),
                    ],
                  )
                ],
              ),
            ),

            // Column(
            //   children: [
            //     Container(
            //       child: Image.asset("assets/png/exlore_temple.png"),
            //     ),
            //     Text("")
            //   ],
            // ),
          ),
        );
      },
    );
  }
}
