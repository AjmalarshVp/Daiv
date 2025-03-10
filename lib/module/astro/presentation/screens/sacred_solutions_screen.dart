import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SacredSolutionsScreen extends StatelessWidget {
  const SacredSolutionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    return CustomScaffold(
      appBar: CustomAppBar(
        title: appLocalization.sacredSolutions,
        searchIcon: true,
        notificationIcon: true,
      ),
      body: Stack(
        children: [
          // Image.asset(
          //   AssetsPath.signUpCover,
          //   fit: BoxFit.cover,
          //   width: double.maxFinite,
          //   height: size.height,
          // ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                children: [
                  SolutionWidget(
                    style: style,
                    theme: theme,
                    image:
                        'https://www.hindustantimes.com/ht-img/img/2023/09/25/1600x900/akshardham_temple_US_new_jersey_1695618153933_1695618170465.png',
                    name: appLocalization.templeSeva,
                    onBookTap: () {},
                  ),
                  10.hGap,
                  SolutionWidget(
                    style: style,
                    theme: theme,
                    image:
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSpHjnEZ46bxCozYz7psdgJhCQVkIq2p5Q5DQ&s',
                    name: appLocalization.donate,
                    onBookTap: () {},
                  ),
                  10.hGap,
                  SolutionWidget(
                    style: style,
                    theme: theme,
                    image:
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTNhGtxFo1V-z03w912yacUdRGVCgLQQkqa0Q&s',
                    name: appLocalization.prasadam,
                    onBookTap: () {},
                  ),
                  10.hGap,
                  SolutionWidget(
                    style: style,
                    theme: theme,
                    image:
                        'https://upload.wikimedia.org/wikipedia/commons/4/43/%281%29_Aarti_Thali%2C_Prayer_Plate_India.jpg',
                    name: appLocalization.aarathi,
                    onBookTap: () {},
                  ),
                  10.hGap,
                  SolutionWidget(
                    style: style,
                    theme: theme,
                    image:
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ3ON5eZnnAt-eOitfZh-xbyhiVYPqMqgCdiw&s',
                    name: appLocalization.puja,
                    onBookTap: () {},
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SolutionWidget extends StatelessWidget {
  const SolutionWidget({
    super.key,
    required this.style,
    required this.theme,
    required this.name,
    required this.image,
    required this.onBookTap,
  });

  final TextStyleThemeExtension style;
  final ThemeData theme;
  final String image;
  final String name;
  final VoidCallback onBookTap;

  @override
  Widget build(BuildContext context) {

    final appLocalization = AppLocalizations.of(context)!;

    return Container(
      width: double.maxFinite,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      padding: const EdgeInsets.all(10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              image,
              width: 70,
              height: 50,
              fit: BoxFit.fill,
            ),
          ),
          10.wGap,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: style.bold16,
                ),
                7.hGap,
                GestureDetector(
                  onTap: onBookTap,
                  child: Text(

    appLocalization.bookNow,
    style: style.regular14?.copyWith(
                      // color: theme.primaryColor,

                      color: Color(0xffa06329),
                      decoration: TextDecoration.underline,
                      decorationColor: theme.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
