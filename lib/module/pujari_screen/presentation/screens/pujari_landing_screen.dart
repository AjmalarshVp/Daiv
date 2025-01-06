import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/pujari_screen/presentation/arguments/puja_list_args.dart';
import 'package:daiv/module/pujari_screen/presentation/widgets/pujari_card_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PujariLandingScreen extends StatefulWidget {
  const PujariLandingScreen({super.key});

  @override
  PujariLandingScreenState createState() => PujariLandingScreenState();
}

final List<Map<String, dynamic>> dynamicList = [
  {
    'title': 'Homa',
    'firstImage': AssetsPath.saraswati,
    'secondImage': AssetsPath.saraswati,
    'firstButtonLabel': 'Homa Details',
    'secondButtonLabel': 'Homa Booking',
  },
  {
    'title': 'Festival Puja',
    'firstImage': AssetsPath.festival,
    'secondImage': AssetsPath.saraswati,
    'firstButtonLabel': 'Ganesha Puja',
    'secondButtonLabel': 'Saraswati Homa',
  },
  {
    'title': 'Samskara',
    'firstImage': AssetsPath.saraswati,
    'secondImage': AssetsPath.saraswati,
    'firstButtonLabel': 'Samskara Details',
    'secondButtonLabel': 'Samskara Booking',
  },
];

class PujariLandingScreenState extends State<PujariLandingScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return CustomScaffold(
      appBar: CustomAppBar(
        title: 'Pujari',
        action: [
          CustomSvgIcons(
            icon: SvgIcons.searchIcon,
            onTap: () => context.push(Routes.globalSearchScreen),
          ),
          10.wGap,
          CustomSvgIcons(
            icon: SvgIcons.heart,
            onTap: () => context.push(Routes.savedItemsScreen),
          ),
          10.wGap,
          CustomSvgIcons(
            icon: SvgIcons.cart_icon,
          ),
          15.wGap,
        ],
      ),
      body: Container(
        width: double.infinity,
        height: MediaQuery.of(context).size.height,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AssetsPath.bg),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Column(
              children: [
                10.hGap,
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Image.asset(
                      AssetsPath.Group3,
                      fit: BoxFit.cover,
                    ),
                    const SizedBox(width: 5),
                    const Text(
                      'Explore puja types and book purohit',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: dynamicList.length,
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          5.hGap,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                dynamicList[index]['title'],
                                style: style.bold16!,
                              ),
                              GestureDetector(
                                onTap: () {
                                  context.push(
                                    Routes.pujariListLandingScreen,
                                    extra: PujaListArgs(
                                      categoryName: dynamicList[index]['title'],
                                    ),
                                  );
                                },
                                child: const Text(
                                  'See more',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    decoration: TextDecoration.underline,
                                    decorationColor: Color(0xffa06329),
                                    color: Color(0xffa06329),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          20.hGap,
                          SizedBox(
                            height: 220.h,
                            child: ListView.separated(
                              itemCount: 2,
                              scrollDirection: Axis.horizontal,
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                return PujariCardWidget(
                                  assets: dynamicList[index]['firstImage'],
                                  buttonName: dynamicList[index]
                                      ['firstButtonLabel'],
                                  onTap: () {
                                    context.push(
                                      Routes.pujariListLandingScreen,
                                      extra: PujaListArgs(
                                        categoryName: dynamicList[index]
                                            ['title'],
                                      ),
                                    );
                                  },
                                  onButtonTap: () {},
                                );
                              },
                              separatorBuilder:
                                  (BuildContext context, int index) {
                                return 10.wGap;
                              },
                            ),
                          ),
                          5.hGap,
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
