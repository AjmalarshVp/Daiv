import 'package:daiv/module/account_settings/presentation/screens/address_settings_screen.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

class AstroDashboard extends StatelessWidget {
  final List<DashboardItem> items;

  const AstroDashboard({
    Key? key,
    required this.items,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // final double size = MediaQuery.of(context).size.width * 0.98;
    final double cardSize =
        MediaQuery.of(context).size.width / 2.21; // account for some spacing
    // final double omSize = size * 0.20;

    return Center(
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.width,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Top Left
            Positioned(
              top: 0,
              left: 0,
              child: GestureDetector(
                  onTap: () {
                    print("..........ajmal");
                  },
                  child: buildCornerCard(context, items[0], cardSize)),
            ),
            // Top Right
            Positioned(
              top: 0,
              right: -4,
              child: buildCornerCard(context, items[1], cardSize),
            ),
            // Bottom Left
            Positioned(
              bottom: 30.w,
              left: 0,
              child: buildCornerCard(context, items[2], cardSize),
            ),
            // Bottom Right
            Positioned(
              bottom: 30.w,
              right: -4.w,
              child: buildCornerCard(context, items[3], cardSize),
            ),
            // Center Om symbol
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              bottom: 30.w,
              child: IgnorePointer(
                child: Container(
                  width: 75.w,
                  height: 75.w,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage(
                      AssetsPath.ohm_bg,
                    )),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCornerCard(
    BuildContext context,
    DashboardItem item,
    double size,
  ) {
    return Material(
      color: Colors.transparent, // Important

      child: GestureDetector(
        onTap: item.onTap,
        child: Container(
          // width: 180.w,
          // height: item.isTopIcon && !item.isRightSide ? 183.h : 180.h,
          width: size,
          height: size,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(item.bg),
              fit: BoxFit.fill,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          padding: EdgeInsets.all(18.w),
          child: Stack(
            children: [
              Positioned(
                bottom: item.isTopIcon ? 0 : null,
                top: item.isTopIcon ? null : 0,
                // alignment: Alignment.bottomRight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: size * 0.01.h),
                    Container(
                      width: size - 20.w,
                      height: 30.w,
                      child: Text(
                        item.description,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    // Stack(
                    //   children: [
                    //     Align(
                    //       alignment: item.isRightSide
                    //           ? Alignment.topRight
                    //           : Alignment.topLeft,
                    //       child: item.isTopIcon
                    //           ? const SizedBox()
                    //           : Image.asset(item.iconPath),
                    //     ),
                    //   ],
                    // ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DashboardItem {
  final String title;
  final String description;
  final String iconPath;
  final String bg;
  final bool isTopIcon;
  final bool isRightSide;
  final VoidCallback? onTap;

  DashboardItem(
      {required this.title,
      required this.description,
      required this.iconPath,
      required this.bg,
      required this.isTopIcon,
      required this.onTap,
      required this.isRightSide});
}
