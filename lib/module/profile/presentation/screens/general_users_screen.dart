import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/profile/data/domain/profile_repository_impl.dart';
import 'package:daiv/module/profile/data/model/general_users_model.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_bloc.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_event.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_state.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_border_widget.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class GeneralUsersScreen extends StatefulWidget {
  const GeneralUsersScreen({super.key});

  @override
  State<GeneralUsersScreen> createState() => _GeneralUsersScreenState();
}
//
// class _GeneralUsersScreenState extends State<GeneralUsersScreen> {
//   List<Content> usersList = [];
//   late ProfileBloc profileBloc;
//   bool isFollow = false;
//   bool followLoading = false;
//   int userId = 0;
//   List<Content> filteredUsersList = [];
//   bool isDisplay = false;
//
//   final TextEditingController _searchController = TextEditingController();
//
//   @override
//   void initState() {
//     super.initState();
//     profileBloc = ProfileBloc(profileRepository: ProfileRepository())
//       ..add(
//         GetAllGeneralUsersEvent(size: 0, page: 20),
//       );
//     _searchController.addListener(_filterUsers);
//   }
//
//   void _filterUsers() {
//     final query = _searchController.text.toLowerCase();
//     setState(() {
//       filteredUsersList = usersList
//           .where((user) => (user.fullName?.toLowerCase() ?? '').contains(query))
//           .toList();
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final style = theme.extension<TextStyleThemeExtension>()!;
//     return BlocProvider(
//       create: (context) => profileBloc,
//       child: BlocConsumer<ProfileBloc, ProfileState>(
//         listener: (context, state) {
//           if (state is AllGeneralUsersFetchedState) {
//             // usersList.addAll(state.generalUsers.content);
//             print(state.generalUsers.content[0].fullName);
//             usersList = state.generalUsers.content
//                 .where((user) => !(user.following ?? false))
//                 .toList();
//             filteredUsersList = usersList;
//           }
//           if (state is ToggleFollowState) {
//             isDisplay = true;
//             isFollow = state.toggle;
//             userId = state.userId;
//             usersList = usersList.map((user) {
//               if (user.userId == userId) {
//                 return user.copyWith(following: isFollow);
//               }
//               return user;
//             }).toList();
//             filteredUsersList = usersList;
//             if (_searchController.text.isNotEmpty) {
//               _searchController.clear();
//             }
//             followLoading = false;
//           }
//           if (state is ToggleLoading) {
//             userId = state.userId;
//             followLoading = true;
//           }
//         },
//         builder: (context, state) {
//           return CustomScaffold(
//             appBar: CustomAppBar(
//               title: 'General Users',
//               leading: true,
//             ),
//             body: SafeArea(
//               child: Padding(
//                 padding: const EdgeInsets.all(12),
//                 child: Column(
//                   children: [
//                     Container(
//                       height: 50.h,
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(8),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.grey.withOpacity(0.5),
//                             spreadRadius: 0,
//                             blurRadius: 10,
//                             offset: const Offset(0, 5),
//                           ),
//                         ],
//                       ),
//                       child: TextField(
//                         controller: _searchController,
//                         onSubmitted: (v) {},
//                         style: theme
//                             .extension<TextStyleThemeExtension>()!
//                             .regular19!
//                             .copyWith(
//                               color: const Color(0xff67687C),
//                             ),
//                         textAlignVertical: TextAlignVertical.top,
//                         decoration: InputDecoration(
//                           border: InputBorder.none,
//                           focusedErrorBorder: InputBorder.none,
//                           focusedBorder: InputBorder.none,
//                           enabledBorder: InputBorder.none,
//                           errorBorder: InputBorder.none,
//                           hintText: 'Search',
//                           hintStyle: theme
//                               .extension<TextStyleThemeExtension>()!
//                               .regular18!
//                               .copyWith(
//                                 color: const Color(0xff67687C),
//                               ),
//                           prefixIcon: CustomSvgIcons(
//                             icon: SvgIcons.searchIcon,
//                             height: 20.h,
//                           ),
//                         ),
//                       ),
//                     ),
//                     20.hGap,
//                     Expanded(
//                       child: ListView.separated(
//                         shrinkWrap: true,
//                         itemCount: filteredUsersList.length,
//                         separatorBuilder: (context, idx) => 25.hGap,
//                         itemBuilder: (ctx, idx) {
//                           final user = filteredUsersList[idx];
//                           return Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Row(
//                                 children: [
//                                   ClipRRect(
//                                     borderRadius: BorderRadius.circular(100),
//                                     child: user.profilePicturePath == null
//                                         ? const CircleAvatar(
//                                             radius: 23,
//                                             backgroundImage:
//                                                 AssetImage(AssetsPath.daivLogo),
//                                           )
//                                         : Image.network(
//                                             user.profilePicturePath ?? '',
//                                             width: 40,
//                                             height: 40,
//                                             fit: BoxFit.cover,
//                                             errorBuilder: (_, __, ___) {
//                                               return const Center(
//                                                 child:
//                                                     CircularProgressIndicator(),
//                                               );
//                                             },
//                                           ),
//                                   ),
//                                   20.wGap,
//                                   Text(
//                                     user.fullName ?? 'Unavailable',
//                                     style: style.bold14,
//                                   ),
//                                 ],
//                               ),
//                               followLoading && userId == user.userId
//                                   ? const CircularProgressIndicator()
//                                   : GestureDetector(
//                                       onTap: () {
//                                         profileBloc.add(ToggleFollow(
//                                             userId: user.userId!.toInt()));
//                                       },
//                                       child: GradientBorderContainer(
//                                         padding: EdgeInsets.zero,
//                                         width: 85,
//                                         height: 35,
//                                         borderRadius: 8,
//                                         gradientColors: const [
//                                           Color(0xFFFFEAAE),
//                                           Color(0xFFCD9738),
//                                         ],
//                                         child: Text(user.following!
//                                             ? 'Remove'
//                                             : "Follow"),
//                                       ),
//                                     )
//                             ],
//                           );
//                         },
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
class _GeneralUsersScreenState extends State<GeneralUsersScreen> {
  List<Content> usersList = [];
  late ProfileBloc profileBloc;
  bool isFollow = false;
  bool followLoading = false;
  int userId = 0;
  List<Content> filteredUsersList = [];
  bool isDisplay = false;
  bool isLoadingMore = false;
  int page = 1; // Start with page 1
  final int pageSize = 20;

  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    profileBloc = ProfileBloc(profileRepository: ProfileRepository())
      ..add(
        GetAllGeneralUsersEvent(size: 0, page: 10000),
      );
    _searchController.addListener(_filterUsers);
  }

  void _filterUsers() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      filteredUsersList = usersList
          .where((user) => (user.fullName?.toLowerCase() ?? '').contains(query))
          .toList();
    });
  }

  void _onScroll() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent &&
        !isLoadingMore) {
      _loadMoreUsers();
    }
  }

  void _loadMoreUsers() {
    setState(() => isLoadingMore = true);
    page++;
    profileBloc.add(GetAllGeneralUsersEvent(size: pageSize, page: page));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;

    return BlocProvider(
      create: (context) => profileBloc,
      child: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state is AllGeneralUsersFetchedState) {
            setState(() {
              usersList.addAll(state.generalUsers.content
                  .where((user) => !(user.following ?? false))
                  .toList());
              filteredUsersList = usersList;
              isLoadingMore = false;
            });
          }
          if (state is ToggleFollowState) {
            setState(() {
              isDisplay = true;
              isFollow = state.toggle;
              userId = state.userId;
              usersList = usersList.map((user) {
                if (user.userId == userId) {
                  return user.copyWith(following: isFollow);
                }
                return user;
              }).toList();
              filteredUsersList = usersList;
              _searchController.clear();
              followLoading = false;
            });
          }
          if (state is ToggleLoading) {
            setState(() {
              userId = state.userId;
              followLoading = true;
            });
          }
        },
        builder: (context, state) {
          return CustomScaffold(
            appBar: CustomAppBar(
              title:  appLocalization.generalUsers,
              leading: true,
            ),
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    _buildSearchBar(theme, style),
                    20.hGap,
                    Expanded(
                      child: ListView.separated(
                        controller: _scrollController,
                        shrinkWrap: true,
                        itemCount: filteredUsersList.length + 1,
                        separatorBuilder: (context, idx) => 25.hGap,
                        itemBuilder: (ctx, idx) {
                          if (idx == filteredUsersList.length) {
                            return isLoadingMore
                                ? const Center(
                              child: CircularProgressIndicator(),
                            )
                                : const SizedBox();
                          }
                          final user = filteredUsersList[idx];
                          return _buildUserRow(user, style);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSearchBar(ThemeData theme, TextStyleThemeExtension style) {
    final appLocalization = AppLocalizations.of(context)!;

    return Container(
      height: 50.h,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 0,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        style: style.regular19!.copyWith(color: const Color(0xff67687C)),
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText:  appLocalization.search,
          hintStyle: style.regular18!.copyWith(color: const Color(0xff67687C)),
          prefixIcon: CustomSvgIcons(
            icon: SvgIcons.searchIcon,
            height: 20.h,
          ),
        ),
      ),
    );
  }

  Widget _buildUserRow(Content user, TextStyleThemeExtension style) {
    final appLocalization = AppLocalizations.of(context)!;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: user.profilePicturePath == null
                  ? const CircleAvatar(
                radius: 23,
                backgroundImage: AssetImage(AssetsPath.daivLogo),
              )
                  : Image.network(
                user.profilePicturePath ?? '',
                width: 40,
                height: 40,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                },
              ),
            ),
            20.wGap,
            Text(user.fullName ??  appLocalization.unavailable, style: style.bold14),
          ],
        ),
        followLoading && userId == user.userId
            ? const CircularProgressIndicator()
            : GestureDetector(
          onTap: () {
            profileBloc.add(ToggleFollow(userId: user.userId!.toInt()));
          },
          child: GradientBorderContainer(
            padding: EdgeInsets.zero,
            width: 85,
            height: 35,
            borderRadius: 8,
            gradientColors: const [Color(0xFFFFEAAE), Color(0xFFCD9738)],
            child: Text(user.following! ?   appLocalization.remove  :appLocalization.follow),
          ),
        ),
      ],
    );
  }
}
