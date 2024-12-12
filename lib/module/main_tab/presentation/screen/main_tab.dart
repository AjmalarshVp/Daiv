import 'package:daiv/module/astro/presentation/screens/astro_landing_screen.dart';
import 'package:daiv/module/home_screen/presentation/screen/home_screen.dart';
import 'package:daiv/module/main_tab/presentation/widgets/motion-tab-bar.dart';
import 'package:daiv/module/main_tab/presentation/widgets/motion-tab-controller.dart';
import 'package:daiv/module/media/presentation/screens/media_lp.dart';
import 'package:daiv/module/quiz/presentation/screens/quiz_landing_page.dart';
import 'package:daiv/module/reels/presentation/screens/add_reel_screen.dart';
import 'package:daiv/module/reels/presentation/screens/reels_landing_page.dart';
import 'package:daiv/module/seva/presentation/screens/seva_landing_screen.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:flutter/material.dart';

class MainTab extends StatefulWidget {
  const MainTab({super.key, this.title});

  final String? title;

  @override
  MainTabState createState() => MainTabState();
}

class MainTabState extends State<MainTab> with TickerProviderStateMixin {
  MotionTabBarController? _motionTabBarController;

  @override
  void initState() {
    super.initState();

    _motionTabBarController = MotionTabBarController(
      initialIndex: 0,
      length: 6,
      vsync: this,
    );
  }

  @override
  void dispose() {
    super.dispose();
    _motionTabBarController!.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: MotionTabBar(
        controller: _motionTabBarController,
        initialSelectedTab: "Home",
        useSafeArea: true,
        labels: const ["Home", "Astro", "Clips", "Media", "Seva", "Store"],
        icons: [
          SvgIcons.homeIcon,
          SvgIcons.astroIcon,
          SvgIcons.shanIocn,
          SvgIcons.samajIocn,
          SvgIcons.sevaIcon,
          SvgIcons.storeIcon,
        ],
        badges: const [],
        tabSize: 60,
        tabBarHeight: 65,
        textStyle: const TextStyle(
          fontSize: 12,
          color: Colors.black,
          fontWeight: FontWeight.w500,
        ),
        tabIconColor: Colors.black,
        tabIconSize: 28.0,
        tabIconSelectedSize: 26.0,
        tabSelectedColor: const Color(0xffECECEC),
        tabIconSelectedColor: Colors.black,
        tabBarColor: Colors.white,
        onTabItemSelected: (int value) {
          setState(() {
            _motionTabBarController!.index = value;
          });
        },
      ),
      body: TabBarView(
        physics: const NeverScrollableScrollPhysics(),
        // swipe navigation handling is not supported
        controller: _motionTabBarController,
        children: const [
          HomeScreen(),
          AstroLandingScreen(),
          ReelsLandingPage(),
          MediaLandingPage(),
          SevaLandingScreen(),
          HomeScreen(),
        ],
      ),
    );
  }
}
