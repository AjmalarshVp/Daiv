import 'package:daiv/module/community_screen/data/temple_image_view_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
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
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
