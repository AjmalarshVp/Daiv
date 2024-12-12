import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_bottom_sheet.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ReelsLandingPage extends StatelessWidget {
  const ReelsLandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    return CustomScaffold(
      body: PageView.builder(
        itemCount: 5,
        scrollDirection: Axis.vertical,
        itemBuilder: (ctx, idx) => Stack(
          children: [
            Positioned.fill(
              child: Image.network(
                'https://wallpapercave.com/wp/wp6766867.jpg',
                fit: BoxFit.cover,
              ),
            ),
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
                                  crossAxisAlignment: CrossAxisAlignment.start,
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
                              Icon(Icons.favorite, color: Colors.red, size: 32),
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Center(
                                        child: Container(
                                          width: 50,
                                          height: 5,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ),
                                      30.hGap,
                                      GestureDetector(
                                        onTap: () {
                                          context.pop();
                                          showModalBottomSheet(
                                            context: context,
                                            builder: (ctx) =>
                                                CustomBottomSheetContent(
                                              outerPadding: EdgeInsets.zero,
                                              widget: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Container(
                                                    width: 50,
                                                    height: 5,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10),
                                                      color: Colors.grey,
                                                    ),
                                                  ),
                                                  10.hGap,
                                                  ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                      100,
                                                    ),
                                                    child: Image.network(
                                                      'https://avatars.githubusercontent.com/u/2761597?v=4',
                                                      fit: BoxFit.cover,
                                                      width: 40,
                                                      height: 40,
                                                    ),
                                                  ),
                                                  10.hGap,
                                                  Text.rich(
                                                    TextSpan(
                                                      text:
                                                          'Are you sure you want to unfollow ',
                                                      style:
                                                          style.regularGrey14,
                                                      children: [
                                                        TextSpan(
                                                          text: '@rohan.g?',
                                                          style:
                                                              style.boldGrey14,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  10.hGap,
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child:
                                                            CommonElevatedButton(
                                                          label: 'Unfollow',
                                                          shadow: true,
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
                                                          label: 'Cancel',
                                                          shadow: true,
                                                          isBorderEnable: true,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                        child: Text(
                                          'Unfollow',
                                          style: style.bold14,
                                        ),
                                      ),
                                      15.hGap,
                                      GestureDetector(
                                        onTap: () {
                                          context.pop();
                                          showModalBottomSheet(
                                            context: context,
                                            builder: (ctx) =>
                                                CustomBottomSheetContent(
                                              outerPadding: EdgeInsets.zero,
                                              widget: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Icon(
                                                        Icons
                                                            .check_circle_outline,
                                                        color: Colors.green,
                                                      ),
                                                      5.wGap,
                                                      Text(
                                                        'Thanks for the feedback',
                                                        style: style.bold16,
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                        child: Text('Not Interested',
                                            style: style.bold14),
                                      ),
                                      15.hGap,
                                      GestureDetector(
                                        onTap: () {
                                          context.pop();
                                          showModalBottomSheet(
                                            context: context,
                                            builder: (ctx) =>
                                                CustomBottomSheetContent(
                                              outerPadding: EdgeInsets.zero,
                                              widget: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Container(
                                                    width: 50,
                                                    height: 5,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10),
                                                      color: Colors.grey,
                                                    ),
                                                  ),
                                                  20.hGap,
                                                  Text(
                                                    'Report',
                                                    style: style.bold14,
                                                  ),
                                                  10.hGap,
                                                  Text(
                                                    'Why are you reporting this post?',
                                                    style: style.regularGrey14,
                                                  ),
                                                  15.hGap,
                                                  Row(
                                                    children: [
                                                      Radio(
                                                        value: false,
                                                        groupValue: false,
                                                        fillColor:
                                                            WidgetStateProperty
                                                                .all<Color>(theme
                                                                    .primaryColor),
                                                        onChanged: (val) {},
                                                      ),
                                                      Text('Irrelavant'),
                                                    ],
                                                  ),
                                                  5.hGap,
                                                  Row(
                                                    children: [
                                                      Radio(
                                                        value: false,
                                                        groupValue: false,
                                                        fillColor:
                                                            WidgetStateProperty
                                                                .all<Color>(theme
                                                                    .primaryColor),
                                                        onChanged: (val) {},
                                                      ),
                                                      Text('I just dont like'),
                                                    ],
                                                  ),
                                                  5.hGap,
                                                  Row(
                                                    children: [
                                                      Radio(
                                                        value: false,
                                                        groupValue: false,
                                                        fillColor:
                                                            WidgetStateProperty
                                                                .all<Color>(theme
                                                                    .primaryColor),
                                                        onChanged: (val) {},
                                                      ),
                                                      Text('Unwanted content'),
                                                    ],
                                                  ),
                                                  5.hGap,
                                                  Row(
                                                    children: [
                                                      Radio(
                                                        value: false,
                                                        groupValue: false,
                                                        fillColor:
                                                            WidgetStateProperty
                                                                .all<Color>(theme
                                                                    .primaryColor),
                                                        onChanged: (val) {},
                                                      ),
                                                      Text(
                                                          'Scam, fraud or spam'),
                                                    ],
                                                  ),
                                                  5.hGap,
                                                  Row(
                                                    children: [
                                                      Radio(
                                                        value: false,
                                                        groupValue: false,
                                                        fillColor:
                                                            WidgetStateProperty
                                                                .all<Color>(theme
                                                                    .primaryColor),
                                                        onChanged: (val) {},
                                                      ),
                                                      Text(
                                                          'Violence, hate or explorition'),
                                                    ],
                                                  ),
                                                  5.hGap,
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child:
                                                            CommonElevatedButton(
                                                          label: 'Submit',
                                                          shadow: true,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  5.hGap,
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                        child: Text(
                                          'Report',
                                          style: style.bold14,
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
            Positioned(
              top: 40,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  10.wGap,
                  Text(
                    'Shan',
                    style: style.bold16?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  280.wGap,
                  const Icon(
                    Icons.camera_alt_outlined,
                    color: Colors.white,
                    size: 25,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
