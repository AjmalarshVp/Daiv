import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';
import '../../../../utils/constants/assets_path.dart';
import '../../../../utils/constants/routes_name.dart';

class FollowersContainer extends StatelessWidget {
  final int followers;
  final int following;
  final int coinsCount;
  final VoidCallback onBackUpdate;

  const FollowersContainer({
    super.key,
    required this.followers,
    required this.following,
    required this.coinsCount,
    required this.onBackUpdate,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;
    final size = MediaQuery.sizeOf(context);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        // border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () => context.push(
                  Routes.mudrasReportScreen,
                  extra: coinsCount,
                ),
                child: SizedBox(
                  width: size.width * 0.47,
                  child: Row(
                    children: [
                      Image.asset(
                        AssetsPath.daivMudra,
                        width: 25.w,
                        height: 25.h,
                      ),
                      // Text(appLocalization.myMudras(coinsCount), style: style.bold14),
                      8.wGap,
                      // Flexible(
                      //   child: TextWidget(
                      //     textContent: appLocalization.myMudras(coinsCount),
                      //     tStyle: style.bold12!.copyWith(
                      //       color: Colors.black,
                      //       fontWeight: FontWeight.w700,
                      //     ),
                      //   ),
                      // ),
                      Container(
                        child: TextWidget(
                          textContent: appLocalization.myMudras(coinsCount),
                          tStyle: style.bold12!.copyWith(
                            color: Colors.black,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Container(
              //   width: 1,
              //   height: 40,
              //   color: Colors.grey.shade300,
              //   margin: const EdgeInsets.symmetric(horizontal: 15),
              // ),
              // GestureDetector(
              //   behavior: HitTestBehavior.opaque,
              //   onTap: () => context
              //       .push(Routes.generalUsersScreen)
              //       .then((val) => onBackUpdate.call()),
              //   child: SizedBox(
              //     width: size.width * 0.36,
              //     child: Row(
              //       children: [
              //         Image.asset(
              //           AssetsPath.usersIcon,
              //           width: 21,
              //           height: 21,
              //         ),
              //         Flexible(
              //             child: Text(appLocalization.generalUsers,
              //                 style: style.bold14)),
              //       ],
              //     ),
              //   ),
              // ),
            ],
          ),
          20.hGap,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              GestureDetector(
                onTap: () {
                  context
                      .push(Routes.followReport,
                          // extra: appLocalization.myFollowers)
                          extra: "Followers")
                      .then(
                        (onValue) => onBackUpdate.call(),
                      );
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '$followers',
                      style: style.bold18!.copyWith(
                        color: const Color(0xFFAE6F29),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      appLocalization.followers,
                      style: style.regular18!.copyWith(
                        color: const Color(0xFFAE6F29),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 1,
                height: 40,
                color: Colors.grey.shade300,
                margin: const EdgeInsets.symmetric(horizontal: 15),
              ),
              GestureDetector(
                onTap: () {
                  context
                      .push(Routes.followReport,
                          extra: appLocalization.myFollowing)
                      .then(
                        (onValue) => onBackUpdate.call(),
                      );
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '$following',
                      style: style.bold18!.copyWith(
                        color: const Color(0xFFAE6F29),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      appLocalization.following,
                      style: style.regular18!.copyWith(
                        color: const Color(0xFFAE6F29),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
