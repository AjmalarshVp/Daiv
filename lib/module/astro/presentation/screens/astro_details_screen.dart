import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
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

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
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
                  10.hGap,
                  Container(
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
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
                                    color: theme.primaryColor.withOpacity(0.1),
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
                          crossAxisAlignment: CrossAxisAlignment.start,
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
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(13),
                                  gradient: LinearGradient(
                                    colors: [
                                      const Color(0xFF63FF14).withOpacity(0.1),
                                      Colors.white.withOpacity(0.1),
                                    ],
                                  ),
                                  border: Border.all(
                                    color: theme.disabledColor.withOpacity(0.3),
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    Text('Lucky Color'),
                                    Text(
                                      'GREEN',
                                      style: style.bold14?.copyWith(
                                        color: Color(0xFF9BB345),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            5.wGap,
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(13),
                                  gradient: LinearGradient(
                                    colors: [
                                      const Color(0xFF63FF14).withOpacity(0.1),
                                      Colors.white.withOpacity(0.1),
                                    ],
                                  ),
                                  border: Border.all(
                                    color: theme.disabledColor.withOpacity(0.3),
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    Text(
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
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(13),
                                  gradient: LinearGradient(
                                    colors: [
                                      const Color(0xFF63FF14).withOpacity(0.1),
                                      Colors.white.withOpacity(0.1),
                                    ],
                                  ),
                                  border: Border.all(
                                    color: theme.disabledColor.withOpacity(0.3),
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    Text('Lucky Gem'),
                                    Text(
                                      'Ruby',
                                      style: style.bold14?.copyWith(
                                        color: Color(0xFFC23030),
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
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF000000).withOpacity(0.14),
                            blurRadius: 3,
                            spreadRadius: 1,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  children: [
                                    Container(
                                      // height: 60,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: Colors.white,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(0.1),
                                            blurRadius: 10,
                                            spreadRadius: 2,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      padding: EdgeInsets.all(10),
                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(9),
                                            child: CircularProgressIndicator(
                                              value: 0.68,
                                              strokeWidth: 6,
                                              backgroundColor: Colors.grey.shade200,
                                              color: const Color(0xFFF2CF66),
                                              strokeCap: StrokeCap.round,
                                              strokeAlign: 4,
                                            ),
                                          ),
                                          const Text(
                                            "68%",
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    5.hGap,
                                    Text('Health'),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    Container(
                                      // height: 60,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: Colors.white,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(0.1),
                                            blurRadius: 10,
                                            spreadRadius: 2,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      padding: EdgeInsets.all(10),
                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(9),
                                            child: CircularProgressIndicator(
                                              value: 0.68,
                                              strokeWidth: 6,
                                              backgroundColor: Colors.grey.shade200,
                                              color: const Color(0xFFF2CF66),
                                              strokeCap: StrokeCap.round,
                                              strokeAlign: 4,
                                            ),
                                          ),
                                          const Text(
                                            "68%",
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    5.hGap,
                                    Text('Health'),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    Container(
                                      // height: 60,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: Colors.white,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(0.1),
                                            blurRadius: 10,
                                            spreadRadius: 2,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      padding: EdgeInsets.all(10),
                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(9),
                                            child: CircularProgressIndicator(
                                              value: 0.68,
                                              strokeWidth: 6,
                                              backgroundColor: Colors.grey.shade200,
                                              color: const Color(0xFFF2CF66),
                                              strokeCap: StrokeCap.round,
                                              strokeAlign: 4,
                                            ),
                                          ),
                                          const Text(
                                            "68%",
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    5.hGap,
                                    Text('Health'),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    Container(
                                      // height: 60,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: Colors.white,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(0.1),
                                            blurRadius: 10,
                                            spreadRadius: 2,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      padding: EdgeInsets.all(10),
                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(9),
                                            child: CircularProgressIndicator(
                                              value: 0.68,
                                              strokeWidth: 6,
                                              backgroundColor: Colors.grey.shade200,
                                              color: const Color(0xFFF2CF66),
                                              strokeCap: StrokeCap.round,
                                              strokeAlign: 4,
                                            ),
                                          ),
                                          const Text(
                                            "68%",
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    5.hGap,
                                    Text('Health'),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          10.hGap,
                          Row(
                            children: [

                            ],
                          ),
                        ],
                      ),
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
