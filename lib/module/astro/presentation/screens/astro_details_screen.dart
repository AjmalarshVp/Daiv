import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/astro/data/models/astro_details_model.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AstroDetailsScreen extends StatefulWidget {
  const AstroDetailsScreen({super.key});

  @override
  State<AstroDetailsScreen> createState() => _AstroDetailsScreenState();
}

class _AstroDetailsScreenState extends State<AstroDetailsScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final tabs = ['Yesterday', 'Today', 'Tomorrow'];

  List<AstroDetailsModel> astroDetails = [
    AstroDetailsModel(name: 'Health', value: 68, image: GifPath.health),
    AstroDetailsModel(name: 'Money', value: 72, image: GifPath.moneyIcon),
    AstroDetailsModel(name: 'Love', value: 32, image: GifPath.loveIcon),
    AstroDetailsModel(name: 'Career', value: 59, image: GifPath.careerIcon),
  ];

  AstroDetailsModel? currAstroDetail;
  int selectedAstro = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    currAstroDetail = astroDetails.first;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    return CustomScaffold(
      appBar: CustomAppBar(
        title: 'Astro Details',
        action: [
          CustomSvgIcons(icon: SvgIcons.searchIcon),
          15.wGap,
          CustomSvgIcons(icon: SvgIcons.notificationIcon),
          15.wGap,
        ],
      ),
      body: Stack(
        children: [
          Image.asset(
            AssetsPath.signUpCover,
            fit: BoxFit.cover,
            width: double.maxFinite,
            height: size.height,
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.white54,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.all(3),
                    child: TabBar(
                      tabAlignment: TabAlignment.fill,
                      controller: _tabController,
                      dividerColor: const Color(0xffF7F7F7).withOpacity(0.02),
                      labelColor: theme.primaryColor,
                      // isScrollable: true,
                      labelStyle:
                          theme.extension<TextStyleThemeExtension>()!.bold14,
                      unselectedLabelStyle: theme
                          .extension<TextStyleThemeExtension>()!
                          .bold14
                          ?.copyWith(
                            color: const Color(0xFF8D8E9F),
                          ),
                      unselectedLabelColor: theme
                          .extension<BottomNavigationBarThemeData>()
                          ?.unselectedItemColor,
                      indicatorWeight: 0,
                      indicator: BoxDecoration(
                        border: Border.all(
                          color: const Color(0xffF7F7F7),
                        ),
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF000000).withOpacity(0.14),
                            blurRadius: 3,
                            spreadRadius: 1,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      indicatorSize: TabBarIndicatorSize.tab,
                      indicatorColor: Colors.grey,
                      indicatorPadding: EdgeInsets.zero,
                      padding: EdgeInsets.zero,
                      labelPadding: EdgeInsets.zero,
                      onTap: (index) {},
                      tabs: List.generate(
                        tabs.length,
                        (index) => Tab(
                          text: tabs[index],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        Column(
                          children: [
                            10.hGap,
                            Container(
                              width: double.maxFinite,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF000000)
                                        .withOpacity(0.14),
                                    blurRadius: 3,
                                    spreadRadius: 1,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              padding: const EdgeInsets.all(8),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          boxShadow: [
                                            BoxShadow(
                                              color: theme.primaryColor
                                                  .withOpacity(0.1),
                                              spreadRadius: 1,
                                              blurRadius: 9,
                                            ),
                                          ],
                                        ),
                                        child: CustomSvgIcons(
                                          icon: SvgIcons.layerIcon,
                                          height: 65,
                                        ),
                                      ),
                                      Text(
                                        'Leo',
                                        style: style.bold16,
                                      ),
                                      const Spacer(),
                                      Text(
                                        'Want to change rashi?',
                                        style: style.medium14?.copyWith(
                                          color: theme.primaryColor,
                                          decoration: TextDecoration.underline,
                                          decorationColor: theme.primaryColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CustomSvgIcons(
                                        icon: SvgIcons.leoIcon,
                                        height: 40,
                                      ),
                                      10.wGap,
                                      const Expanded(
                                        child: Text(
                                          'Today, love is in the spotlight. Deepen your connection through open communication with your partner, or, if single, be open to a surprise encounter with someone who shares your energy. Its a perfect moment to rekindle romance and express your feelings.',
                                        ),
                                      ),
                                    ],
                                  ),
                                  10.hGap,
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Container(
                                          padding: const EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(13),
                                            gradient: LinearGradient(
                                              colors: [
                                                const Color(0xFF63FF14)
                                                    .withOpacity(0.1),
                                                Colors.white.withOpacity(0.1),
                                              ],
                                            ),
                                            border: Border.all(
                                              color: theme.disabledColor
                                                  .withOpacity(0.3),
                                            ),
                                          ),
                                          child: Column(
                                            children: [
                                              const Text('Lucky Color'),
                                              Text(
                                                'GREEN',
                                                style: style.bold14?.copyWith(
                                                  color:
                                                      const Color(0xFF9BB345),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      5.wGap,
                                      Expanded(
                                        child: Container(
                                          padding: const EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(13),
                                            gradient: LinearGradient(
                                              colors: [
                                                const Color(0xFF63FF14)
                                                    .withOpacity(0.1),
                                                Colors.white.withOpacity(0.1),
                                              ],
                                            ),
                                            border: Border.all(
                                              color: theme.disabledColor
                                                  .withOpacity(0.3),
                                            ),
                                          ),
                                          child: Column(
                                            children: [
                                              const Text(
                                                'Lucky Number',
                                                textAlign: TextAlign.center,
                                              ),
                                              Text(
                                                '18',
                                                style: style.bold14,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      5.wGap,
                                      Expanded(
                                        child: Container(
                                          padding: const EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(13),
                                            gradient: LinearGradient(
                                              colors: [
                                                const Color(0xFF63FF14)
                                                    .withOpacity(0.1),
                                                Colors.white.withOpacity(0.1),
                                              ],
                                            ),
                                            border: Border.all(
                                              color: theme.disabledColor
                                                  .withOpacity(0.3),
                                            ),
                                          ),
                                          child: Column(
                                            children: [
                                              const Text('Lucky Gem'),
                                              Text(
                                                'Ruby',
                                                style: style.bold14?.copyWith(
                                                  color:
                                                      const Color(0xFFC23030),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            10.hGap,
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(14),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFF000000)
                                          .withOpacity(0.14),
                                      blurRadius: 3,
                                      spreadRadius: 1,
                                      offset: const Offset(0, 5),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    Row(
                                      children: List.generate(
                                        astroDetails.length,
                                        (idx) => Expanded(
                                          child: GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                currAstroDetail =
                                                    astroDetails[idx];
                                                selectedAstro = idx;
                                              });
                                            },
                                            child: Column(
                                              children: [
                                                Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    color: Colors.white,
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: Colors.black
                                                            .withOpacity(0.1),
                                                        blurRadius: 10,
                                                        spreadRadius: 2,
                                                        offset:
                                                            const Offset(0, 4),
                                                      ),
                                                    ],
                                                    border: idx == selectedAstro
                                                        ? Border.all(
                                                            color:
                                                                Colors.yellow,
                                                            width: 2,
                                                            strokeAlign: 2,
                                                          )
                                                        : null,
                                                  ),
                                                  padding:
                                                      const EdgeInsets.all(10),
                                                  child: Stack(
                                                    alignment: Alignment.center,
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(9),
                                                        child:
                                                            CircularProgressIndicator(
                                                          value:
                                                              astroDetails[idx]
                                                                      .value /
                                                                  100,
                                                          strokeWidth: 6,
                                                          backgroundColor:
                                                              Colors.grey
                                                                  .shade200,
                                                          color: const Color(
                                                              0xFFF2CF66),
                                                          strokeCap:
                                                              StrokeCap.round,
                                                          strokeAlign: 4,
                                                        ),
                                                      ),
                                                      Text(
                                                        "${astroDetails[idx].value.toInt()}%",
                                                        style: style.bold14,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                5.hGap,
                                                Text(astroDetails[idx].name),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    15.hGap,
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            border: Border.all(
                                              color: theme.disabledColor,
                                            ),
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 10,
                                            horizontal: 15,
                                          ),
                                          child: Column(
                                            children: [
                                              Text('${currAstroDetail?.name}'),
                                              10.hGap,
                                              Image.asset(
                                                  currAstroDetail?.image ?? ''),
                                            ],
                                          ),
                                        ),
                                        10.wGap,
                                        Expanded(
                                          child: Text(
                                            'Its essential to find balance between activity and rest. Incorporate more physical movement into your day, whether its a walk or light exercise. Pay attention to your diet as well - nourishing yourself with healthy, wholesome foods will keep your energy levels stable.',
                                            style: style.regular14lightGrey,
                                          ),
                                        ),
                                      ],
                                    ),
                                    15.hGap,
                                    Expanded(
                                      child: CommonElevatedButton(
                                        label: 'S',
                                        bgColor: Colors.white,
                                        shadow: true,
                                        buttonWidget: const Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 15),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                'See remedies',
                                              ),
                                              Icon(CupertinoIcons.forward),
                                            ],
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            10.hGap,
                            Container(
                              width: double.maxFinite,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF000000)
                                        .withOpacity(0.14),
                                    blurRadius: 3,
                                    spreadRadius: 1,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              padding: const EdgeInsets.all(8),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          boxShadow: [
                                            BoxShadow(
                                              color: theme.primaryColor
                                                  .withOpacity(0.1),
                                              spreadRadius: 1,
                                              blurRadius: 9,
                                            ),
                                          ],
                                        ),
                                        child: CustomSvgIcons(
                                          icon: SvgIcons.layerIcon,
                                          height: 65,
                                        ),
                                      ),
                                      Text(
                                        'Leo',
                                        style: style.bold16,
                                      ),
                                      const Spacer(),
                                      Text(
                                        'Want to change rashi?',
                                        style: style.medium14?.copyWith(
                                          color: theme.primaryColor,
                                          decoration: TextDecoration.underline,
                                          decorationColor: theme.primaryColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CustomSvgIcons(
                                        icon: SvgIcons.leoIcon,
                                        height: 40,
                                      ),
                                      10.wGap,
                                      const Expanded(
                                        child: Text(
                                          'Today, love is in the spotlight. Deepen your connection through open communication with your partner, or, if single, be open to a surprise encounter with someone who shares your energy. Its a perfect moment to rekindle romance and express your feelings.',
                                        ),
                                      ),
                                    ],
                                  ),
                                  10.hGap,
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Container(
                                          padding: const EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(13),
                                            gradient: LinearGradient(
                                              colors: [
                                                const Color(0xFF63FF14)
                                                    .withOpacity(0.1),
                                                Colors.white.withOpacity(0.1),
                                              ],
                                            ),
                                            border: Border.all(
                                              color: theme.disabledColor
                                                  .withOpacity(0.3),
                                            ),
                                          ),
                                          child: Column(
                                            children: [
                                              const Text('Lucky Color'),
                                              Text(
                                                'GREEN',
                                                style: style.bold14?.copyWith(
                                                  color:
                                                      const Color(0xFF9BB345),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      5.wGap,
                                      Expanded(
                                        child: Container(
                                          padding: const EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(13),
                                            gradient: LinearGradient(
                                              colors: [
                                                const Color(0xFF63FF14)
                                                    .withOpacity(0.1),
                                                Colors.white.withOpacity(0.1),
                                              ],
                                            ),
                                            border: Border.all(
                                              color: theme.disabledColor
                                                  .withOpacity(0.3),
                                            ),
                                          ),
                                          child: Column(
                                            children: [
                                              const Text(
                                                'Lucky Number',
                                                textAlign: TextAlign.center,
                                              ),
                                              Text(
                                                '18',
                                                style: style.bold14,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      5.wGap,
                                      Expanded(
                                        child: Container(
                                          padding: const EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(13),
                                            gradient: LinearGradient(
                                              colors: [
                                                const Color(0xFF63FF14)
                                                    .withOpacity(0.1),
                                                Colors.white.withOpacity(0.1),
                                              ],
                                            ),
                                            border: Border.all(
                                              color: theme.disabledColor
                                                  .withOpacity(0.3),
                                            ),
                                          ),
                                          child: Column(
                                            children: [
                                              const Text('Lucky Gem'),
                                              Text(
                                                'Ruby',
                                                style: style.bold14?.copyWith(
                                                  color:
                                                      const Color(0xFFC23030),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            10.hGap,
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(14),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFF000000)
                                          .withOpacity(0.14),
                                      blurRadius: 3,
                                      spreadRadius: 1,
                                      offset: const Offset(0, 5),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    Row(
                                      children: List.generate(
                                        astroDetails.length,
                                        (idx) => Expanded(
                                          child: GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                currAstroDetail =
                                                    astroDetails[idx];
                                                selectedAstro = idx;
                                              });
                                            },
                                            child: Column(
                                              children: [
                                                Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    color: Colors.white,
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: Colors.black
                                                            .withOpacity(0.1),
                                                        blurRadius: 10,
                                                        spreadRadius: 2,
                                                        offset:
                                                            const Offset(0, 4),
                                                      ),
                                                    ],
                                                    border: idx == selectedAstro
                                                        ? Border.all(
                                                            color:
                                                                Colors.yellow,
                                                            width: 2,
                                                            strokeAlign: 2,
                                                          )
                                                        : null,
                                                  ),
                                                  padding:
                                                      const EdgeInsets.all(10),
                                                  child: Stack(
                                                    alignment: Alignment.center,
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(9),
                                                        child:
                                                            CircularProgressIndicator(
                                                          value:
                                                              astroDetails[idx]
                                                                      .value /
                                                                  100,
                                                          strokeWidth: 6,
                                                          backgroundColor:
                                                              Colors.grey
                                                                  .shade200,
                                                          color: const Color(
                                                              0xFFF2CF66),
                                                          strokeCap:
                                                              StrokeCap.round,
                                                          strokeAlign: 4,
                                                        ),
                                                      ),
                                                      Text(
                                                        "${astroDetails[idx].value.toInt()}%",
                                                        style: style.bold14,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                5.hGap,
                                                Text(astroDetails[idx].name),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    15.hGap,
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            border: Border.all(
                                              color: theme.disabledColor,
                                            ),
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 10,
                                            horizontal: 15,
                                          ),
                                          child: Column(
                                            children: [
                                              Text('${currAstroDetail?.name}'),
                                              10.hGap,
                                              Image.asset(GifPath.heartIcon),
                                            ],
                                          ),
                                        ),
                                        10.wGap,
                                        Expanded(
                                          child: Text(
                                            'Its essential to find balance between activity and rest. Incorporate more physical movement into your day, whether its a walk or light exercise. Pay attention to your diet as well - nourishing yourself with healthy, wholesome foods will keep your energy levels stable.',
                                            style: style.regular14lightGrey,
                                          ),
                                        ),
                                      ],
                                    ),
                                    15.hGap,
                                    Expanded(
                                      child: CommonElevatedButton(
                                        label: 'S',
                                        bgColor: Colors.white,
                                        shadow: true,
                                        buttonWidget: const Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 15),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                'See remedies',
                                              ),
                                              Icon(CupertinoIcons.forward),
                                            ],
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            10.hGap,
                            Container(
                              width: double.maxFinite,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF000000)
                                        .withOpacity(0.14),
                                    blurRadius: 3,
                                    spreadRadius: 1,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              padding: const EdgeInsets.all(8),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          boxShadow: [
                                            BoxShadow(
                                              color: theme.primaryColor
                                                  .withOpacity(0.1),
                                              spreadRadius: 1,
                                              blurRadius: 9,
                                            ),
                                          ],
                                        ),
                                        child: CustomSvgIcons(
                                          icon: SvgIcons.layerIcon,
                                          height: 65,
                                        ),
                                      ),
                                      Text(
                                        'Leo',
                                        style: style.bold16,
                                      ),
                                      const Spacer(),
                                      Text(
                                        'Want to change rashi?',
                                        style: style.medium14?.copyWith(
                                          color: theme.primaryColor,
                                          decoration: TextDecoration.underline,
                                          decorationColor: theme.primaryColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CustomSvgIcons(
                                        icon: SvgIcons.leoIcon,
                                        height: 40,
                                      ),
                                      10.wGap,
                                      const Expanded(
                                        child: Text(
                                          'Today, love is in the spotlight. Deepen your connection through open communication with your partner, or, if single, be open to a surprise encounter with someone who shares your energy. Its a perfect moment to rekindle romance and express your feelings.',
                                        ),
                                      ),
                                    ],
                                  ),
                                  10.hGap,
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Container(
                                          padding: const EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(13),
                                            gradient: LinearGradient(
                                              colors: [
                                                const Color(0xFF63FF14)
                                                    .withOpacity(0.1),
                                                Colors.white.withOpacity(0.1),
                                              ],
                                            ),
                                            border: Border.all(
                                              color: theme.disabledColor
                                                  .withOpacity(0.3),
                                            ),
                                          ),
                                          child: Column(
                                            children: [
                                              const Text('Lucky Color'),
                                              Text(
                                                'GREEN',
                                                style: style.bold14?.copyWith(
                                                  color:
                                                      const Color(0xFF9BB345),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      5.wGap,
                                      Expanded(
                                        child: Container(
                                          padding: const EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(13),
                                            gradient: LinearGradient(
                                              colors: [
                                                const Color(0xFF63FF14)
                                                    .withOpacity(0.1),
                                                Colors.white.withOpacity(0.1),
                                              ],
                                            ),
                                            border: Border.all(
                                              color: theme.disabledColor
                                                  .withOpacity(0.3),
                                            ),
                                          ),
                                          child: Column(
                                            children: [
                                              const Text(
                                                'Lucky Number',
                                                textAlign: TextAlign.center,
                                              ),
                                              Text(
                                                '18',
                                                style: style.bold14,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      5.wGap,
                                      Expanded(
                                        child: Container(
                                          padding: const EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(13),
                                            gradient: LinearGradient(
                                              colors: [
                                                const Color(0xFF63FF14)
                                                    .withOpacity(0.1),
                                                Colors.white.withOpacity(0.1),
                                              ],
                                            ),
                                            border: Border.all(
                                              color: theme.disabledColor
                                                  .withOpacity(0.3),
                                            ),
                                          ),
                                          child: Column(
                                            children: [
                                              const Text('Lucky Gem'),
                                              Text(
                                                'Ruby',
                                                style: style.bold14?.copyWith(
                                                  color:
                                                      const Color(0xFFC23030),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            10.hGap,
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(14),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFF000000)
                                          .withOpacity(0.14),
                                      blurRadius: 3,
                                      spreadRadius: 1,
                                      offset: const Offset(0, 5),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    Row(
                                      children: List.generate(
                                        astroDetails.length,
                                        (idx) => Expanded(
                                          child: GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                currAstroDetail =
                                                    astroDetails[idx];
                                                selectedAstro = idx;
                                              });
                                            },
                                            child: Column(
                                              children: [
                                                Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    color: Colors.white,
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: Colors.black
                                                            .withOpacity(0.1),
                                                        blurRadius: 10,
                                                        spreadRadius: 2,
                                                        offset:
                                                            const Offset(0, 4),
                                                      ),
                                                    ],
                                                    border: idx == selectedAstro
                                                        ? Border.all(
                                                            color:
                                                                Colors.yellow,
                                                            width: 2,
                                                            strokeAlign: 2,
                                                          )
                                                        : null,
                                                  ),
                                                  padding:
                                                      const EdgeInsets.all(10),
                                                  child: Stack(
                                                    alignment: Alignment.center,
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(9),
                                                        child:
                                                            CircularProgressIndicator(
                                                          value:
                                                              astroDetails[idx]
                                                                      .value /
                                                                  100,
                                                          strokeWidth: 6,
                                                          backgroundColor:
                                                              Colors.grey
                                                                  .shade200,
                                                          color: const Color(
                                                              0xFFF2CF66),
                                                          strokeCap:
                                                              StrokeCap.round,
                                                          strokeAlign: 4,
                                                        ),
                                                      ),
                                                      Text(
                                                        "${astroDetails[idx].value.toInt()}%",
                                                        style: style.bold14,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                5.hGap,
                                                Text(astroDetails[idx].name),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    15.hGap,
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            border: Border.all(
                                              color: theme.disabledColor,
                                            ),
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 10,
                                            horizontal: 15,
                                          ),
                                          child: Column(
                                            children: [
                                              Text('${currAstroDetail?.name}'),
                                              10.hGap,
                                              Image.asset(GifPath.heartIcon),
                                            ],
                                          ),
                                        ),
                                        10.wGap,
                                        Expanded(
                                          child: Text(
                                            'Its essential to find balance between activity and rest. Incorporate more physical movement into your day, whether its a walk or light exercise. Pay attention to your diet as well - nourishing yourself with healthy, wholesome foods will keep your energy levels stable.',
                                            style: style.regular14lightGrey,
                                          ),
                                        ),
                                      ],
                                    ),
                                    15.hGap,
                                    Expanded(
                                      child: CommonElevatedButton(
                                        label: 'S',
                                        bgColor: Colors.white,
                                        shadow: true,
                                        buttonWidget: const Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 15),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                'See remedies',
                                              ),
                                              Icon(CupertinoIcons.forward),
                                            ],
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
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

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Placeholder(),
      ],
    );
  }
}
