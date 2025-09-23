// library motiontabbar;
//
// import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
// import 'package:daiv/utils/extensions/num_extensions.dart';
// import 'package:flutter/material.dart';
// import 'motion-tab-controller.dart';
// import 'motion-tab-item.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
//
// typedef MotionTabBuilder = Widget Function();
//
// class MotionTabBar extends StatefulWidget {
//   final Color? tabIconColor,
//       tabIconSelectedColor,
//       tabSelectedColor,
//       tabBarColor;
//   final double? tabIconSize, tabIconSelectedSize, tabBarHeight, tabSize;
//   final TextStyle? textStyle;
//   final Function? onTabItemSelected;
//   final String initialSelectedTab;
//
//   final List<String?> labels;
//   final List<String?> labelsAppLocalization;
//   final List<String>? icons;
//   final bool useSafeArea;
//   final MotionTabBarController? controller;
//
//   // badge
//   final List<Widget?>? badges;
//
//   MotionTabBar({
//     super.key,
//     this.textStyle,
//     this.tabIconColor = Colors.black,
//     this.tabIconSize = 24,
//     this.tabIconSelectedColor = Colors.white,
//     this.tabIconSelectedSize = 24,
//     this.tabSelectedColor = Colors.black,
//     this.tabBarColor = Colors.white,
//     this.tabBarHeight = 65,
//     this.tabSize = 60,
//     this.onTabItemSelected,
//     required this.initialSelectedTab,
//     required this.labels,
//     this.icons,
//     this.useSafeArea = true,
//     this.badges,
//     this.controller,
//     required this.labelsAppLocalization,
//   })  : assert(labels.contains(initialSelectedTab)),
//         assert(icons != null && icons.length == labels.length),
//         assert((badges != null && badges.isNotEmpty)
//             ? badges.length == labels.length
//             : true);
//
//   @override
//   _MotionTabBarState createState() => _MotionTabBarState();
// }
//
// class _MotionTabBarState extends State<MotionTabBar>
//     with TickerProviderStateMixin {
//   late AnimationController _animationController;
//   late Tween<double> _positionTween;
//   late Animation<double> _positionAnimation;
//
//   late AnimationController _fadeOutController;
//   late Animation<double> _fadeFabOutAnimation;
//   late Animation<double> _fadeFabInAnimation;
//
//   late List<String?> labels;
//   late Map<String?, String> icons;
//
//   get tabAmount => icons.keys.length;
//
//   get index => labels.indexOf(selectedTab);
//
//   get position {
//     double pace = 2 / (labels.length - 1);
//     return (pace * index) - 1;
//   }
//
//   double fabIconAlpha = 1;
//   String? activeIcon;
//   String? selectedTab;
//
//   List<Widget>? badges;
//   Widget? activeBadge;
//
//   @override
//   void initState() {
//     super.initState();
//
//     if (widget.controller != null) {
//       widget.controller!.onTabChange = (index) {
//         setState(() {
//           activeIcon = widget.icons![index];
//           selectedTab = widget.labels[index];
//         });
//         _initAnimationAndStart(_positionAnimation.value, position);
//       };
//     }
//
//     labels = widget.labels;
//     icons = {
//       for (var label in labels) label: widget.icons![labels.indexOf(label)]
//     };
//
//     selectedTab = widget.initialSelectedTab;
//     activeIcon = icons[selectedTab];
//
//     // init badge text
//     int selectedIndex =
//         labels.indexWhere((element) => element == widget.initialSelectedTab);
//     activeBadge = (widget.badges != null && widget.badges!.isNotEmpty)
//         ? widget.badges![selectedIndex]
//         : null;
//
//     _animationController = AnimationController(
//       duration: const Duration(milliseconds: ANIM_DURATION),
//       vsync: this,
//     );
//
//     _fadeOutController = AnimationController(
//       duration: const Duration(milliseconds: (ANIM_DURATION ~/ 5)),
//       vsync: this,
//     );
//
//     _positionTween = Tween<double>(begin: position, end: 1);
//
//     _positionAnimation = _positionTween.animate(
//         CurvedAnimation(parent: _animationController, curve: Curves.easeOut))
//       ..addListener(() {
//         setState(() {});
//       });
//
//     _fadeFabOutAnimation = Tween<double>(begin: 1, end: 0).animate(
//         CurvedAnimation(parent: _fadeOutController, curve: Curves.easeOut))
//       ..addListener(() {
//         setState(() {
//           fabIconAlpha = _fadeFabOutAnimation.value;
//         });
//       })
//       ..addStatusListener((AnimationStatus status) {
//         if (status == AnimationStatus.completed) {
//           setState(() {
//             activeIcon = icons[selectedTab];
//
//             int selectedIndex =
//                 labels.indexWhere((element) => element == selectedTab);
//             activeBadge = (widget.badges != null && widget.badges!.isNotEmpty)
//                 ? widget.badges![selectedIndex]
//                 : null;
//           });
//         }
//         setState(() {
//           activeIcon = icons[selectedTab];
//         });
//       });
//
//     _fadeFabInAnimation = Tween<double>(begin: 0, end: 1).animate(
//         CurvedAnimation(
//             parent: _animationController,
//             curve: const Interval(0.8, 1, curve: Curves.easeOut)))
//       ..addListener(() {
//         setState(() {
//           fabIconAlpha = _fadeFabInAnimation.value;
//         });
//       });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size.width;
//     final appLocalization = AppLocalizations.of(context)!;
//     return Container(
//       decoration: BoxDecoration(
//         color: widget.tabBarColor,
//         borderRadius: const BorderRadius.only(
//             topLeft: Radius.circular(12), topRight: Radius.circular(12)),
//         boxShadow: const [
//           BoxShadow(
//             color: Colors.black12,
//             offset: Offset(0, -1),
//             blurRadius: 10,
//           ),
//         ],
//       ),
//       child: SafeArea(
//         bottom: widget.useSafeArea,
//         child: Stack(
//           alignment: Alignment.topCenter,
//           children: <Widget>[
//             Container(
//               height: widget.tabBarHeight,
//               decoration: BoxDecoration(
//                 color: widget.tabBarColor,
//                 // borderRadius: const BorderRadius.only(
//                 //     topLeft: Radius.circular(10),
//                 //     topRight: Radius.circular(10)),
//               ),
//               child: Row(
//                 mainAxisSize: MainAxisSize.max,
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: generateTabItems(),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only(left: 10, right: 10),
//               child: IgnorePointer(
//                 child: Container(
//                   decoration: const BoxDecoration(color: Colors.transparent),
//                   child: Align(
//                     heightFactor: 0,
//                     alignment: Alignment(_positionAnimation.value, 0),
//                     child: FractionallySizedBox(
//                       widthFactor: 1 / tabAmount,
//                       child: Stack(
//                         alignment: Alignment.bottomCenter,
//                         children: <Widget>[
//                           SizedBox(
//                             height: widget.tabSize! + 30,
//                             width: widget.tabSize! + 30,
//                             child: const ClipRect(
//                                 // clipper: HalfClipper(),
//                                 // child: Container(
//                                 //   child: Center(
//                                 //     child: Container(
//                                 //       width: widget.tabSize! + 10,
//                                 //       height: widget.tabSize! + 10,
//                                 //       decoration: BoxDecoration(
//                                 //         color: widget.tabBarColor,
//                                 //         // shape: BoxShape.circle,
//                                 //         boxShadow: [
//                                 //           BoxShadow(
//                                 //             color: Colors.black12,
//                                 //             blurRadius: 8,
//                                 //           )
//                                 //         ],
//                                 //       ),
//                                 //     ),
//                                 //   ),
//                                 // ),
//                                 ),
//                           ),
//                           SizedBox(
//                             height: widget.tabSize! + 25,
//                             width: widget.tabSize! + 35,
//                             child: CustomPaint(
//                                 painter:
//                                     HalfPainter(color: widget.tabBarColor)),
//                           ),
//                           Container(
//                             decoration: BoxDecoration(
//                               shape: BoxShape.circle,
//                               color: Colors.white,
//                               boxShadow: [
//                                 BoxShadow(
//                                     color: Colors.black.withOpacity(0.3),
//                                     blurRadius: 5.0,
//                                     offset: const Offset(0.0, 3.0)),
//                               ],
//                             ),
//                             child: SizedBox(
//                               height: index == 0 ? 70 : widget.tabSize,
//                               width: index == 0 ? 70 : widget.tabSize,
//                               child: Container(
//                                 decoration: const BoxDecoration(
//                                     shape: BoxShape.circle,
//                                     gradient: LinearGradient(
//                                         end: Alignment.bottomCenter,
//                                         colors: [
//                                           // Color(0xffFFFFFF),
//                                           Color(0xffF89838),
//                                           Color(0xffB62B25),
//                                         ])
//                                     // color: widget.tabSelectedColor,
//                                     ),
//                                 child: Opacity(
//                                   opacity: fabIconAlpha,
//                                   child: Stack(
//                                     // alignment: Alignment.center,
//                                     children: [
//                                       Positioned(
//                                         right: size * 0.001,
//                                         left: 0,
//                                         top: index == 0 ? 0 : 14.w,
//                                         child: CustomSvgIcons(
//                                           icon: activeIcon ?? SvgIcons.homeIcon,
//                                           color:
//                                               index != 0 ? Colors.white : null,
//                                           // widget.tabIconSelectedColor,
//                                           height: index == 0 ? 70 : 25,
//                                           width: index == 0 ? 70 : null,
//                                         ),
//                                       ),
//                                       // Icon(
//                                       //   activeIcon,
//                                       // color: widget.tabIconSelectedColor,
//                                       //   size: widget.tabIconSelectedSize,
//                                       // ),
//                                       // activeBadge != null
//                                       //     ? Positioned(
//                                       //   top: 0,
//                                       //   right: 0,
//                                       //   child: activeBadge!,
//                                       // )
//                                       //     : SizedBox(),
//
//                                       Align(
//                                         alignment: Alignment.bottomCenter,
//                                         child: Padding(
//                                           padding: EdgeInsets.only(bottom: 6.w),
//                                           // Add padding only to the bottom
//                                           child: Text(
//                                             index == 0
//                                                 ? ""
//                                                 : widget.labelsAppLocalization[
//                                                     index]!,
//                                             textAlign: TextAlign.center,
//                                             style: const TextStyle(
//                                               fontSize: 10,
//                                               color: Colors.white,
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//
//                                       // Positioned(
//                                       //   bottom: 10,
//                                       //   //right: 10,
//                                       //   // left: size * 0.025,
//                                       //   // left: size * 0.045,
//                                       //   child: Text(
//                                       //     index == 0
//                                       //         ? ""
//                                       //         : widget.labelsAppLocalization[
//                                       //             index]!,
//                                       //     // selectedTab == appLocalization.home
//                                       //     //     ? ''
//                                       //     //     : selectedTab!,
//                                       //     textAlign: TextAlign.center,
//                                       //     style: const TextStyle(
//                                       //       fontSize: 10,
//                                       //       color: Color(0xffAE6F29),
//                                       //     ),
//                                       //   ),
//                                       // )
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   List<Widget> generateTabItems() {
//     return labels.map((tabLabel) {
//       String? icon = icons[tabLabel];
//
//       int selectedIndex = labels.indexWhere((element) => element == tabLabel);
//       Widget? badge = (widget.badges != null && widget.badges!.isNotEmpty)
//           ? widget.badges![selectedIndex]
//           : null;
//
//       return MotionTabItem(
//         selected: selectedTab == tabLabel,
//         iconData:
//             index != 0 && tabLabel == "Home" ? SvgIcons.homeTempIcon : icon,
//         title: widget.labelsAppLocalization[selectedIndex],
//         textStyle: widget.textStyle ?? const TextStyle(color: Colors.black),
//         tabIconColor: widget.tabIconColor ?? Colors.black,
//         tabIconSize: widget.tabIconSize,
//         badge: badge,
//         callbackFunction: () {
//           print(activeIcon);
//           print("activeIcon");
//           setState(() {
//             activeIcon = icon;
//             selectedTab = tabLabel;
//             widget.onTabItemSelected!(index);
//           });
//           _initAnimationAndStart(_positionAnimation.value, position);
//         },
//       );
//     }).toList();
//   }
//
//   _initAnimationAndStart(double from, double to) {
//     _positionTween.begin = from;
//     _positionTween.end = to;
//     _animationController.reset();
//     _fadeOutController.reset();
//     _animationController.forward();
//     _fadeOutController.forward();
//   }
// }
//
// class HalfClipper extends CustomClipper<Rect> {
//   @override
//   Rect getClip(Size size) => Rect.fromLTWH(0, 0, size.width, size.height / 2);
//
//   @override
//   bool shouldReclip(CustomClipper<Rect> oldClipper) => true;
// }
//
// class HalfPainter extends CustomPainter {
//   final Color? color;
//
//   HalfPainter({this.color});
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     // final Rect beforeRect = Rect.fromLTWH(0, (size.height / 2) - 10, 10, 10);
//     // final Rect largeRect = Rect.fromLTWH(10, 0, size.width - 20, 70);
//     // final Rect afterRect = Rect.fromLTWH(size.width - 10, (size.height / 2) - 10, 10, 10);
//
//     // final path = Path();
//
//     // path.arcTo(beforeRect, vector.radians(0), vector.radians(90), false);
//     // path.lineTo(20, size.height / 2);
//     // path.arcTo(largeRect, vector.radians(0), -vector.radians(180), false);
//     // path.moveTo(size.width - 10, size.height / 2);
//     // path.lineTo(size.width - 10, (size.height / 2) - 10);
//     // path.arcTo(afterRect, vector.radians(180), vector.radians(-90), false);
//
//     const double curveSize = 10;
//     const double xStartingPos = 0;
//     final double yStartingPos = (size.height / 2);
//     final double yMaxPos = yStartingPos - curveSize;
//
//     final path = Path();
//
//     path.moveTo(xStartingPos, yStartingPos);
//     path.lineTo(size.width - xStartingPos, yStartingPos);
//     path.quadraticBezierTo(size.width - (curveSize), yStartingPos,
//         size.width - (curveSize + 5), yMaxPos);
//     path.lineTo(xStartingPos + (curveSize + 5), yMaxPos);
//     path.quadraticBezierTo(
//         xStartingPos + (curveSize), yStartingPos, xStartingPos, yStartingPos);
//
//     path.close();
//
//     canvas.drawPath(path, Paint()..color = color ?? Colors.white);
//   }
//
//   @override
//   bool shouldRepaint(CustomPainter oldDelegate) => true;
// }

library motiontabbar;

import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'motion-tab-controller.dart';
import 'motion-tab-item.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

typedef MotionTabBuilder = Widget Function();

class MotionTabBar extends StatefulWidget {
  final Color? tabIconColor,
      tabIconSelectedColor,
      tabSelectedColor,
      tabBarColor;
  final double? tabIconSize, tabIconSelectedSize, tabBarHeight, tabSize;
  final TextStyle? textStyle;
  final Function? onTabItemSelected;
  final String initialSelectedTab;

  final List<String?> labels;
  final List<String?> labelsAppLocalization;
  final List<String>? icons;
  final bool useSafeArea;
  final MotionTabBarController? controller;

  // badge
  final List<Widget?>? badges;
  final int index;

  MotionTabBar({
    super.key,
    this.textStyle,
    this.tabIconColor = Colors.black,
    this.tabIconSize = 24,
    this.tabIconSelectedColor = Colors.white,
    this.tabIconSelectedSize = 24,
    this.tabSelectedColor = Colors.black,
    this.tabBarColor = Colors.white,
    this.tabBarHeight = 65,
    this.tabSize = 60,
    this.onTabItemSelected,
    required this.initialSelectedTab,
    required this.labels,
    this.icons,
    this.useSafeArea = true,
    this.badges,
    this.controller,
    required this.index,
    required this.labelsAppLocalization,
  })  : assert(labels.contains(initialSelectedTab)),
        assert(icons != null && icons.length == labels.length),
        assert((badges != null && badges.isNotEmpty)
            ? badges.length == labels.length
            : true);

  @override
  _MotionTabBarState createState() => _MotionTabBarState();
}

class _MotionTabBarState extends State<MotionTabBar>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Tween<double> _positionTween;
  late Animation<double> _positionAnimation;

  late AnimationController _fadeOutController;
  late Animation<double> _fadeFabOutAnimation;
  late Animation<double> _fadeFabInAnimation;

  late List<String?> labels;
  late Map<String?, String> icons;

  get tabAmount => icons.keys.length;

  get index => labels.indexOf(selectedTab);

  get position {
    double pace = 2 / (labels.length - 1);
    return (pace * index) - 1;
  }

  double fabIconAlpha = 1;
  String? activeIcon;
  String? selectedTab;

  List<Widget>? badges;
  Widget? activeBadge;

  @override
  void initState() {
    super.initState();

    labels = widget.labels;
    icons = {
      for (var label in labels) label: widget.icons![labels.indexOf(label)]
    };

    selectedTab = widget.labels[widget.index];
    activeIcon = icons[selectedTab];

    // init badge
    activeBadge = (widget.badges != null && widget.badges!.isNotEmpty)
        ? widget.badges![widget.index]
        : null;

    _animationController = AnimationController(
      duration: const Duration(milliseconds: ANIM_DURATION),
      vsync: this,
    );

    _fadeOutController = AnimationController(
      duration: const Duration(milliseconds: (ANIM_DURATION ~/ 5)),
      vsync: this,
    );

    _positionTween = Tween<double>(begin: position, end: position);

    _positionAnimation = _positionTween.animate(
        CurvedAnimation(parent: _animationController, curve: Curves.easeOut))
      ..addListener(() {
        setState(() {});
      });

    _fadeFabOutAnimation = Tween<double>(begin: 1, end: 0).animate(
        CurvedAnimation(parent: _fadeOutController, curve: Curves.easeOut))
      ..addListener(() {
        setState(() {
          fabIconAlpha = _fadeFabOutAnimation.value;
        });
      })
      ..addStatusListener((AnimationStatus status) {
        if (status == AnimationStatus.completed) {
          setState(() {
            activeIcon = icons[selectedTab];
            int selectedIndex = labels.indexOf(selectedTab);
            activeBadge = (widget.badges != null && widget.badges!.isNotEmpty)
                ? widget.badges![selectedIndex]
                : null;
          });
        }
      });

    _fadeFabInAnimation = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(
            parent: _animationController,
            curve: const Interval(0.8, 1, curve: Curves.easeOut)))
      ..addListener(() {
        setState(() {
          fabIconAlpha = _fadeFabInAnimation.value;
        });
      });

    // controller callback
    if (widget.controller != null) {
      widget.controller!.onTabChange = (idx) {
        _updateTab(idx);
      };
    }
  }

  @override
  void didUpdateWidget(covariant MotionTabBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.index != widget.index) {
      _updateTab(widget.index);
    }
  }

  void _updateTab(int idx) {
    setState(() {
      selectedTab = labels[idx];
      activeIcon = icons[selectedTab];
      activeBadge = (widget.badges != null && widget.badges!.isNotEmpty)
          ? widget.badges![idx]
          : null;
    });
    _initAnimationAndStart(_positionAnimation.value, position);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size.width;
    return Container(
      decoration: BoxDecoration(
        color: widget.tabBarColor,
        borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(12), topRight: Radius.circular(12)),
        boxShadow: const [
          BoxShadow(
              color: Colors.black12, offset: Offset(0, -1), blurRadius: 10),
        ],
      ),
      child: SafeArea(
        bottom: widget.useSafeArea,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Container(
              height: widget.tabBarHeight,
              color: widget.tabBarColor,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: generateTabItems(),
              ),
            ),
            // Center active icon
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: IgnorePointer(
                child: Align(
                  heightFactor: 0,
                  alignment: Alignment(_positionAnimation.value, 0),
                  child: FractionallySizedBox(
                    widthFactor: 1 / tabAmount,
                    child: Stack(
                      alignment: Alignment.bottomCenter,
                      children: [
                        SizedBox(
                          height: widget.tabSize! + 25,
                          width: widget.tabSize! + 35,
                          child: CustomPaint(
                              painter: HalfPainter(color: widget.tabBarColor)),
                        ),
                        // Inside the active icon Stack in build:
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.black.withOpacity(0.3),
                                  blurRadius: 5,
                                  offset: const Offset(0, 3)),
                            ],
                          ),
                          child: TweenAnimationBuilder<double>(
                            duration: const Duration(milliseconds: 300),
                            tween: Tween<double>(begin: 0, end: fabIconAlpha),
                            builder: (context, value, child) {
                              return Opacity(
                                opacity: value,
                                child: child,
                              );
                            },
                            child: SizedBox(
                              height: index == 0 ? 70 : widget.tabSize,
                              width: index == 0 ? 70 : widget.tabSize,
                              child: Container(
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Color(0xffF89838),
                                      Color(0xffB62B25)
                                    ],
                                  ),
                                ),
                                child: Stack(
                                  children: [
                                    Positioned(
                                      right: size * 0.001,
                                      left: 0,
                                      top: index == 0 ? 0 : 14.w,
                                      child: TweenAnimationBuilder<double>(
                                        tween: Tween<double>(begin: 0, end: 1),
                                        duration:
                                            const Duration(milliseconds: 300),
                                        builder: (context, val, child) {
                                          return Transform.scale(
                                              scale: val, child: child);
                                        },
                                        child: CustomSvgIcons(
                                          icon: activeIcon ?? SvgIcons.homeIcon,
                                          color:
                                              index != 0 ? Colors.white : null,
                                          height: index == 0 ? 70 : 25,
                                          width: index == 0 ? 70 : null,
                                        ),
                                      ),
                                    ),
                                    Align(
                                      alignment: Alignment.bottomCenter,
                                      child: Padding(
                                        padding: EdgeInsets.only(bottom: 6.w),
                                        child: TweenAnimationBuilder<double>(
                                          tween:
                                              Tween<double>(begin: 0, end: 1),
                                          duration:
                                              const Duration(milliseconds: 300),
                                          builder: (context, val, child) {
                                            return Opacity(
                                                opacity: val, child: child);
                                          },
                                          child: Text(
                                            index == 0
                                                ? ""
                                                : widget.labelsAppLocalization[
                                                    index]!,
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                                fontSize: 10,
                                                color: Colors.white),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),

                        // Container(
                        //   decoration: BoxDecoration(
                        //     shape: BoxShape.circle,
                        //     color: Colors.white,
                        //     boxShadow: [
                        //       BoxShadow(
                        //           color: Colors.black.withOpacity(0.3),
                        //           blurRadius: 5,
                        //           offset: const Offset(0, 3)),
                        //     ],
                        //   ),
                        //   child: SizedBox(
                        //     height: index == 0 ? 70 : widget.tabSize,
                        //     width: index == 0 ? 70 : widget.tabSize,
                        //     child: Container(
                        //       decoration: const BoxDecoration(
                        //         shape: BoxShape.circle,
                        //         gradient: LinearGradient(
                        //           end: Alignment.bottomCenter,
                        //           colors: [
                        //             Color(0xffF89838),
                        //             Color(0xffB62B25)
                        //           ],
                        //         ),
                        //       ),
                        //       child: Opacity(
                        //         opacity: fabIconAlpha,
                        //         child: Stack(
                        //           children: [
                        //             Positioned(
                        //               right: size * 0.001,
                        //               left: 0,
                        //               top: index == 0 ? 0 : 14.w,
                        //               child: CustomSvgIcons(
                        //                 icon: activeIcon ?? SvgIcons.homeIcon,
                        //                 color: index != 0 ? Colors.white : null,
                        //                 height: index == 0 ? 70 : 25,
                        //                 width: index == 0 ? 70 : null,
                        //               ),
                        //             ),
                        //             Align(
                        //               alignment: Alignment.bottomCenter,
                        //               child: Padding(
                        //                 padding: EdgeInsets.only(bottom: 6.w),
                        //                 child: Text(
                        //                   index == 0
                        //                       ? ""
                        //                       : widget.labelsAppLocalization[
                        //                           index]!,
                        //                   textAlign: TextAlign.center,
                        //                   style: const TextStyle(
                        //                       fontSize: 10,
                        //                       color: Colors.white),
                        //                 ),
                        //               ),
                        //             ),
                        //           ],
                        //         ),
                        //       ),
                        //     ),
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> generateTabItems() {
    return labels.map((tabLabel) {
      int selectedIndex = labels.indexOf(tabLabel);
      String? icon = icons[tabLabel];
      Widget? badge = (widget.badges != null && widget.badges!.isNotEmpty)
          ? widget.badges![selectedIndex]
          : null;

      return MotionTabItem(
        selected: selectedTab == tabLabel,
        iconData:
            index != 0 && tabLabel == "Home" ? SvgIcons.homeTempIcon : icon,
        title: widget.labelsAppLocalization[selectedIndex],
        textStyle: widget.textStyle ?? const TextStyle(color: Colors.black),
        tabIconColor: widget.tabIconColor ?? Colors.black,
        tabIconSize: widget.tabIconSize,
        badge: badge,
        callbackFunction: () {
          widget.onTabItemSelected?.call(selectedIndex);
          _updateTab(selectedIndex);
        },
      );
    }).toList();
  }

  void _initAnimationAndStart(double from, double to) {
    _positionTween.begin = from;
    _positionTween.end = to;
    _animationController.reset();
    _fadeOutController.reset();
    _animationController.forward();
    _fadeOutController.forward();
  }
}

class HalfClipper extends CustomClipper<Rect> {
  @override
  Rect getClip(Size size) => Rect.fromLTWH(0, 0, size.width, size.height / 2);

  @override
  bool shouldReclip(CustomClipper<Rect> oldClipper) => true;
}

class HalfPainter extends CustomPainter {
  final Color? color;

  HalfPainter({this.color});

  @override
  void paint(Canvas canvas, Size size) {
    // final Rect beforeRect = Rect.fromLTWH(0, (size.height / 2) - 10, 10, 10);
    // final Rect largeRect = Rect.fromLTWH(10, 0, size.width - 20, 70);
    // final Rect afterRect = Rect.fromLTWH(size.width - 10, (size.height / 2) - 10, 10, 10);

    // final path = Path();

    // path.arcTo(beforeRect, vector.radians(0), vector.radians(90), false);
    // path.lineTo(20, size.height / 2);
    // path.arcTo(largeRect, vector.radians(0), -vector.radians(180), false);
    // path.moveTo(size.width - 10, size.height / 2);
    // path.lineTo(size.width - 10, (size.height / 2) - 10);
    // path.arcTo(afterRect, vector.radians(180), vector.radians(-90), false);

    const double curveSize = 10;
    const double xStartingPos = 0;
    final double yStartingPos = (size.height / 2);
    final double yMaxPos = yStartingPos - curveSize;

    final path = Path();

    path.moveTo(xStartingPos, yStartingPos);
    path.lineTo(size.width - xStartingPos, yStartingPos);
    path.quadraticBezierTo(size.width - (curveSize), yStartingPos,
        size.width - (curveSize + 5), yMaxPos);
    path.lineTo(xStartingPos + (curveSize + 5), yMaxPos);
    path.quadraticBezierTo(
        xStartingPos + (curveSize), yStartingPos, xStartingPos, yStartingPos);

    path.close();

    canvas.drawPath(path, Paint()..color = color ?? Colors.white);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
