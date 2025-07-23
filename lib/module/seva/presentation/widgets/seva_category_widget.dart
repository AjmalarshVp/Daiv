import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SevaCategoryWidget extends StatelessWidget {
  SevaCategoryWidget({super.key});

  final List<Map<String, String>> data = [
    {
      "image": AssetsPath.namasteImage,
      "name": "Seva",
    },
    {
      "image": AssetsPath.ganeshaImage,
      "name": "Deities",
    },
    {
      "image": AssetsPath.donationImage,
      "name": "Donation",
    },
    {
      "image": AssetsPath.stateImage,
      "name": "State",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;
    final style = theme.extension<TextStyleThemeExtension>()!;

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(left: 17.w, right: 5.w),
          child: CommonSeeMoreListTile(
            txt: 'Choose your Offerings',
            // appLocalization.exploreTemple,
            seeMoreText: appLocalization.showMore,
            isSeeMore: false,
            onTap: () {},
          ),
        ),
        15.hGap,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildCategoryItem(
              context,
              size,
              data[0]["image"]!,
              data[0]["name"]!,
              () {
                context.push(Routes.sevaListScreen,
                    extra: data[0]["name"]!.toUpperCase());
              },
            ),
            _buildCategoryItem(
              context,
              size,
              data[1]["image"]!,
              data[1]["name"]!,
              () {
                context.push(
                  Routes.deitiesListScreen,
                );
                // context.push(Routes.prasadListScreen);
              },
            ),
            _buildCategoryItem(
              context,
              size,
              data[2]["image"]!,
              data[2]["name"]!,
              () {
                context.push(Routes.sevaListScreen,
                    extra: data[2]["name"]!.toUpperCase());
                // context.push(Routes.donationListScreen);
              },
            ),
            _buildCategoryItem(
              context,
              size,
              data[3]["image"]!,
              data[3]["name"]!,
              () {
                context.push(Routes.sevaListScreen,
                    extra: data[3]["name"]!.toUpperCase());
                // context.push(Routes.stateListScreen);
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
            height: size.height * 0.09,
            width: size.width / 4 - 15,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(imagePath),
              ),
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          5.hGap,
          Text(
            title,
            style: Theme.of(context)
                .extension<TextStyleThemeExtension>()
                ?.bold12!
                .copyWith(
                  color: Colors.black,
                ),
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
          width: MediaQuery.of(context).size.width * 0.67.w,
          child: Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Text(
              txt,
              overflow: TextOverflow.ellipsis,
              style:
                  theme.extension<TextStyleThemeExtension>()?.bold18!.copyWith(
                        color: Colors.black,
                        fontSize: 16,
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
                  ?.bold12!
                  .copyWith(
                      color: const Color(0xff8C5E26),
                      decoration: TextDecoration.underline,
                      decorationColor: Color(0xff8C5E26)),
            ),
          ),
      ],
    );
  }
}
