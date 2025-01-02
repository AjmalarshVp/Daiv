import 'package:daiv/common_import.dart';
import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/community_screen/data/community_temple_model.dart';
import 'package:daiv/module/community_screen/domain/community_repository_impl.dart';
import 'package:daiv/module/community_screen/presentation/bloc/community_bloc.dart';
import 'package:daiv/module/home_screen/presentation/widgets/create_temple.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart';
import 'explore_channels_list_screen.dart';

class CommunityChannel {
  final String title;
  final String description;
  final String imageUrl;
  final String date;
  final int notificationCount;

  CommunityChannel({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.date,
    required this.notificationCount,
  });
}

class ExploreChannel {
  final String title;
  final String imageUrl;
  final int followers;

  ExploreChannel({
    required this.title,
    required this.imageUrl,
    required this.followers,
  });
}

// Main Screen
class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  final List<CommunityChannel> communityChannels = [
    CommunityChannel(
      title: 'Sri Ayyapa Swamy',
      description: 'Good morning devotees',
      imageUrl:
          'https://media.istockphoto.com/id/508628776/photo/sunset-over-kandariya-mahadeva-temple.jpg?s=612x612&w=0&k=20&c=YOpVZmLiY4ccl_aoWRJhfqLpNEDgjyOGuTAKbobCO-U=',
      date: '07/10/24',
      notificationCount: 2,
    ),
    CommunityChannel(
      title: 'Marudhamalai Murgan Temple',
      description: 'Murga the almighty 🙏',
      imageUrl:
          'https://media.istockphoto.com/id/508628776/photo/sunset-over-kandariya-mahadeva-temple.jpg?s=612x612&w=0&k=20&c=YOpVZmLiY4ccl_aoWRJhfqLpNEDgjyOGuTAKbobCO-U=',
      date: '07/10/24',
      notificationCount: 3,
    ),
    CommunityChannel(
      title: 'Marudhamalai Murgan Temple',
      description: 'Murga the almighty 🙏',
      imageUrl:
          'https://media.istockphoto.com/id/508628776/photo/sunset-over-kandariya-mahadeva-temple.jpg?s=612x612&w=0&k=20&c=YOpVZmLiY4ccl_aoWRJhfqLpNEDgjyOGuTAKbobCO-U=',
      date: '07/10/24',
      notificationCount: 3,
    ),
    CommunityChannel(
      title: 'Marudhamalai Murgan Temple',
      description: 'Murga the almighty 🙏',
      imageUrl:
          'https://media.istockphoto.com/id/508628776/photo/sunset-over-kandariya-mahadeva-temple.jpg?s=612x612&w=0&k=20&c=YOpVZmLiY4ccl_aoWRJhfqLpNEDgjyOGuTAKbobCO-U=',
      date: '07/10/24',
      notificationCount: 3,
    ),
    CommunityChannel(
      title: 'Marudhamalai Murgan Temple',
      description: 'Murga the almighty 🙏',
      imageUrl:
          'https://media.istockphoto.com/id/508628776/photo/sunset-over-kandariya-mahadeva-temple.jpg?s=612x612&w=0&k=20&c=YOpVZmLiY4ccl_aoWRJhfqLpNEDgjyOGuTAKbobCO-U=',
      date: '07/10/24',
      notificationCount: 3,
    ),
  ];

  bool isLoading = false;

  List<Content> exploreCommList = [];
  List<Content> communityList = [];

  @override
  Widget build(BuildContext context) {
    final ThemeData themeData = Theme.of(context);

    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Community',
        action: [
          CustomSvgIcons(icon: SvgIcons.searchIcon),
          const SizedBox(width: 25),
          CustomSvgIcons(icon: SvgIcons.notificationdot),
          const SizedBox(width: 15),
          CustomSvgIcons(icon: SvgIcons.heart),
          const SizedBox(width: 15),
        ],
      ),
      body: SafeArea(
        child: BlocProvider(
          create: (context) => CommunityBloc(CommunityRepositoryImpl())
            ..add(
              GetCommunityEvent(),
            ),
          child: BlocConsumer<CommunityBloc, CommunityState>(
            listener: (context, state) {
              if (state is CommunitiesLoadingState) {
                isLoading = true;
              }
              if (state is CommunityFetchedState) {
                _filterOutCommunities(state.communities.content);
                isLoading = false;
              }
              if (state is ErrorFetchingCommunityState) {
                isLoading = false;
              }
            },
            builder: (context, state) {
              if (isLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              return ListView(
                children: [
                  Visibility(
                    visible: communityList.isNotEmpty,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            10.wGap,
                            SizedBox(
                                width: 25,
                                child: Image.asset(
                                  "assets/png/Group 3.png",
                                  fit: BoxFit.contain,
                                )),
                            10.wGap,
                            Text(
                              "Community Channels",
                              style: themeData
                                  .extension<TextStyleThemeExtension>()
                                  ?.bold16!
                                  .copyWith(color: Colors.black),
                            ),
                          ],
                        ),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: communityList.length,
                          itemBuilder: (context, index) {
                            return CommunityChannelWidget(
                              community: communityList[index],
                              onTap: () {
                                context
                                    .push(
                                  Routes.communityDetailsScreen,
                                  extra: communityList[index],
                                )
                                    .then((v) {
                                  if (context.mounted) {
                                    context
                                        .read<CommunityBloc>()
                                        .add(GetCommunityEvent());
                                  }
                                });
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  Visibility(
                    visible: exploreCommList.isNotEmpty,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              10.wGap,
                              SizedBox(
                                width: 25,
                                child: Image.asset(
                                  "assets/png/Group 3.png",
                                  fit: BoxFit.contain,
                                ),
                              ),
                              10.wGap,
                              Text(
                                "Explore Channels",
                                style: themeData
                                    .extension<TextStyleThemeExtension>()
                                    ?.bold16!
                                    .copyWith(color: Colors.black),
                              ),
                              const Spacer(),
                              GestureDetector(
                                onTap: () {
                                  context.push(Routes.exploreListScreen,
                                    extra:exploreCommList,
                                  );
                                },
                                child: Text(
                                  "See More",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge!
                                      .copyWith(
                                    color: const Color(0xff8C5E26),
                                    decoration: TextDecoration.underline,
                                    decorationColor: const Color(0xff8C5E26),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: exploreCommList.length,
                          itemBuilder: (context, index) {
                            return ExploreChannelWidget(
                              channel: exploreCommList[index],
                              onTap: () {
                                context
                                    .push(
                                  Routes.communityInfo,
                                  extra: exploreCommList[index],
                                )
                                    .then((v) {
                                  if (context.mounted) {
                                    context
                                        .read<CommunityBloc>()
                                        .add(GetCommunityEvent());
                                  }
                                });
                              },
                              onJoinTap: () {
                                context.read<CommunityBloc>().add(
                                      JoinCommunityEvent(
                                        exploreCommList[index].id.toString(),
                                      ),
                                    );
                                context
                                    .read<CommunityBloc>()
                                    .add(GetCommunityEvent());
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  void _filterOutCommunities(List<Content> content) {
    communityList.clear();
    exploreCommList.clear();
    for (var i in content) {
      if (i.join ?? false) {
        communityList.add(i);
      } else {
        exploreCommList.add(i);
      }
    }
  }
}

// Community Channel Widget
class CommunityChannelWidget extends StatelessWidget {
  final Content community;
  final VoidCallback? onTap;

  const CommunityChannelWidget(
      {super.key, required this.community, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final ThemeData themeData = Theme.of(context);

    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        backgroundImage:
            NetworkImage(community.templeThumbnail?.filePath ?? ''),
      ),
      title: Text(community.templeName ?? '',
          style: themeData
              .extension<TextStyleThemeExtension>()!
              .bold16!
              .copyWith(color: Colors.black)),
      subtitle: Text(
        community.mythology ?? 'Murga the almighty',
        style:
            themeData.extension<TextStyleThemeExtension>()!.regular14lightGrey,
      ),
    );
  }
}

class ExploreChannelWidget extends StatelessWidget {
  final Content channel;
  final VoidCallback? onJoinTap;
  final VoidCallback? onTap;

  const ExploreChannelWidget({
    super.key,
    required this.channel,
    this.onJoinTap,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData themeData = Theme.of(context);
    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        backgroundImage: NetworkImage(channel.templeThumbnail?.filePath ?? ''),
      ),
      title: Text(channel.templeName ?? '',
          style: themeData
              .extension<TextStyleThemeExtension>()!
              .bold16!
              .copyWith(color: Colors.black)),
      subtitle: Text(
        '${channel.followerCount?.toInt()} followers',
        style: themeData
            .extension<TextStyleThemeExtension>()!
            .medium12!
            .copyWith(color: Colors.black),
      ),
      trailing: Container(
        width: 60,
        height: 30,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(10)),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.transparent.withOpacity(0.3),
              spreadRadius: 4,
              blurRadius: 10,
              offset: const Offset(0, 3),
            )
          ],
        ),
        child: UnicornOutlineButton(
          strokeWidth: 2,
          radius: 10,
          gradient: const LinearGradient(
            colors: [Color(0xffF2CF66), Color(0xffFFEAAE), Color(0xffCD9738)],
          ),
          onPressed: onJoinTap,
          child: const Text('Join', style: TextStyle(fontSize: 15)),
        ),
      ),
    );
  }
}
