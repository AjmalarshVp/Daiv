import 'package:daiv/module/profile/data/domain/profile_repository_impl.dart';
import 'package:daiv/module/profile/data/model/general_users_model.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_bloc.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_event.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_state.dart';
import 'package:daiv/module/profile/presentation/widgets/follower_card.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_scaffold.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';
import '../widgets/following_card.dart';

class FollowingData {
  final String imagePath;
  final String name;
  final String status;

  FollowingData({
    required this.imagePath,
    required this.name,
    required this.status,
  });
}

class FollowerData {
  final String imagePath;
  final String name;
  final String status;

  FollowerData({
    required this.imagePath,
    required this.name,
    required this.status,
  });
}

class FollowReport extends StatefulWidget {
  final String type; // Accept either 'Followers' or 'Following'

  const FollowReport({super.key, required this.type});

  @override
  State<FollowReport> createState() => _FollowReportState();
}

class _FollowReportState extends State<FollowReport> {
  late String selectedType;

  int Following = 272;
  final TextEditingController _searchController = TextEditingController();

  int Follower = 356;
  final List<FollowingData> followingList = [
    FollowingData(
        imagePath: AssetsPath.bhajanIcon, name: 'Chandu', status: 'Unfollow'),
    FollowingData(
        imagePath: AssetsPath.archivetick, name: 'Tanvi', status: 'Unfollow'),
    FollowingData(
        imagePath: AssetsPath.sha5, name: 'Abhishek', status: 'Unfollow'),
    FollowingData(
        imagePath: AssetsPath.sha1, name: 'Megha', status: 'Unfollow'),
    FollowingData(
        imagePath: AssetsPath.sha2, name: 'Prashanth', status: 'Unfollow'),
    FollowingData(
        imagePath: AssetsPath.sha5, name: 'Akash', status: 'Unfollow'),
    FollowingData(
        imagePath: AssetsPath.shankIcon, name: 'Rohan', status: 'Unfollow'),
  ];

  final List<FollowerData> followerList = [
    FollowerData(
        imagePath: AssetsPath.sha5, name: 'Abhishek', status: 'Unfollow'),
    FollowerData(imagePath: AssetsPath.sha1, name: 'Megha', status: 'Unfollow'),
    FollowerData(
        imagePath: AssetsPath.sha2, name: 'Prashanth', status: 'Unfollow'),
    FollowerData(imagePath: AssetsPath.sha5, name: 'Akash', status: 'Unfollow'),
    FollowerData(
        imagePath: AssetsPath.shankIcon, name: 'Rohan', status: 'Unfollow'),
    FollowerData(
        imagePath: AssetsPath.bhajanIcon, name: 'Chandu', status: 'Unfollow'),
    FollowerData(
        imagePath: AssetsPath.archivetick, name: 'Tanvi', status: 'Unfollow'),
    FollowerData(
        imagePath: AssetsPath.bellIcon, name: 'Deepu', status: 'Follow'),
  ];
  @override
  void initState() {
    super.initState();
    selectedType =
        widget.type; // Initialize the selectedType with the passed type
  }

  GeneralUserModel? generalUsers;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return BlocProvider(
      create: (context) => ProfileBloc(profileRepository: ProfileRepository())
        ..add(
          GetAllGeneralUsersEvent(),
        ),
      child: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state is AllGeneralUsersFetchedState) {
            generalUsers = state.generalUsers;
            // for(var i in generalUsers!.content){
            //   if(i.following ?? false){
            //
            //   }
            // }
          }
        },
        builder: (context, state) {
          return CustomScaffold(
            key: widget.key,
            backgroundColor: Colors.white,
            appBar: CustomAppBar(
              title: selectedType,
              favIcon: false,
              notificationIcon: false,
              cartIcon: false,
              searchIcon: false,
            ),
            body: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(AssetsPath.bg),
                  fit: BoxFit.fill,
                ),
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
                            hintText: 'Search',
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
                                    setState(() {
                                      selectedType =
                                          'Followers'; // Select Followers
                                    });
                                  },
                                  child: TextWidget(
                                    textContent: '$Follower Followers ',
                                    tStyle: style.bold16!.copyWith(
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
                                        : Colors
                                            .transparent, // Text color when selected
                                    elevation: selectedType == 'Following'
                                        ? 5
                                        : 0, // Elevation for selected state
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
                                    setState(() {
                                      selectedType =
                                          'Following'; // Select Following
                                    });
                                  },
                                  child: TextWidget(
                                    textContent: '$Following Following',
                                    tStyle: style.bold16!.copyWith(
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
                      Expanded(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.vertical,
                          child: Container(
                            child: selectedType == 'Followers'
                                ? SingleChildScrollView(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: followerList.map((follower) {
                                        return Column(
                                          children: [
                                            FollowerCard(
                                              imagePath: follower.imagePath,
                                              name: follower.name,
                                              status: follower.status,
                                              onButtonPressed: () {},
                                            ),
                                            12.hGap,
                                          ],
                                        );
                                      }).toList(),
                                    ),
                                  )
                                : SingleChildScrollView(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment
                                          .start, // Align the children to the start of the column
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children:
                                          followingList.map((followingData) {
                                        return Column(
                                          children: [
                                            FollowingCards(
                                              imagePath:
                                                  followingData.imagePath,
                                              name: followingData.name,
                                              status: followingData.status,
                                              onButtonPressed: () {},
                                            ),
                                            12.hGap,
                                          ],
                                        );
                                      }).toList(),
                                    ),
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
