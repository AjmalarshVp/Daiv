import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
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
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return CustomScaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Center(
            child: Image.network(
              args.image,
              // width: size.width,
              // height: size.height,
              fit: BoxFit.fill,
            ),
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
                      style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  CustomSvgIcons(
                    onTap: () {

                    },
                    icon: SvgIcons.downloadicon,
                    height: 20.h,
                    width: 20.w,
                  ),
                  8.wGap,
                  CustomSvgIcons(
                    onTap: () {

                    },
                    icon: SvgIcons.shareIcon,
                    height: 20.h,
                    width: 20.h,
                  ),
                ],
              ),
            ),
          ),
          // Left Arrow Icon
          Positioned(
            bottom: 20,
            left: 20,
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: theme.disabledColor,
                ),
              ),
              child: const Icon(
                CupertinoIcons.back,
                color: Colors.black,
              ),
            ),
          ),

// Right Arrow Icon
          Positioned(
            bottom: 20,
            right: 20,
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: theme.disabledColor,
                ),
              ),
              child: const Icon(
                CupertinoIcons.forward,
                color: Colors.black,
              ),
            ),
          ),

        ],
      ),
    );
  }
}
