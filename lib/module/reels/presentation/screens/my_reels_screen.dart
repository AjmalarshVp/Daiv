import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/astro/presentation/screens/astro_details_screen.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyReelsScreen extends StatefulWidget {
  const MyReelsScreen({super.key});

  @override
  State<MyReelsScreen> createState() => _MyReelsScreenState();
}

class _MyReelsScreenState extends State<MyReelsScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    return CustomScaffold(
      appBar: CustomAppBar(
        title: 'Shan',
        titleStyle: style.bold18?.copyWith(
          color: Colors.white,
        ),
        leadingWidget: Icon(
          CupertinoIcons.back,
          color: Colors.white,
        ),
      ),
      body: Stack(
        children: [
          // Fullscreen Background (Video Placeholder)
          Positioned.fill(
            child: Image.network(
              'https://wallpapercave.com/wp/wp6766867.jpg',
              fit: BoxFit.cover,
            ),
          ),
          // Bottom Section
          Positioned(
            bottom: 20,
            left: 5,
            right: 5,
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // Left Section (Profile & Description)
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                backgroundImage: NetworkImage(
                                  'https://images.unsplash.com/photo-1511367461989-f85a21fda167',
                                ),
                                radius: 18,
                              ),
                              SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Akira Malav',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      CustomSvgIcons(
                                        icon: SvgIcons.musicIcon,
                                        color: Colors.white,
                                        height: 15,
                                      ),
                                      8.wGap,
                                      Text(
                                        'Ganapathy Mantra',
                                        style: style.regularWhite14?.copyWith(
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Ganeshaya namaha',
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                    // Right Section (Action Buttons)
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Column(
                          children: [
                            Icon(Icons.favorite, color: Colors.red, size: 32),
                            SizedBox(height: 4),
                            Text(
                              '123',
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                        20.hGap,
                        Icon(Icons.share_outlined,
                            color: Colors.white, size: 32),
                        20.hGap,
                        Icon(Icons.more_horiz, size: 28, color: Colors.white),
                        70.hGap,
                      ],
                    ),
                  ],
                ),
                10.hGap,
                Row(
                  children: [
                    Expanded(
                      child: LinearProgressIndicator(
                        color: Color(0xFFCD9738),
                        value: 0.3,
                        backgroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
