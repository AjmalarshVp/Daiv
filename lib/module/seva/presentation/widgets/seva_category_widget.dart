import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/authentication/presentation/screens/authentication_screen.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class SevaCategoryWidget extends StatelessWidget {
  const SevaCategoryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> data = [
      {
        "image": "assets/png/seva_png.png",
        "name": "Seva",
      },
      {
        "image": "assets/png/ladu.png",
        "name": "Prasad",
      },
      {
        "image": "assets/png/donation.png",
        "name": "Donation",
      },
      {
        "image": "assets/png/state.png",
        "name": "State",
      },
    ];
    final size = MediaQuery.of(context).size;

    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: 4,
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Container(
              height: size.height * 0.12,
              width: size.width / 4 - 15,
              decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(data[index]["image"]!),
                  ),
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
            ),
            10.hGap,
            Text(
              data[index]["name"]!,
              style: Theme.of(context)
                  .extension<TextStyleThemeExtension>()
                  ?.medium20!
                  .copyWith(color: Colors.black, fontSize: 17),
            ),
          ],
        ),
      ),
    );
  }
}

class CommonSeeMoreListTile extends StatelessWidget {
  final String txt;
  final bool? isSeeMore;

  const CommonSeeMoreListTile(
      {super.key, required this.txt, this.isSeeMore = false});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Container(
            width: 25,
            child: Image.asset(
              "assets/png/Group 3.png",
              fit: BoxFit.contain,
            )),
        10.wGap,
        Text(
          txt,
          style: theme
              .extension<TextStyleThemeExtension>()
              ?.medium18!
              .copyWith(color: Colors.black),
        ),
        const Spacer(),
        if (isSeeMore!)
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
    );
  }
}
