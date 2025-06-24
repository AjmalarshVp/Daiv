import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:go_router/go_router.dart';

// class SevaCategoryWidget extends StatelessWidget {
//   const SevaCategoryWidget({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     List<Map<String, String>> data = [
//       {
//         "image": "assets/png/seva_png.png",
//         "name": "Seva",
//       },
//       {
//         "image": "assets/png/ladu.png",
//         "name": "Prasad",
//       },
//       {
//         "image": "assets/png/donation.png",
//         "name": "Donation",
//       },
//       {
//         "image": "assets/png/state.png",
//         "name": "State",
//       },
//     ];
//     final size = MediaQuery.of(context).size;
//
//     return ListView.builder(
//       scrollDirection: Axis.horizontal,
//       itemCount: 4,
//       itemBuilder: (context, index) => Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Column(
//           children: [
//             Container(
//               height: size.height * 0.12,
//               width: size.width / 4 - 15,
//               decoration: BoxDecoration(
//                   image: DecorationImage(
//                     image: AssetImage(data[index]["image"]!),
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: const Color(0xFF000000).withOpacity(0.14),
//                       blurRadius: 3,
//                       spreadRadius: 1,
//                       offset: const Offset(0, 5),
//                     ),
//                   ],
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(12)),
//             ),
//             10.hGap,
//             Text(
//               data[index]["name"]!,
//               style: Theme.of(context)
//                   .extension<TextStyleThemeExtension>()
//                   ?.medium20!
//                   .copyWith(color: Colors.black, fontSize: 17),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

class SevaCategoryWidget extends StatelessWidget {
  SevaCategoryWidget({super.key});

  final List<Map<String, String>> data = [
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

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Image.asset(AssetsPath.Group3),
              Text(
                'Fullfill Wishes',
                style: Theme.of(context)
                    .extension<TextStyleThemeExtension>()!
                    .bold14,
              ),
            ],
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildCategoryItem(
              context,
              size,
              data[0]["image"]!,
              data[0]["name"]!,
              () {
                context.push(Routes.sevaListScreen);
              },
            ),
            _buildCategoryItem(
              context,
              size,
              data[1]["image"]!,
              data[1]["name"]!,
              () {
                context.push(Routes.prasadListScreen);
              },
            ),
            _buildCategoryItem(
              context,
              size,
              data[2]["image"]!,
              data[2]["name"]!,
              () {
                context.push(Routes.donationListScreen);
              },
            ),
            _buildCategoryItem(
              context,
              size,
              data[3]["image"]!,
              data[3]["name"]!,
              () {
                context.push(Routes.stateListScreen);
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCategoryItem(
    BuildContext context,
    Size size,
    String imagePath,
    String title,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            height: size.height * 0.10,
            width: size.width / 4 - 15,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(imagePath),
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
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          5.hGap,
          Text(
            title,
            style: Theme.of(context)
                .extension<TextStyleThemeExtension>()
                ?.medium20!
                .copyWith(color: Colors.black, fontSize: 14),
          ),
        ],
      ),
    );
  }
}

class CommonSeeMoreListTile extends StatelessWidget {
  final String txt;
  final bool? isSeeMore;
  final void Function()? onTap;
  final String? seeMoreText;

  const CommonSeeMoreListTile({
    super.key,
    required this.txt,
    this.isSeeMore = false,
    required this.onTap,
    this.seeMoreText,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Container(
            // color: Colors.red,
            width: 30,
            height: 30,
            child: Image.asset(
              AssetsPath.deepImage,
              fit: BoxFit.cover,
            )),
        8.wGap,
        SizedBox(
          // width: MediaQuery.of(context).size.width * 0.65,
          child: Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Text(
              txt,
              overflow: TextOverflow.ellipsis,
              style:
                  theme.extension<TextStyleThemeExtension>()?.bold18!.copyWith(
                        color: Colors.black,
                        fontSize: 18,
                        fontFamily: "CabinetGrotesk",
                      ),
            ),
          ),
        ),
        const Spacer(),
        if (isSeeMore!)
          GestureDetector(
            onTap: onTap,
            child: Text(
              seeMoreText ?? "See More",
              overflow: TextOverflow.ellipsis,
              style: theme
                  .extension<TextStyleThemeExtension>()
                  ?.medium13!
                  .copyWith(
                      color: Color(0xff8C5E26),
                      decoration: TextDecoration.underline,
                      decorationColor: Color(0xff8C5E26)),
            ),
          ),
      ],
    );
  }
}
