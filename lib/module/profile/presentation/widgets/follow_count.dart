import 'package:daiv/module/account_settings/presentation/screens/account_settings_screen.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/constants/routes_name.dart';
import '../screens/follow.dart';

class FollowersContainer extends StatelessWidget {
  final int followers;
  final int following;
  final int coinsCount;

  const FollowersContainer({
    super.key,
    required this.followers,
    required this.following,
    required this.coinsCount,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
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
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              GestureDetector(
                onTap: () => context.push(
                  Routes.mudrasReportScreen,
                  extra: coinsCount,
                ),
                child: SizedBox(
                  width: size.width * 0.36,
                  child: Row(
                    children: [
                      Image.asset(
                        AssetsPath.coinsIcon,
                        width: 21,
                        height: 21,
                      ),
                      Text('My Mudras : $coinsCount', style: style.bold14),
                    ],
                  ),
                ),
              ),
              Container(
                width: 1,
                height: 40,
                color: Colors.grey.shade300,
                margin: const EdgeInsets.symmetric(horizontal: 15),
              ),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => context.push(Routes.generalUsersScreen),
                child: SizedBox(
                  width: size.width * 0.36,
                  child: Row(
                    children: [
                      Image.asset(
                        AssetsPath.usersIcon,
                        width: 21,
                        height: 21,
                      ),
                      Text('General Users', style: style.bold14),
                    ],
                  ),
                ),
              ),
            ],
          ),
          20.hGap,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              GestureDetector(
                onTap: () {
                  context.push(Routes.followReport);
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '$followers',
                      style: style.bold18!.copyWith(
                        color: const Color(0xFFAE6F29),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "Followers",
                      style: style.regular14!.copyWith(
                        color: const Color(0xFFAE6F29),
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
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => FollowReport(type: 'Following')),
                  );
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '$following',
                      style: style.bold18!.copyWith(
                        color: const Color(0xFFAE6F29),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "Following",
                      style: style.regular14!.copyWith(
                        color: const Color(0xFFAE6F29),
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
