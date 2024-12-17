import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/constants/routes_name.dart';
import '../screens/follow.dart';

class FollowersContainer extends StatelessWidget {
  final int followers;
  final int following;

  const FollowersContainer({
    super.key,
    required this.followers,
    required this.following,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        // border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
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
              // Handle the tap event here
              print("Prize history container tapped!");
              // You can navigate to another page or perform any other action.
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
    );
  }
}
