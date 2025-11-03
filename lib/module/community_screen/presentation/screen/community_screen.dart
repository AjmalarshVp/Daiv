import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/community_screen/data/community_temple_model.dart';
import 'package:daiv/module/community_screen/domain/community_repository_impl.dart';
import 'package:daiv/module/community_screen/presentation/bloc/community_bloc.dart';
import 'package:daiv/module/home_screen/presentation/widgets/create_temple.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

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
  bool isLoading = false;

  List<Content> exploreCommList = [];
  List<Content> communityList = [];

  @override
  Widget build(BuildContext context) {
    final ThemeData themeData = Theme.of(context);
    final appLocalization = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: appLocalization.community,
        titleStyle: style.bold16?.copyWith(
          fontFamily: "CabinetGrotesk",
          fontWeight: FontWeight.w500,
        ),
        searchIcon: false,
        notificationIcon: true,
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
                                  AssetsPath.diyaImage,
                                  fit: BoxFit.contain,
                                )),
                            10.wGap,
                            Text(
                              appLocalization.communityChannels,
                              style: style.bold18?.copyWith(
                                fontFamily: "CabinetGrotesk",
                                fontWeight: FontWeight.w700,
                              ),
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
                                print(
                                    "taped temple  ${communityList[index].toString()} ");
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
                        Row(
                          children: [
                            10.wGap,
                            SizedBox(
                              width: 25,
                              child: Image.asset(
                                AssetsPath.diyaImage,
                                fit: BoxFit.contain,
                              ),
                            ),
                            10.wGap,
                            Text(
                              appLocalization.exploreChannels,
                              style: style.bold18?.copyWith(
                                fontFamily: "CabinetGrotesk",
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const Spacer(),
                            GestureDetector(
                              onTap: () {
                                context
                                    .push(
                                  Routes.exploreListScreen,
                                  extra: exploreCommList,
                                )
                                    .then((v) {
                                  if (context.mounted) {
                                    context
                                        .read<CommunityBloc>()
                                        .add(GetCommunityEvent());
                                  }
                                });
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  appLocalization.seeMore,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge!
                                      .copyWith(
                                        color: const Color(0xff8C5E26),
                                        decoration: TextDecoration.underline,
                                        decorationColor:
                                            const Color(0xff8C5E26),
                                      ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: (exploreCommList.length < 10)
                              ? exploreCommList.length
                              : 10,
                          itemBuilder: (context, index) {
                            return ExploreChannelWidget(
                              channel: exploreCommList[index],
                              onTap: () {
                                print("thsi commatiny  page nvaigation");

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
        print('joined');
        communityList.add(i);
      } else {
        print('explore comm');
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
    final style = themeData.extension<TextStyleThemeExtension>()!;
    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        backgroundImage:
            NetworkImage(community.templeThumbnail?.filePath ?? ''),
      ),
      title: Text(
        community.templeName ?? '',
        style: style.bold16?.copyWith(
          fontFamily: "CabinetGrotesk",
          fontWeight: FontWeight.w700,
        ),
      ),
      subtitle: Text(
        community.mythology ?? '',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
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
    final localization = AppLocalizations.of(context)!;
    final style = themeData.extension<TextStyleThemeExtension>()!;
    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        backgroundImage: NetworkImage(channel.templeThumbnail?.filePath ?? ''),
      ),
      title: Text(
        channel.templeName ?? '',
        style: style.bold16?.copyWith(
          fontFamily: "CabinetGrotesk",
          fontWeight: FontWeight.w700,
        ),
      ),
      subtitle: Text(
        '${channel.followerCount?.toInt()} ${localization.followers}',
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
          child: Text(localization.justjoin, style: TextStyle(fontSize: 15)),
        ),
      ),
    );
  }
}
