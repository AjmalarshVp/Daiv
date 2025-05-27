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
    final double size = MediaQuery.of(context).size.width * 0.98;
    final double cardSize = size / 2.12; // account for some spacing
    final double omSize = size * 0.20;

    return Padding(
      padding: const EdgeInsets.all(8),
      child: Center(
        child: SizedBox(
          width: size,
          height: size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Top Left
              Positioned(
                top: 0,
                left: 0,
                child: buildCornerCard(context, items[0], cardSize),
              ),
              // Top Right
              Positioned(
                top: 0,
                right: 0,
                child: buildCornerCard(context, items[1], cardSize),
              ),
              // Bottom Left
              Positioned(
                bottom: 13.h,
                left: 0,
                child: buildCornerCard(context, items[2], cardSize),
              ),
              // Bottom Right
              Positioned(
                bottom: 15.h,
                right: -4,
                child: buildCornerCard(context, items[3], cardSize),
              ),
              // Center Om symbol
              Positioned(
                left: 0,
                right: 0,
                top: 0,
                bottom: 15.h,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage(
                      AssetsPath.ohm_bg,
                    )),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildCornerCard(
    BuildContext context,
    DashboardItem item,
    double size,
  ) {
    return GestureDetector(
      onTap: item.onTap,
      child: Container(
        // width: 180.w,
        // height: item.isTopIcon && !item.isRightSide ? 183.h : 180.h,
        width: size,
        height: item.isTopIcon && !item.isRightSide
            ? MediaQuery.of(context).size.width * 0.98 / 2.01
            : size,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(item.bg),
            fit: BoxFit.fill,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.only(left: 16, top: 15),
        child: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    item.isTopIcon
                        ? Align(
                            alignment: item.isRightSide
                                ? Alignment.topRight
                                : Alignment.topLeft,
                            child: Image.asset(item.iconPath))
                        : const SizedBox(),
                  ],
                ),
                Text(
                  item.title,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: item.isTopIcon && !item.isRightSide ? 15 : 16,
                  ),
                ),
                SizedBox(height: size * 0.02),
                Text(
                  item.description,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
                Stack(
                  children: [
                    Align(
                      alignment: item.isRightSide
                          ? Alignment.topRight
                          : Alignment.topLeft,
                      child: item.isTopIcon
                          ? const SizedBox()
                          : Image.asset(item.iconPath),
                    ),
                  ],
                ),
              ],
            ),
          ],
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
