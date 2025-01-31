import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/community_screen/data/community_posts_model.dart'
    as comm;
import 'package:daiv/module/community_screen/data/community_temple_model.dart';
import 'package:daiv/module/community_screen/domain/community_repository_impl.dart';
import 'package:daiv/module/community_screen/presentation/bloc/community_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glassmorphism_widgets/glassmorphism_widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

class CommunityDetailsScreen extends StatefulWidget {
  const CommunityDetailsScreen({super.key, required this.community});

  final Content community;

  @override
  State<CommunityDetailsScreen> createState() => _CommunityDetailsScreenState();
}

class _CommunityDetailsScreenState extends State<CommunityDetailsScreen> {
  late CommunityBloc _communityBloc;
  comm.CommunityPostsModel? communityPosts;
  bool isLoading = false;
  bool canShare = true;

  @override
  void initState() {
    super.initState();
    _communityBloc = CommunityBloc(CommunityRepositoryImpl());
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    return BlocProvider(
      create: (context) => _communityBloc
        ..add(
          GetCommunityPostsEvent(
            widget.community.id.toString(),
          ),
        ),
      child: BlocConsumer<CommunityBloc, CommunityState>(
        listener: (context, state) {
          if (state is CommunityPostsFetchedState) {
            communityPosts = state.communityPosts;
            isLoading = false;
          }
          if (state is CommunitiesLoadingState) {
            isLoading = true;
          }
          if (state is ErrorLoadingCommunityPostsState) {
            isLoading = false;
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: PreferredSize(
              preferredSize: const Size.fromHeight(50), // Adjust height here
              child: AppBar(
                leadingWidth: 20,
                automaticallyImplyLeading: true,
                leading: IconButton(
                  onPressed: () => context.pop(),
                  icon: const Icon(
                    Icons.arrow_back_ios_new,
                    size: 15,
                  ),
                ),
                title: GestureDetector(
                  onTap: () {
                    context.push(Routes.communityInfo, extra: widget.community);
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 15,
                        backgroundImage: NetworkImage(
                          widget.community.templeThumbnail?.filePath ?? '',
                        ),
                      ),
                      10.wGap, // Space between the image and text
                      Flexible(
                        child: Text(
                          '${widget.community.templeName}',
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                centerTitle: false,
                backgroundColor: Colors.white,
                elevation: 0,
                actions: [
                  CustomSvgIcons(icon: SvgIcons.notificationIcon),
                  20.wGap,
                  CustomSvgIcons(
                    onTap: () async {
                      ShareResult result;
                      if (canShare) {
                        canShare = false;

                        result = await Share.share(
                            appLocalizations.communityChannelShare);

                        if (result.status == ShareResultStatus.dismissed ||
                            result.status == ShareResultStatus.success) {
                          canShare = true;
                        }
                      }
                    },
                    icon: SvgIcons.shareIcon,
                    height: 16,
                  ),
                  20.wGap,
                ],
              ),
            ),

            // CustomAppBar(
            //   automaticallyImplyLeading: true,
            //   leading: Row(
            //     // mainAxisSize: MainAxisSize.min, // Ensures the row only takes up necessary space
            //     children: [
            //       IconButton(
            //         onPressed: () => context.pop(),
            //         icon: const Icon(
            //           Icons.arrow_back_ios_new,
            //           size: 15,
            //         ),
            //       ),
            //     ],
            //   ),
            //   title: GestureDetector(
            //     onTap: () {
            //       context.push(Routes.communityInfo, extra: widget.community);
            //     },
            //     child: Row(
            //       mainAxisAlignment: MainAxisAlignment.start,
            //       children: [
            //         CircleAvatar(
            //           radius: 15,
            //           backgroundImage: NetworkImage(
            //             widget.community.templeThumbnail?.filePath ?? '',
            //           ),
            //         ),
            //         const SizedBox(width: 10), // Space between the image and text
            //         Text(
            //           '${widget.community.templeName}',
            //           style: const TextStyle(
            //             color: Colors.black,
            //             fontSize: 16,
            //             fontWeight: FontWeight.bold,
            //           ),
            //         ),
            //       ],
            //     ),
            //   ),
            // centerTitle: false,
            //   backgroundColor: Colors.white,
            //   elevation: 0,
            //   actions: [
            //     CustomSvgIcons(icon: SvgIcons.notificationIcon),
            //     20.wGap,
            //     CustomSvgIcons(icon: SvgIcons.shareIcon, height: 16),
            //     20.wGap,
            //   ],
            // ),
            body: communityPosts != null && communityPosts!.content.isNotEmpty
                ? ListView.builder(
                    padding: const EdgeInsets.all(16.0),
                    itemCount: communityPosts?.content.length ?? 0,
                    itemBuilder: (context, index) {
                      return CommunityCard(
                        post: communityPosts!.content[index],
                      );
                    },
                  )
                : isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : const Center(
                        child: Text('No posts found'),
                      ),
          );
        },
      ),
    );
  }
}

class CommunityCard extends StatefulWidget {
  const CommunityCard({super.key, required this.post});

  final comm.Content post;

  @override
  State<CommunityCard> createState() => _CommunityCardState();
}

class _CommunityCardState extends State<CommunityCard> {
  bool isLiked = false;
  bool canShare = true;
  int currPostLike = 0;

  @override
  void initState() {
    super.initState();
    isLiked = widget.post.like ?? false;
    currPostLike = widget.post.likeCount?.toInt() ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return SizedBox(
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
              child: Image.network(
                widget.post.thumbnailPhoto?.filePath ?? '',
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
                              "Uploaded on ${DateFormat('dd/MM/yyyy').format(widget.post.updatedAt ?? DateTime.now())}",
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
                                create: (context) =>
                                    CommunityBloc(CommunityRepositoryImpl()),
                                child:
                                    BlocBuilder<CommunityBloc, CommunityState>(
                                  builder: (context, state) {
                                    return GestureDetector(
                                      onTap: () {
                                        context.read<CommunityBloc>().add(
                                              LikeCommunityPostEvent(
                                                widget.post.id.toString(),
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
                                        color:
                                            isLiked ? theme.primaryColor : null,
                                      ),
                                    );
                                  },
                                ),
                              ),
                              5.wGap,
                              Text('$currPostLike', style: style.bold12),
                              10.wGap,
                              GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: () async {
                                  ShareResult result;
                                  if (canShare) {
                                    canShare = false;
                                    result = await Share.share(
                                        appLocalizations.communityPostShare);
                                    if (result.status ==
                                            ShareResultStatus.dismissed ||
                                        result.status ==
                                            ShareResultStatus.success) {
                                      canShare = true;
                                    }
                                  }
                                },
                                child: SvgPicture.asset(
                                  SvgIcons.shareIcon,
                                ),
                              ),
                              10.wGap,
                              // CustomSvgIcons(
                              //   onTap: () async {
                              //     ShareResult result;
                              //     if (canShare) {
                              //       canShare = false;
                              //       result = await Share.share(
                              //           appLocalizations.communityPostShare);
                              //       if (result.status ==
                              //               ShareResultStatus.dismissed ||
                              //           result.status ==
                              //               ShareResultStatus.success) {
                              //         canShare = true;
                              //       }
                              //     }
                              //   },
                              //   icon: SvgIcons.shareIcon,
                              //   height: 17,
                              // ),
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
                                    '${widget.post.eventName}',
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
                                  'Event date:${DateFormat('dd/MM/yyyy').format(widget.post.eventDate ?? DateTime.now())}',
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
                                    '${widget.post.eventDescription}',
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
    );
  }
}
