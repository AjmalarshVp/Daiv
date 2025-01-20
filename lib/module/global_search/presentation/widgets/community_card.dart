import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glassmorphism_widgets/glassmorphism_widgets.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../community_screen/domain/community_repository_impl.dart';
import '../../../community_screen/presentation/bloc/community_bloc.dart';

class CommunitySearchCard extends StatefulWidget {
  const CommunitySearchCard({super.key});


  @override
  State<CommunitySearchCard> createState() => _CommunitySearchCardState();
}
bool isLiked = false;
int currPostLike = 0;

class _CommunitySearchCardState extends State<CommunitySearchCard> {
  @override
  // void initState() {
  //   super.initState();
  //   isLiked = widget.post.like ?? false;
  //   currPostLike = widget.post.likeCount?.toInt() ?? 0;
  // }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextWidget(
              textContent: 'Community channel',
              tStyle: style.bold16!,
            ),

          ],
        ),
        SizedBox(height: 10,),
        SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.42,
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                    bottomRight: Radius.circular(60),
                  ),
                  child: Image.asset(
                    AssetsPath.community_image,
                    height: MediaQuery.sizeOf(context).height * 0.2,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  bottom: 10,
                  child: Container(
                    height: MediaQuery.sizeOf(context).height * 0.23,
                    width: double.maxFinite,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(12),
                        bottomLeft: Radius.circular(12),
                        bottomRight: Radius.circular(12),
                      ),
                      color: Colors.white,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        22.hGap,
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            GlassContainer(
                              border: 0,
                              blur: 7,
                              width: MediaQuery.sizeOf(context).width * 0.8,
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(12),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8),
                                child: Text(
                                  "Uploaded on 24/10/2024",
                                  style: style.regular14lightGrey,
                                ),
                              ),
                            ),
                            Positioned(
                              right: -20,
                              top: 5,
                              child: Row(
                                children: [
                                  // BlocProvider(
                                  //   create: (context) =>
                                  //       CommunityBloc(CommunityRepositoryImpl()),
                                  //   child:
                                  //   BlocBuilder<CommunityBloc, CommunityState>(
                                  //     builder: (context, state) {
                                  //       return GestureDetector(
                                  //         onTap: () {
                                  //           context.read<CommunityBloc>().add(
                                  //             LikeCommunityPostEvent(
                                  //               widget.post.id.toString(),
                                  //             ),
                                  //           );
                                  //           setState(() {
                                  //             isLiked = !isLiked;
                                  //           });
                                  //           if (isLiked) {
                                  //             currPostLike++;
                                  //           } else {
                                  //             currPostLike--;
                                  //           }
                                  //         },
                                  //         child: CustomSvgIcons(
                                  //           icon: SvgIcons.likeIcon,
                                  //           color:
                                  //           isLiked ? theme.primaryColor : null,
                                  //         ),
                                  //       );
                                  //     },
                                  //   ),
                                  // ),
                                  CustomSvgIcons(
                                    icon: SvgIcons.tumbs_up,
                                    height: 17.h,
                                  ),
                                  5.wGap,
                                  Text('12k', style: style.bold12),
                                  15.wGap,
                                  CustomSvgIcons(
                                    icon: SvgIcons.shareIcon,
                                    height: 17,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 5),

                              SizedBox(
                                width: 320.w,
                                child: Row(
                                  children: [
                                    Text(
                                      'Kedarnath',
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    // 100.wGap,
                                    const Spacer(),
                                    Text(
                                      'Event date:Event date: 29/12/2024}',
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 5),
                              SizedBox(
                                width: MediaQuery.sizeOf(context).width * 0.8,
                                child: Row(
                                  children: [
                                    Flexible(
                                      child: Text(
                                        'We are thrilled to invite you to join us for our Annual Diwali Festival at Sri Radha Krishna Temple on Saturday',
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 4,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
