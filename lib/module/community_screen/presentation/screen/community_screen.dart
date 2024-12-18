import 'package:daiv/common_import.dart';
import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/home_screen/presentation/widgets/create_temple.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

import 'package:flutter/material.dart';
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
class CommunityScreen extends StatelessWidget {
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

    // Add more items here
  ];

  final List<ExploreChannel> exploreChannels = [
    ExploreChannel(
      title: 'Kedarnath',
      imageUrl:
          'https://media.istockphoto.com/id/508628776/photo/sunset-over-kandariya-mahadeva-temple.jpg?s=612x612&w=0&k=20&c=YOpVZmLiY4ccl_aoWRJhfqLpNEDgjyOGuTAKbobCO-U=',
      followers: 200,
    ),
    ExploreChannel(
      title: 'Isha Foundation',
      imageUrl:
          'https://media.istockphoto.com/id/508628776/photo/sunset-over-kandariya-mahadeva-temple.jpg?s=612x612&w=0&k=20&c=YOpVZmLiY4ccl_aoWRJhfqLpNEDgjyOGuTAKbobCO-U=',
      followers: 200,
    ),
    ExploreChannel(
      title: 'Isha Foundation',
      imageUrl:
          'https://media.istockphoto.com/id/508628776/photo/sunset-over-kandariya-mahadeva-temple.jpg?s=612x612&w=0&k=20&c=YOpVZmLiY4ccl_aoWRJhfqLpNEDgjyOGuTAKbobCO-U=',
      followers: 200,
    ),
    ExploreChannel(
      title: 'Isha Foundation',
      imageUrl:
          'https://media.istockphoto.com/id/508628776/photo/sunset-over-kandariya-mahadeva-temple.jpg?s=612x612&w=0&k=20&c=YOpVZmLiY4ccl_aoWRJhfqLpNEDgjyOGuTAKbobCO-U=',
      followers: 200,
    ),
    ExploreChannel(
      title: 'Isha Foundation',
      imageUrl:
          'https://media.istockphoto.com/id/508628776/photo/sunset-over-kandariya-mahadeva-temple.jpg?s=612x612&w=0&k=20&c=YOpVZmLiY4ccl_aoWRJhfqLpNEDgjyOGuTAKbobCO-U=',
      followers: 200,
    ),

    // Add more items here
  ];

  CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData themeData = Theme.of(context);

    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Community'),
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              child: Row(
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
                  const Spacer(),
                  Text(
                    "See More",
                    style: themeData
                        .extension<TextStyleThemeExtension>()
                        ?.medium15!
                        .copyWith(
                          color: const Color(0xff8C5E26),
                          decoration: TextDecoration.underline,
                          decorationColor: const Color(0xff8C5E26),
                        ),
                  ),
                ],
              ),
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: communityChannels.length,
            itemBuilder: (context, index) {
              return CommunityChannelWidget(
                channel: communityChannels[index],
              );
            },
          ),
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
                      )),
                  10.wGap,
                  Text(
                    "Explore Channels",
                    style: themeData
                        .extension<TextStyleThemeExtension>()
                        ?.bold16!
                        .copyWith(color: Colors.black),
                  ),
                  const Spacer(),
                  Text(
                    "See More",
                    style: themeData
                        .extension<TextStyleThemeExtension>()
                        ?.medium15!
                        .copyWith(
                          color: const Color(0xff8C5E26),
                          decoration: TextDecoration.underline,
                          decorationColor: const Color(0xff8C5E26),
                        ),
                  ),
                ],
              )

              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     Text(
              //       'Explore Channel',
              //       style: themeData
              //           .extension<TextStyleThemeExtension>()!
              //           .bold16!
              //           .copyWith(color: Colors.black),
              //     ),
              //     TextButton(
              //       onPressed: () {
              //         // Handle See More
              //       },
              //       child: Text(
              //         'See More',
              //         style: themeData
              //             .extension<TextStyleThemeExtension>()!
              //             .regular13!
              //             .copyWith(color: Colors.black),
              //       ),
              //     ),
              //   ],
              // ),
              ),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: exploreChannels.length,
            itemBuilder: (context, index) {
              return ExploreChannelWidget(
                channel: exploreChannels[index],
              );
            },
          ),
        ],
      ),
    );
  }
}

// Community Channel Widget
class CommunityChannelWidget extends StatelessWidget {
  final CommunityChannel channel;

  const CommunityChannelWidget({super.key, required this.channel});

  @override
  Widget build(BuildContext context) {
    final ThemeData themeData = Theme.of(context);

    return ListTile(
      leading: CircleAvatar(
        backgroundImage: NetworkImage(channel.imageUrl),
      ),
      title: Text(channel.title,
          style: themeData
              .extension<TextStyleThemeExtension>()!
              .bold16!
              .copyWith(color: Colors.black)),
      subtitle: Text(
        channel.description,
        style: themeData
            .extension<TextStyleThemeExtension>()!
            .regular13!
            .copyWith(color: Colors.black),
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            channel.date,
            style: themeData
                .extension<TextStyleThemeExtension>()!
                .medium12!
                .copyWith(color: Colors.black),
          ),
          5.hGap,
          if (channel.notificationCount > 0)
            CircleAvatar(
              radius: 12,
              backgroundColor: const Color(0xffCA843A),
              child: Text(
                channel.notificationCount.toString(),
                style: const TextStyle(color: Colors.black, fontSize: 12),
              ),
            ),
        ],
      ),
    );
  }
}

class ExploreChannelWidget extends StatelessWidget {
  final ExploreChannel channel;

  const ExploreChannelWidget({super.key, required this.channel});

  @override
  Widget build(BuildContext context) {
    final ThemeData themeData = Theme.of(context);

    return ListTile(
      leading: CircleAvatar(
        backgroundImage: NetworkImage(channel.imageUrl),
      ),
      title: Text(channel.title,
          style: themeData
              .extension<TextStyleThemeExtension>()!
              .bold16!
              .copyWith(color: Colors.black)),
      subtitle: Text(
        '${channel.followers} followers',
        style: themeData
            .extension<TextStyleThemeExtension>()!
            .medium12!
            .copyWith(color: Colors.black),
      ),
      trailing: Container(
        width: 80,
        height: 40,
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
            ]),
        child: UnicornOutlineButton(
          strokeWidth: 2,
          radius: 10,
          gradient: const LinearGradient(colors: [
            //
            Color(0xffF2CF66),
            Color(0xffFFEAAE),
            Color(0xffCD9738)
          ]),
          child: const Text('Join', style: TextStyle(fontSize: 16)),
          onPressed: () {
            context.push(Routes.communityDetailsScreen);
          },
        ),
      ),

      // ElevatedButton(
      //   onPressed: () {},
      //   child: const Text('Join'),
      //   style: ElevatedButton.styleFrom(
      //     foregroundColor: Colors.red,
      //     backgroundColor: Colors.grey,
      //     padding: EdgeInsets.symmetric(horizontal: 30.0, vertical: 8.0),
      //     shape: RoundedRectangleBorder(
      //       borderRadius: BorderRadius.circular(10),
      //     ),
      //   ),
      // ),
    );
  }
}
