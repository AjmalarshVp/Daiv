import 'package:daiv/module/profile/data/domain/profile_repository_impl.dart';
import 'package:daiv/module/profile/data/model/following_model.dart';
import 'package:daiv/module/profile/data/model/general_users_model.dart';
import 'package:daiv/module/profile/presentation/bloc/edit_profile_bloc.dart';
import 'package:daiv/module/profile/presentation/bloc/edit_profile_event.dart';
import 'package:daiv/module/profile/presentation/bloc/edit_profile_state.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_bottom_sheet.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_border_widget.dart';
import '../../../../utils/common_widgets/custom_scaffold.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';
import '../../../../utils/constants/routes_name.dart';
import '../../data/model/follower_model.dart';
import '../widgets/following_card.dart';

class FollowReport extends StatefulWidget {
  final String type; // Accept either 'Followers' or 'Following'

  const FollowReport({super.key, required this.type});

  @override
  State<FollowReport> createState() => _FollowReportState();
}

class _FollowReportState extends State<FollowReport> {
  late String selectedType;

  final TextEditingController _searchController = TextEditingController();

  late ProfileBloc profileBloc;

  List<FollowingDataModel> followingList = [];
  List<FollowerDataModel> followerList = [];
  List<FollowingDataModel> filteredFollowingList = [];
  List<FollowerDataModel> filteredFollowerList = [];

  bool isLoading = true;
  bool buttonLoading = false;
  int userId = 0;

  @override
  void initState() {
    super.initState();
    selectedType = widget.type;
    print('selected type is $selectedType');
    profileBloc = ProfileBloc(profileRepository: ProfileRepository())
      ..add(
        GetAllFollowersEvent(),
      )
      ..add(GetAllFollowingEvent());
    _searchController.addListener(_filterSearchResults);
  }

  void _filterSearchResults() {
    String query = _searchController.text.toLowerCase();

    if (selectedType == 'Followers') {
      setState(() {
        filteredFollowerList = followerList
            .where((follower) =>
                follower.followerName!.toLowerCase().contains(query) ||
                follower.following.toString().toLowerCase().contains(query))
            .toList();
      });
    } else {
      setState(() {
        filteredFollowingList = followingList
            .where((following) =>
                following.followingName!.toLowerCase().contains(query) ||
                following.following.toString().toLowerCase().contains(query))
            .toList();
      });
    }
  }

