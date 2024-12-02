import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/authentication/presentation/screens/authentication_screen.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AstroLandingScreen extends StatefulWidget {
  const AstroLandingScreen({super.key});

  @override
  State<AstroLandingScreen> createState() => _AstroLandingScreenState();
}

class _AstroLandingScreenState extends State<AstroLandingScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final tabs = ['Horoscope', 'Panchang', 'Calendar'];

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
        title: 'Hi, Ashwika!!',
        leadingWidget: Container(
          width: 44,
          height: 44,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            image: DecorationImage(
              fit: BoxFit.cover,
              image: NetworkImage(
                'https://www.lensmen.ie/wp-content/uploads/2015/02/Profile-Portrait-Photographer-in-Dublin-Ireland..jpg',
              ),
            ),
          ),
        ),
        action: [
          CustomSvgIcons(icon: SvgIcons.searchIcon),
          15.wGap,
          CustomSvgIcons(icon: SvgIcons.notificationIcon),
          15.wGap,
        ],
      ),
      backgroundColor: Colors.white,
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
                              offset: const Offset(0, 5)),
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
                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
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
                                    'Select your Rashi',
                                    style: style.bold16,
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Container(
                                          width: 85,
                                          height: 85,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            color: Colors.white,
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black
                                                    .withOpacity(0.14),
                                                blurRadius: 2,
                                                spreadRadius: 2,
                                                offset: const Offset(1, 3),
                                              ),
                                            ],
                                          ),
                                          child: CustomSvgIcons(
                                            icon: SvgIcons.ariesIcon,
                                            height: 40,
                                          ),
                                        ),
                                        5.hGap,
                                        const Text('Aries'),
                                      ],
                                    ),
                                  ),
                                  5.wGap,
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Container(
                                          width: 85,
                                          height: 85,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            color: Colors.white,
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black
                                                    .withOpacity(0.14),
                                                blurRadius: 2,
                                                spreadRadius: 2,
                                                offset: const Offset(1, 3),
                                              ),
                                            ],
                                          ),
                                          child: CustomSvgIcons(
                                            icon: SvgIcons.taurusIcon,
                                            height: 40,
                                          ),
                                        ),
                                        5.hGap,
                                        const Text('Taurus'),
                                      ],
                                    ),
                                  ),
                                  5.wGap,
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Container(
                                          width: 85,
                                          height: 85,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            color: Colors.white,
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black
                                                    .withOpacity(0.14),
                                                blurRadius: 2,
                                                spreadRadius: 2,
                                                offset: const Offset(1, 3),
                                              ),
                                            ],
                                          ),
                                          child: CustomSvgIcons(
                                            icon: SvgIcons.geminiIcon,
                                            height: 40,
                                          ),
                                        ),
                                        5.hGap,
                                        const Text('Gemini'),
                                      ],
                                    ),
                                  ),
                                  5.wGap,
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Container(
                                          width: 85,
                                          height: 85,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            color: Colors.white,
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black
                                                    .withOpacity(0.14),
                                                blurRadius: 2,
                                                spreadRadius: 2,
                                                offset: const Offset(1, 3),
                                              ),
                                            ],
                                          ),
                                          child: CustomSvgIcons(
                                            icon: SvgIcons.cancerIcon,
                                            height: 40,
                                          ),
                                        ),
                                        5.hGap,
                                        const Text('Cancer'),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              10.hGap,
                              Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Container(
                                          width: 85,
                                          height: 85,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            color: Colors.white,
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black
                                                    .withOpacity(0.14),
                                                blurRadius: 2,
                                                spreadRadius: 2,
                                                offset: const Offset(1, 3),
                                              ),
                                            ],
                                          ),
                                          child: CustomSvgIcons(
                                            icon: SvgIcons.leoIcon,
                                            height: 40,
                                          ),
                                        ),
                                        5.hGap,
                                        const Text('Leo'),
                                      ],
                                    ),
                                  ),
                                  5.wGap,
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Container(
                                          width: 85,
                                          height: 85,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            color: Colors.white,
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black
                                                    .withOpacity(0.14),
                                                blurRadius: 2,
                                                spreadRadius: 2,
                                                offset: const Offset(1, 3),
                                              ),
                                            ],
                                          ),
                                          child: CustomSvgIcons(
                                            icon: SvgIcons.virgoIcon,
                                            height: 40,
                                          ),
                                        ),
                                        5.hGap,
                                        const Text('Virgo'),
                                      ],
                                    ),
                                  ),
                                  5.wGap,
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Container(
                                          width: 85,
                                          height: 85,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            color: Colors.white,
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black
                                                    .withOpacity(0.14),
                                                blurRadius: 2,
                                                spreadRadius: 2,
                                                offset: const Offset(1, 3),
                                              ),
                                            ],
                                          ),
                                          child: CustomSvgIcons(
                                            icon: SvgIcons.libraIcon,
                                            height: 40,
                                          ),
                                        ),
                                        5.hGap,
                                        const Text('Libra'),
                                      ],
                                    ),
                                  ),
                                  5.wGap,
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Container(
                                          width: 85,
                                          height: 85,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            color: Colors.white,
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black
                                                    .withOpacity(0.14),
                                                blurRadius: 2,
                                                spreadRadius: 2,
                                                offset: const Offset(1, 3),
                                              ),
                                            ],
                                          ),
                                          child: CustomSvgIcons(
                                            icon: SvgIcons.scorpioIcon,
                                            height: 40,
                                          ),
                                        ),
                                        5.hGap,
                                        const Text('Scorpio'),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              10.hGap,
                              Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Container(
                                          width: 85,
                                          height: 85,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            color: Colors.white,
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black
                                                    .withOpacity(0.14),
                                                blurRadius: 2,
                                                spreadRadius: 2,
                                                offset: const Offset(1, 3),
                                              ),
                                            ],
                                          ),
                                          child: CustomSvgIcons(
                                            icon: SvgIcons.sagittariusIcon,
                                            height: 40,
                                          ),
                                        ),
                                        5.hGap,
                                        const Text('Sagittarius'),
                                      ],
                                    ),
                                  ),
                                  5.wGap,
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Container(
                                          width: 85,
                                          height: 85,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            color: Colors.white,
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black
                                                    .withOpacity(0.14),
                                                blurRadius: 2,
                                                spreadRadius: 2,
                                                offset: const Offset(1, 3),
                                              ),
                                            ],
                                          ),
                                          child: CustomSvgIcons(
                                            icon: SvgIcons.capricornIcon,
                                            height: 40,
                                          ),
                                        ),
                                        5.hGap,
                                        const Text('Capricorn'),
                                      ],
                                    ),
                                  ),
                                  5.wGap,
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Container(
                                          width: 85,
                                          height: 85,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            color: Colors.white,
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black
                                                    .withOpacity(0.14),
                                                blurRadius: 2,
                                                spreadRadius: 2,
                                                offset: const Offset(1, 3),
                                              ),
                                            ],
                                          ),
                                          child: CustomSvgIcons(
                                            icon: SvgIcons.aquariusIcon,
                                            height: 40,
                                          ),
                                        ),
                                        5.hGap,
                                        const Text('Aquarius'),
                                      ],
                                    ),
                                  ),
                                  5.wGap,
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Container(
                                          width: 85,
                                          height: 85,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            color: Colors.white,
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black
                                                    .withOpacity(0.14),
                                                blurRadius: 2,
                                                spreadRadius: 2,
                                                offset: const Offset(1, 3),
                                              ),
                                            ],
                                          ),
                                          child: CustomSvgIcons(
                                            icon: SvgIcons.piscesIcon,
                                            height: 40,
                                          ),
                                        ),
                                        5.hGap,
                                        const Text('Pisces'),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              10.hGap,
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
                                    'Explore Sacred Signs',
                                    style: style.bold16,
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      padding: const EdgeInsets.all(14),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Image.asset(
                                                AssetsPath.chakraImage,
                                                height: 25,
                                                fit: BoxFit.cover,
                                                width: 25,
                                              ),
                                              8.wGap,
                                              Expanded(
                                                child: Text(
                                                  'Spin the Bhagya chakra',
                                                  style: style.bold12,
                                                ),
                                              ),
                                            ],
                                          ),
                                          8.hGap,
                                          Text(
                                            '"Unlock Mudras & Coupons or reveal what the day holds for you with divine guidance & blessigns."',
                                            style: style.regular14lightGrey
                                                ?.copyWith(
                                              fontSize: 13,
                                            ),
                                          ),
                                          12.hGap,
                                          CommonElevatedButton(
                                            label: 'Try your luck!',
                                            width: 90,
                                            height: 30,
                                            labelTStyle:
                                                style.medium12?.copyWith(
                                              color: Colors.white,
                                            ),
                                          ),
                                          8.hGap,
                                        ],
                                      ),
                                    ),
                                  ),
                                  10.wGap,
                                  Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      padding: const EdgeInsets.all(14),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Image.asset(
                                                AssetsPath.tarotCard,
                                                height: 25,
                                                fit: BoxFit.cover,
                                                width: 25,
                                              ),
                                              8.wGap,
                                              Expanded(
                                                child: Text(
                                                  'Get a Divine Message',
                                                  style: style.bold12,
                                                ),
                                              ),
                                            ],
                                          ),
                                          8.hGap,
                                          Text(
                                            '"Choose a card or number to uncover the guidance, blessings, or insights the universe has for you"',
                                            style: style.regular14lightGrey
                                                ?.copyWith(
                                              fontSize: 13,
                                            ),
                                          ),
                                          12.hGap,
                                          CommonElevatedButton(
                                            label: 'Try your luck!',
                                            width: 90,
                                            height: 30,
                                            labelTStyle:
                                                style.medium12?.copyWith(
                                              color: Colors.white,
                                            ),
                                          ),
                                          8.hGap,
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              10.hGap,
                              Container(
                                width: double.maxFinite,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                padding: const EdgeInsets.all(10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text('Panchang', style: style.bold14),
                                        const Icon(CupertinoIcons.forward),
                                      ],
                                    ),
                                    10.hGap,
                                    Text.rich(
                                      TextSpan(
                                        text: 'Today',
                                        style: style.medium12,
                                        children: [
                                          TextSpan(
                                            text: ' (Ganesh Chathurthi)',
                                            style: style.bold14,
                                          ),
                                        ],
                                      ),
                                    ),
                                    4.hGap,
                                    Text(
                                      'Krishna Paksha Pratipada',
                                      style: style.medium12?.copyWith(
                                        color: theme.primaryColor,
                                      ),
                                    ),
                                    10.hGap,
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(15),
                                              gradient: LinearGradient(
                                                stops: [-6, 6],
                                                begin: Alignment.topLeft,
                                                end: Alignment.bottomRight,
                                                colors: [
                                                  const Color(0xFF63FF14)
                                                      .withOpacity(0.1),
                                                  Colors.white.withOpacity(0.3),
                                                ],
                                              ),
                                            ),
                                            padding: const EdgeInsets.all(10),
                                            child: Column(
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Shubh Muhurth',
                                                  style: style.bold12?.copyWith(
                                                    color:
                                                    const Color(0xFF009945),
                                                  ),
                                                ),
                                                5.hGap,
                                                Text(
                                                  '10:46 AM - 12:11 PM',
                                                  style:
                                                  style.medium12?.copyWith(
                                                    color: style
                                                        .regular14lightGrey
                                                        ?.color,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        8.wGap,
                                        Expanded(
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(15),
                                              gradient: LinearGradient(
                                                stops: [-6, 6],
                                                begin: Alignment.topLeft,
                                                end: Alignment.bottomRight,
                                                colors: [
                                                  const Color(0xFFFF0D0D)
                                                      .withOpacity(0.1),
                                                  Colors.white.withOpacity(0.3),
                                                ],
                                              ),
                                            ),
                                            padding: const EdgeInsets.all(10),
                                            child: Column(
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Rahu Kaal',
                                                  style: style.bold12?.copyWith(
                                                    color:
                                                    const Color(0xFFFF0D0D),
                                                  ),
                                                ),
                                                5.hGap,
                                                Text(
                                                  '10:46 AM - 12:11 PM',
                                                  style:
                                                  style.medium12?.copyWith(
                                                    color: style
                                                        .regular14lightGrey
                                                        ?.color,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    15.hGap,
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: double.maxFinite,
                          // height: dou,
                          color: Colors.grey,
                        ),
                        Container(
                          width: double.maxFinite,
                          // height: dou,
                          color: Colors.teal,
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
