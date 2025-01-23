import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/module/account_settings/presentation/screens/account_settings_screen.dart';
import 'package:daiv/module/community_screen/data/temple_image_view_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:glassmorphism_widgets/glassmorphism_widgets.dart';
import 'package:go_router/go_router.dart';

class TempleImageViewScreen extends StatelessWidget {
  const TempleImageViewScreen({super.key, required this.args});

  final TempleImageViewScreenArgs args;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return CustomScaffold(
      body: Stack(
        children: [
          Image.network(
                args.image,
                width: size.width,
                height: size.height,
                fit: BoxFit.fitHeight,
              ),
          SizedBox(
            height: 100.h,
            width: double.maxFinite,
            child: GlassAppBar(
              blur: 50,
              border: 0,
              leading: GestureDetector(
                onTap: () {
                  context.pop();
                },
                child: const Icon(
                  CupertinoIcons.back,
                  color: Color(0xFF67687C),
                ),
              ),
              title: Row(
                children: [
                  CircleAvatar(
                    radius: 15,
                    backgroundImage: NetworkImage(args.templeThumbImage),
                  ),
                  5.wGap,

                     Flexible(
                       child: Text(
                        args.templeName,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                       ),
                     ),

                ],
              ),
              actions: [
                CustomSvgIcons(
                  icon: SvgIcons.downloadicon,
                  color: Colors.white,
                ),
                15.wGap,
                CustomSvgIcons(
                  icon: SvgIcons.shareIcon,
                  color: Colors.white,
                ),
                15.wGap,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