  void showCustomBottomSheet({
    required BuildContext context,
    required String message,
    required String description,
    required IconData icon,
    required Color iconColor,
  }) {
    Future.delayed(
      const Duration(seconds: 1),
    ).then(
      (onValue) => context.pop(),
    );

    showModalBottomSheet(
      context: context,
      builder: (ctx) => CustomBottomSheetContent(
        height: 90,
        outerPadding: EdgeInsets.zero,
        widget: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: iconColor),
                SizedBox(width: 8),
                Text(message),
              ],
            ),
          ],
        ),
      ),
    );
  }

  GeneralUserModel? generalUsers;

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return BlocProvider(
      create: (context) => profileBloc,
      child: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state is FollowerListState) {
            followerList = state.followerDataModel;
            filteredFollowerList = followerList;
            isLoading = false;
          }
          if (state is FollowingListState) {
            followingList = state.followerDataModel;
            filteredFollowingList = followingList;

            isLoading = false;
          }
          if (state is ToggleLoading) {
            buttonLoading = true;
          }
          if (state is ToggleFollowState) {
            userId = state.userId;
            if (state.isFollower) {
              followerList = followerList.map((user) {
                if (user.followerId == state.userId) {
                  return user.copyWith(following: state.toggle);
                }
                return user;
              }).toList();
              filteredFollowerList = followerList;
              buttonLoading = false;
              if (_searchController.text.isNotEmpty) {
                _searchController.clear();
              }
            }
            if (state.isFollowing) {
              filteredFollowingList = filteredFollowingList.where((user) {
                return user.followingId != state.userId;
              }).toList();
              // filteredFollowingList = filteredFollowingList.map((user) {
              //   if (user.followingId == state.userId) {
              //     filteredFollowingList.remove(user);
              //   }
              //   return user;
              // }).toList();
              if (_searchController.text.isNotEmpty) {
                _searchController.clear();
              }
              filteredFollowingList.length;
              // print(filteredFollowingList[0].followingName);
            }
          }
        },
        builder: (context, state) {
          return CustomScaffold(
            key: widget.key,
            backgroundColor: Colors.white,
            appBar: CustomAppBar(
              title: selectedType == 'Followers'
                  ? appLocalization.myFollowers
                  : appLocalization.myFollowing,
              favIcon: false,
              notificationIcon: false,
              cartIcon: false,
              searchIcon: false,
            ),
            body: Container(
              decoration: const BoxDecoration(
                  // image: DecorationImage(
                  //   image: AssetImage(AssetsPath.bg),
                  //   fit: BoxFit.fill,
                  // ),
                  ),
              child: SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    children: [
                      Container(
                        height: 40.h,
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
                          style: theme
                              .extension<TextStyleThemeExtension>()!
                              .regular19!
                              .copyWith(
                                color: const Color(0xff67687C),
                              ),
                          textAlignVertical: TextAlignVertical.top,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            focusedErrorBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            errorBorder: InputBorder.none,
                            hintText: appLocalization.search,
                            hintStyle: theme
                                .extension<TextStyleThemeExtension>()!
                                .regular18!
                                .copyWith(
                                  color: const Color(0xff67687C),
                                ),
                            prefixIcon: CustomSvgIcons(
                              icon: SvgIcons.searchIcon,
                              height: 20.h,
                            ),
                          ),
                        ),
                      ),
                      10.hGap,
                      Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedType = 'Followers';
                                  });
                                },
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    foregroundColor: selectedType == 'Followers'
                                        ? Colors.white
                                        : Colors.black,
                                    backgroundColor: selectedType == 'Followers'
                                        ? Colors.white
                                        : Colors.transparent,
                                    elevation:
                                        selectedType == 'Followers' ? 5 : 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    side: BorderSide(
                                      color: selectedType == 'Followers'
                                          ? Colors.white
                                          : Colors
                                              .transparent, // No border when unselected
                                    ),
                                  ),
                                  onPressed: () {
                                    profileBloc.add(GetAllFollowersEvent());

                                    setState(() {
                                      selectedType =
                                          'Followers'; // Select Followers
                                    });
                                  },
                                  child: TextWidget(
                                    textContent:
                                        '${followerList.length}  ${appLocalization.followers} ',
                                    tStyle: style.bold14!.copyWith(
                                      color: selectedType == 'Followers'
                                          ? theme.primaryColor
                                          : theme.disabledColor,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            20.wGap,
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedType =
                                        'Following'; // Select Following
                                  });
                                },
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    foregroundColor: selectedType == 'Following'
                                        ? Colors.white
                                        : Colors.black,
                                    backgroundColor: selectedType == 'Following'
                                        ? Colors.white
                                        : Colors.transparent,
                                    // Text color when selected
                                    elevation:
                                        selectedType == 'Following' ? 5 : 0,
                                    // Elevation for selected state
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    side: BorderSide(
                                      color: selectedType == 'Following'
                                          ? Colors.white
                                          : Colors
                                              .transparent, // No border when unselected
                                    ),
                                  ),
                                  onPressed: () {
                                    profileBloc.add(GetAllFollowingEvent());
                                    setState(() {
                                      selectedType =
                                          'Following'; // Select Following
                                    });
                                  },
                                  child: TextWidget(
                                    textContent:
                                        '${followingList.length} ${appLocalization.following}',
                                    tStyle: style.bold14!.copyWith(
                                      color: selectedType == 'Followers'
                                          ? theme.disabledColor
                                          : theme
                                              .primaryColor, // Text color when selected
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      10.hGap,
                      isLoading
                          ? const CircularProgressIndicator()
                          : Expanded(
                              child: SingleChildScrollView(
                                scrollDirection: Axis.vertical,
                                child: Container(
                                  child: selectedType == 'Followers'
                                      ? ListView.builder(
                                          shrinkWrap: true,
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          itemCount:
                                              filteredFollowerList.length,
                                          // followerList.length,
                                          itemBuilder: (context, index) {
                                            final follower =
                                                filteredFollowerList[index];
                                            return FollowingCards(
                                              imagePath:
                                                  follower.followerUrl ?? "",
                                              name: follower.followerName ?? "",
                                              status:
                                                  follower.following ?? false,
                                              onButtonPressed: () {
                                                profileBloc.add(ToggleFollow(
                                                    userId:
                                                        follower.followerId ??
                                                            0,
                                                    isFollower: true));
                                                profileBloc.add(
                                                    GetAllFollowersEvent());
                                                profileBloc.add(
                                                    GetAllFollowingEvent());
                                              },
                                              onTap: () {
                                                context.push(Routes.otherProfileLandingScreen, extra: follower.followerId);
                                              },
                                              isFollowWidget: true,
                                              buttonLoading:
                                                  userId == follower.followerId
                                                      ? buttonLoading
                                                      : false,
                                            );
                                          },
                                        )
                                      : ListView.builder(
                                          shrinkWrap: true,
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          itemCount:
                                              filteredFollowingList.length,
                                          itemBuilder: (context, index) {
                                            final followingData =
                                                filteredFollowingList[index];
                                            return FollowingCards(
                                              imagePath:
                                                  followingData.followingUrl ??
                                                      "",
                                              name:
                                                  followingData.followingName ??
                                                      "",
                                              status: followingData.following ??
                                                  false,
                                              onButtonPressed: () {
                                                showModalBottomSheet(
                                                    context: context,
                                                    builder: (ctx) {
                                                      final style = Theme.of(
                                                              context)
                                                          .extension<
                                                              TextStyleThemeExtension>()!;
                                                      return CustomBottomSheetContent(
                                                        outerPadding:
                                                            EdgeInsets.zero,
                                                        widget: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            Container(
                                                              width: 50,
                                                              height: 5,
                                                              decoration:
                                                                  BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            10),
                                                                color:
                                                                    Colors.grey,
                                                              ),
                                                            ),
                                                            10.hGap,
                                                            followingData
                                                                        .followingUrl ==
                                                                    null
                                                                ? const CircleAvatar(
                                                                    radius: 23,
                                                                    backgroundImage:
                                                                        AssetImage(
                                                                            AssetsPath.daivLogo),
                                                                  )
                                                                : CircleAvatar(
                                                                    radius: 20,
                                                                    backgroundImage:
                                                                        NetworkImage(followingData.followingUrl ??
                                                                            ""),
                                                                    onBackgroundImageError: (_,
                                                                            __) =>
                                                                        const Icon(
                                                                            Icons.error),
                                                                  ),
                                                            12.hGap,
                                                            Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              children: [
                                                                Text(
                                                                    '${appLocalization.areYouSureYouWantToUnfollow}',
                                                                    style:
                                                                        const TextStyle(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w400,
                                                                      fontSize:
                                                                          12,
                                                                    )),
                                                                2.wGap,
                                                                Text(
                                                                    '@${followingData.followingName}?',
                                                                    style:
                                                                        const TextStyle(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w700,
                                                                      fontSize:
                                                                          12,
                                                                    )),
                                                              ],
                                                            ),
                                                            20.hGap,
                                                            Row(
                                                              children: [
                                                                Expanded(
                                                                  child:
                                                                      GestureDetector(
                                                                    onTap: () {
                                                                      profileBloc.add(ToggleFollow(
                                                                          userId: followingData.followingId ??
                                                                              0,
                                                                          isFollowing:
                                                                              true));
                                                                      profileBloc
                                                                          .add(
                                                                              GetAllFollowersEvent());
                                                                      profileBloc
                                                                          .add(
                                                                              GetAllFollowingEvent());
                                                                      Navigator.pop(
                                                                          context);
                                                                      showCustomBottomSheet(
                                                                        context:
                                                                            context,
                                                                        message:
                                                                            '${appLocalization.unfollowed} @${followingData.followingName ?? ""}',
                                                                        description:
                                                                            '',
                                                                        icon: Icons
                                                                            .check_circle_outline,
                                                                        iconColor:
                                                                            Colors.green,
                                                                      );
                                                                    },
                                                                    child:
                                                                        GradientBorderContainer(
                                                                      gradientColors: const [
                                                                        Color(
                                                                            0xFFFFEAAE),
                                                                        Color(
                                                                            0xFFCD9738),
                                                                      ],
                                                                      borderRadius:
                                                                          8,
                                                                      width:
                                                                          327.w,
                                                                      height:
                                                                          56.h,
                                                                      child:
                                                                          Text(
                                                                        appLocalization
                                                                            .unFollow,
                                                                        style: style
                                                                            .bold18
                                                                            ?.copyWith(
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                            15.hGap,
                                                            Container(
                                                              child: Row(
                                                                children: [
                                                                  Expanded(
                                                                    child:
                                                                        CommonElevatedButton(
                                                                      onPressed:
                                                                          () =>
                                                                              context.pop(),
                                                                      label: appLocalization
                                                                          .cancel,
                                                                      labelTStyle: style
                                                                          .bold18
                                                                          ?.copyWith(
                                                                        color: Colors
                                                                            .white,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                      ),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              12),
                                                                      width:
                                                                          355.w,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      );
                                                    });
                                              },
                                              onTap: () {
                                                context.push(Routes.otherProfileLandingScreen, extra: followingData.followingId);
                                              },
                                              isFollowWidget: false,
                                              buttonLoading: userId ==
                                                      followingData.followingId
                                                  ? buttonLoading
                                                  : false,
                                            );
                                          },
                                        ),
                                ),
                              ),
                            ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
