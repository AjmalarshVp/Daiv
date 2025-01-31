import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/global_search/data/search_community_model.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glassmorphism_widgets/glassmorphism_widgets.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../community_screen/domain/community_repository_impl.dart';
import '../../../community_screen/presentation/bloc/community_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CommunitySearchCard extends StatefulWidget {
  const CommunitySearchCard({super.key, required this.posts});
  final List<CommunityPost> posts;

  @override
  State<CommunitySearchCard> createState() => _CommunitySearchCardState();
}

class _CommunitySearchCardState extends State<CommunitySearchCard> {
  bool canShare = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalizations = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        TextWidget(
          textContent: 'Community channel',
          tStyle: style.bold16!,
        ),
        10.hGap,
        SizedBox(
          height: 388.h,
          child: ListView.builder(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemCount: widget.posts.length,
            itemBuilder: (context, index) {
              final post = widget.posts[index];
              bool isLiked = post.like ?? false;
              int currPostLike = post.likeCount?.toInt() ?? 0;
              return Card(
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
                      child: Image.network(
                        post.thumbnailPhoto?.filePath ?? '',
                        height: MediaQuery.sizeOf(context).height * 0.2,
                        width: size.width * 0.9,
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
                                      "Uploaded on ${DateFormat('dd/MM/yyyy').format(post.updatedAt ?? DateTime.now())}",
                                      style: style.regular14lightGrey?.copyWith(
                                        color: const Color(0xFF67687C),
                                      ),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  right: -20,
                                  top: 5,
                                  child: Row(
                                    children: [
                                      BlocProvider(
                                        create: (context) => CommunityBloc(
                                            CommunityRepositoryImpl()),
                                        child: BlocBuilder<CommunityBloc,
                                            CommunityState>(
                                          builder: (context, state) {
                                            return GestureDetector(
                                              onTap: () {
                                                context
                                                    .read<CommunityBloc>()
                                                    .add(
                                                      LikeCommunityPostEvent(
                                                        post.id.toString(),
                                                      ),
                                                    );
                                                setState(() {
                                                  isLiked = !isLiked;
                                                });
                                                if (isLiked) {
                                                  currPostLike++;
                                                } else {
                                                  currPostLike--;
                                                }
                                              },
                                              child: CustomSvgIcons(
                                                icon: SvgIcons.likeIcon,
                                                color: isLiked
                                                    ? theme.primaryColor
                                                    : null,
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                      // CustomSvgIcons(
                                      //   icon: SvgIcons.tumbs_up,
                                      //   height: 17,
                                      // ),
                                      5.wGap,
                                      Text('$currPostLike',
                                          style: style.bold12),
                                      15.wGap,
                                      GestureDetector(
                                        onTap: () async {
                                          print('object');
                                          ShareResult result;
                                          if (canShare) {
                                            canShare = false;
                                            result = await Share.share(
                                                appLocalizations
                                                    .communityPostShare);
                                            if (result.status ==
                                                    ShareResultStatus
                                                        .dismissed ||
                                                result.status ==
                                                    ShareResultStatus.success) {
                                              canShare = true;
                                            }
                                          }
                                        },
                                        child: CustomSvgIcons(
                                          icon: SvgIcons.shareIcon,
                                          height: 17,
                                        ),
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
                                        SizedBox(
                                          width: 150.w,
                                          child: Text(
                                            '${post.eventName}',
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.black87,
                                            ),
                                          ),
                                        ),
                                        // 100.wGap,
                                        const Spacer(),
                                        Text(
                                          'Event date:${DateFormat('dd/MM/yyyy').format(post.eventDate ?? DateTime.now())}',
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
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.8,
                                    child: Row(
                                      children: [
                                        Flexible(
                                          child: Text(
                                            '${post.eventDescription}',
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
              );
            },
          ),
        ),
      ],
    );
  }
}
