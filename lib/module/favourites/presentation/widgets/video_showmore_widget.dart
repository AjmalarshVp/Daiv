import 'package:daiv/module/account_settings/presentation/screens/account_settings_screen.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

import '../../data/video_model.dart';

class VideoShowmoreWidget extends StatefulWidget {
  final List<VideoItem> videoItems;

  const VideoShowmoreWidget({
    Key? key,
    required this.videoItems,
  }) : super(key: key);

  @override
  State<VideoShowmoreWidget> createState() => _VideoShowmoreWidgetState();
}

class _VideoShowmoreWidgetState extends State<VideoShowmoreWidget> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: widget.videoItems.map((video) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 164,
                    height: 120,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      image: DecorationImage(
                        image: AssetImage(video.imageUrl),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Align(
                      alignment: Alignment.bottomRight,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 26,
                          width: 54,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            color: Colors.black,
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          child: Text(
                            video.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  36.wGap,
                 Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                     Row(
                       mainAxisAlignment: MainAxisAlignment.start,
                       children: [
                            SizedBox(
                              height:36 ,
                              width: 116,
                              child: Text(
                                  video.videoName,
                                  textAlign: TextAlign.left,
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 2,
                                  style: const TextStyle(
                                    fontFamily: 'Manrope',
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                            ),
                            26.wGap,
                            CustomSvgIcons(
                              icon: SvgIcons.favoriteheart,
                            ),
                          ],
                        ),
                     12.hGap,
                     const SizedBox(
                       height:36 ,
                       width: 116,
                       child: Text(
                         'Vorem ipsum dolor sit amet, consectetur adipiscing elit.',
                         textAlign: TextAlign.left,
                         overflow: TextOverflow.ellipsis,
                         maxLines: 2,
                         style: TextStyle(
                           fontFamily: 'Manrope',
                           fontSize: 11,
                           color: Color(0xff67687C),
                           fontWeight: FontWeight.w400,
                         ),
                       ),
                     ),
                   ],
                 ),
                 ],
                ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
