import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_bottom_sheet.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:video_player/video_player.dart';

import 'arguments/my_reels_screen_args.dart';

class MyReelsScreen extends StatefulWidget {
  const MyReelsScreen({super.key, required this.args});

  final MyReelsScreenArgs args;

  @override
  State<MyReelsScreen> createState() => _MyReelsScreenState();
}

class _MyReelsScreenState extends State<MyReelsScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return CustomScaffold(
      appBar: CustomAppBar(
        title: 'Shan',
        titleStyle: style.bold18?.copyWith(
          color: Colors.white,
        ),
        leadingWidget: const Icon(
          CupertinoIcons.back,
          color: Colors.white,
        ),
      ),
      body: PageView.builder(
          itemCount: widget.args.data.content.length,
          controller: PageController(initialPage: widget.args.pageNumber),
          scrollDirection: Axis.vertical,
          itemBuilder: (ctx, idx) {
            VideoPlayerController controller = VideoPlayerController.networkUrl(
                Uri.parse(widget.args.data.content[idx].reelsVideo.filePath))
              ..initialize();
            controller.play();

            return Stack(
              children: [
                VideoPlayer(controller),
                Positioned(
                  bottom: 20,
                  left: 5,
                  right: 5,
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Row(
                                  children: [
                                    const CircleAvatar(
                                      backgroundImage: NetworkImage(
                                        'https://images.unsplash.com/photo-1511367461989-f85a21fda167',
                                      ),
                                      radius: 18,
                                    ),
                                    const SizedBox(width: 10),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Text(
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
                                              style: style.regularWhite14
                                                  ?.copyWith(
                                                color: Colors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                const Text(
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
                              const Column(
                                children: [
                                  Icon(Icons.favorite,
                                      color: Colors.red, size: 32),
                                  SizedBox(height: 4),
                                  Text(
                                    '123',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ],
                              ),
                              20.hGap,
                              const Icon(
                                Icons.share_outlined,
                                color: Colors.white,
                                size: 32,
                              ),
                              20.hGap,
                              GestureDetector(
                                onTap: () {
                                  showModalBottomSheet(
                                    context: context,
                                    builder: (ctx) => CustomBottomSheetContent(
                                      outerPadding: EdgeInsets.zero,
                                      widget: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Container(
                                            width: 50,
                                            height: 5,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              color: Colors.grey,
                                            ),
                                          ),
                                          30.hGap,
                                          GestureDetector(
                                            behavior: HitTestBehavior.opaque,
                                            onTap: () {
                                              context.pop();
                                              showModalBottomSheet(
                                                context: context,
                                                builder: (ctx) =>
                                                    CustomBottomSheetContent(
                                                  outerPadding: EdgeInsets.zero,
                                                  widget: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      Container(
                                                        width: 50,
                                                        height: 5,
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                          color: Colors.grey,
                                                        ),
                                                      ),
                                                      10.hGap,
                                                      Text(
                                                        'Are you sure you want to delete?',
                                                        style: style.bold14,
                                                      ),
                                                      20.hGap,
                                                      Row(
                                                        children: [
                                                          Expanded(
                                                            child:
                                                                CommonElevatedButton(
                                                              shadow: true,
                                                              label: 'Delete',
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      5.hGap,
                                                      Row(
                                                        children: [
                                                          Expanded(
                                                            child:
                                                                CommonElevatedButton(
                                                              shadow: true,
                                                              isBorderEnable:
                                                                  true,
                                                              label: 'Cancel',
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              );
                                            },
                                            child: Row(
                                              children: [
                                                CustomSvgIcons(
                                                    icon: SvgIcons.deleteIcon),
                                                5.wGap,
                                                Text('Delete Shan',
                                                    style: style.bold14),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                                child: const Icon(
                                  Icons.more_horiz,
                                  size: 28,
                                  color: Colors.white,
                                ),
                              ),
                              70.hGap,
                            ],
                          ),
                        ],
                      ),
                      10.hGap,
                      const Row(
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
            );
          }),
    );
  }
}
