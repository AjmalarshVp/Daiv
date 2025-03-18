// import 'package:daiv/module/community_screen/domain/community_repository_impl.dart';
// import 'package:daiv/utils/constants/routes_name.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:go_router/go_router.dart';
// import '../../../home_screen/presentation/widgets/create_temple.dart';
// import '../bloc/community_bloc.dart';
// import 'package:daiv/module/community_screen/data/community_temple_model.dart';
//
// class Community {
//   final String title;
//   final String description;
//   final String imageUrl;
//   final String date;
//   final int notificationCount;
//   final String id;
//
//   Community({
//     required this.title,
//     required this.description,
//     required this.imageUrl,
//     required this.date,
//     required this.notificationCount,
//     required this.id,
//   });
// }
//
// class ExploreChannelsListwidget extends StatefulWidget {
//   final VoidCallback? onJoinTap;
//   final List<Content> data;
//
//   const ExploreChannelsListwidget({
//     super.key,
//     this.onJoinTap,
//     required this.data,
//   });
//
//   @override
//   _ExploreChannelsListwidgetState createState() =>
//       _ExploreChannelsListwidgetState();
// }
//
// class _ExploreChannelsListwidgetState extends State<ExploreChannelsListwidget> {
//   int currPage = 1;
//   final _scrollController = ScrollController();
//   int totalTemples = 0;
//
//   @override
//   void initState() {
//     super.initState();
//     temples = widget.data;
//     totalTemples = temples.length;
//     context.read<CommunityBloc>().add(GetCommunityEvent(currPage: currPage++));
//     _scrollController.addListener(
//       () {
//         if (_scrollController.position.atEdge) {
//           print('at edge');
//           print('total length -> $totalTemples');
//           if (_scrollController.position.pixels ==
//                   _scrollController.position.maxScrollExtent &&
//               temples.length < totalTemples) {
//             print('inside inner if');
//             context
//                 .read<CommunityBloc>()
//                 .add(GetCommunityEvent(currPage: currPage++));
//           }
//         }
//       },
//     );
//   }
//
//   List<Content> temples = [];
//   bool isLoading = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<CommunityBloc, CommunityState>(
//       listener: (context, state) {
//         if (state is CommunitiesLoadingState) {
//           isLoading = true;
//         }
//         if (state is CommunityFetchedState) {
//           temples.addAll(state.communities.content);
//           totalTemples = temples.length;
//           isLoading = false;
//         }
//         if (state is ErrorFetchingCommunityState) {
//           isLoading = false;
//         }
//       },
//       builder: (context, state) {
//         return Column(
//           children: [
//             Expanded(
//               child: ListView.builder(
//                 controller: _scrollController,
//                 itemCount: totalTemples,
//                 itemBuilder: (context, index) {
//                   final community = temples[index];
//                   return GestureDetector(
//                     onTap: () {
//                       context
//                           .push(Routes.communityInfo, extra: community)
//                           .then((v) {
//                         bool result = v as bool;
//                         if (result) {
//                           setState(() {
//                             widget.data.removeAt(index);
//                           });
//                         }
//                       });
//                     },
//                     child: ListTile(
//                       leading: CircleAvatar(
//                         backgroundImage: NetworkImage(
//                           community.templeThumbnail?.filePath ?? '',
//                         ),
//                       ),
//                       title: Text(
//                         community.templeName ?? '',
//                         style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                               fontWeight: FontWeight.bold,
//                               fontSize: 16,
//                               color: Colors.black,
//                             ),
//                       ),
//                       subtitle: Text(
//                         '${community.followerCount.toString()} Followers', // Replace with dynamic data
//                         style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                               fontSize: 12,
//                               color: Colors.black,
//                             ),
//                       ),
//                       trailing: Container(
//                         width: 60,
//                         height: 30,
//                         decoration: BoxDecoration(
//                           borderRadius:
//                               const BorderRadius.all(Radius.circular(10)),
//                           color: Colors.white,
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.transparent.withOpacity(0.3),
//                               spreadRadius: 4,
//                               blurRadius: 10,
//                               offset: const Offset(0, 3),
//                             )
//                           ],
//                         ),
//                         child: UnicornOutlineButton(
//                           strokeWidth: 2,
//                           radius: 10,
//                           gradient: const LinearGradient(
//                             colors: [
//                               Color(0xffF2CF66),
//                               Color(0xffFFEAAE),
//                               Color(0xffCD9738)
//                             ],
//                           ),
//                           onPressed: () {
//                             context.read<CommunityBloc>().add(
//                                   JoinCommunityEvent(
//                                     widget.data[index].id.toString(),
//                                   ),
//                                 );
//                             setState(() {
//                               widget.data.removeAt(index);
//                             });
//                           },
//                           child: const Text('Join',
//                               style: TextStyle(fontSize: 15)),
//                         ),
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//             if (isLoading) const Center(child: CircularProgressIndicator())
//           ],
//         );
//       },
//     );
//   }
// }
import 'package:daiv/module/community_screen/domain/community_repository_impl.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../home_screen/presentation/widgets/create_temple.dart';
import '../bloc/community_bloc.dart';
import 'package:daiv/module/community_screen/data/community_temple_model.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class Community {
  final String title;
  final String description;
  final String imageUrl;
  final String date;
  final int notificationCount;
  final String id;

  Community({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.date,
    required this.notificationCount,
    required this.id,
  });
}

class ExploreChannelsListwidget extends StatefulWidget {
  final VoidCallback? onJoinTap;
  final List<Content> data;

  const ExploreChannelsListwidget({
    super.key,
    this.onJoinTap,
    required this.data,
  });

  @override
  _ExploreChannelsListwidgetState createState() =>
      _ExploreChannelsListwidgetState();
}

class _ExploreChannelsListwidgetState extends State<ExploreChannelsListwidget> {
  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    return BlocProvider(
      create: (context) => CommunityBloc(CommunityRepositoryImpl()),
      child: Container(
        color: Colors.white,
        child: ListView.builder(
          itemCount: widget.data.length,
          itemBuilder: (context, index) {
            // Create the community list item
            final community = widget.data[index];
            return GestureDetector(
              onTap: () {
                context.push(Routes.communityInfo, extra: community).then((v) {
                  print('value after pop $v');
                  bool result = v as bool;
                  if (result) {
                    setState(() {
                      widget.data.removeAt(index);
                    });
                  }
                });
              },
              child: ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(
                    community.templeThumbnail?.filePath ?? '',
                  ),
                ),
                title: Text(
                  community.templeName ?? '',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.black,
                      ),
                ),
                subtitle: Text(
                  '${community.followerCount.toString()} ${appLocalizations.followers}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 12,
                        color: Colors.black,
                      ),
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
                      colors: [
                        Color(0xffF2CF66),
                        Color(0xffFFEAAE),
                        Color(0xffCD9738)
                      ],
                    ),
                    onPressed: () {
                      context.read<CommunityBloc>().add(
                            JoinCommunityEvent(
                              widget.data[index].id.toString(),
                            ),
                          );
                      setState(() {
                        widget.data.removeAt(index);
                      });
                    },
                    child: Text(appLocalizations.justjoin,
                        style: TextStyle(fontSize: 15)),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
