import 'package:daiv/module/profile/presentation/widgets/follower_card.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_scaffold.dart';
// Assuming this widget is available for showing follower profiles
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../widgets/following_card.dart';
import '../widgets/mudra_card.dart';
import '../widgets/profile_card.dart';
import 'mudras_report.dart';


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
  });}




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

  int  Follower = 356;
  final List<FollowingData> followingList = [
    FollowingData(imagePath: AssetsPath.bhajanIcon, name: 'Chandu', status: 'Unfollow'),

    FollowingData(imagePath: AssetsPath.archivetick, name: 'Tanvi', status: 'Unfollow'),
    FollowingData(imagePath: AssetsPath.bellIcon, name: 'Deepu', status: 'Follow'),
    FollowingData(imagePath: AssetsPath.sha5, name: 'Abhishek', status: 'Unfollow'),
    FollowingData(imagePath: AssetsPath.sha1, name: 'Megha', status: 'Unfollow'),
    FollowingData(imagePath: AssetsPath.sha2, name: 'Prashanth', status: 'Unfollow'),
    FollowingData(imagePath: AssetsPath.sha5, name: 'Akash', status: 'Unfollow'),
    FollowingData(imagePath: AssetsPath.shankIcon, name: 'Rohan', status: 'Unfollow'),



  ];


  final List<FollowerData> followerList = [
    FollowerData(imagePath: AssetsPath.sha5, name: 'Abhishek', status: 'Unfollow'),
    FollowerData(imagePath: AssetsPath.sha1, name: 'Megha', status: 'Unfollow'),
    FollowerData(imagePath: AssetsPath.sha2, name: 'Prashanth', status: 'Unfollow'),
    FollowerData(imagePath: AssetsPath.sha5, name: 'Akash', status: 'Unfollow'),
    FollowerData(imagePath: AssetsPath.shankIcon, name: 'Rohan', status: 'Unfollow'),

    FollowerData(imagePath: AssetsPath.bhajanIcon, name: 'Chandu', status: 'Unfollow'),

    FollowerData(imagePath: AssetsPath.archivetick, name: 'Tanvi', status: 'Unfollow'),
    FollowerData(imagePath: AssetsPath.bellIcon, name: 'Deepu', status: 'Follow'),

  ];
  @override
  void initState() {
    super.initState();
    selectedType =
        widget.type; // Initialize the selectedType with the passed type
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return CustomScaffold(
      key: widget.key, // Pass the key to CustomScaffold
      backgroundColor: Colors.white, // Custom background color
      appBar: CustomAppBar(
        title: selectedType, // Dynamically set the title of the app bar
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
                30.hGap,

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

                30.hGap,
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Followers button
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedType = 'Followers'; // Select Followers
                            });
                          },
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              foregroundColor: selectedType == 'Followers' ? Colors.white : Colors.black,
                              backgroundColor: selectedType == 'Followers' ? Colors.white : Colors.transparent, // Text color when selected
                              elevation: selectedType == 'Followers' ? 5 : 0, // Elevation for selected state
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              side: BorderSide(
                                color: selectedType == 'Followers' ? Colors.white : Colors.transparent, // No border when unselected
                              ),
                            ),
                            onPressed: () {
                              setState(() {
                                selectedType = 'Followers'; // Select Followers
                              });
                            },
                            child: Text(
                              '$Follower followers ',
                              // '$Following followers',
                              style: style.bold18!.copyWith(
                                color: selectedType == 'Followers' ?  Color(0xffAE6F29) : Colors.black, // Text color when selected
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 20), // Gap between the two containers

                      // Following button
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedType = 'Following'; // Select Following
                            });
                          },
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              foregroundColor: selectedType == 'Following' ? Colors.white : Colors.black,
                              backgroundColor: selectedType == 'Following' ? Colors.white : Colors.transparent, // Text color when selected
                              elevation: selectedType == 'Following' ? 5 : 0, // Elevation for selected state
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              side: BorderSide(
                                color: selectedType == 'Following' ? Colors.white : Colors.transparent, // No border when unselected
                              ),
                            ),
                            onPressed: () {
                              setState(() {
                                selectedType = 'Following'; // Select Following
                              });
                            },
                            child: Text(

                               '$Following Following',

                              style: style.bold18!.copyWith(
                                color: selectedType == 'Following' ?  Color(0xffAE6F29) : Colors.black, // Text color when selected
                              ),


                              // style: TextStyle(
                              //   color: selectedType == 'Following' ?  Color(0xffAE6F29) : Colors.black, // Text color when selected
                              //   fontSize: 16,
                              // ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 24), // Gap

                // User Data & Images Grid Section
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(30),
                          topRight: Radius.circular(30),
                        ),
                      ),
                      child: selectedType == 'Followers'
                          ?   SingleChildScrollView(  // Make only the FollowingCards section scrollable
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,  // Align the children to the start of the column
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: followerList.map((FollowerData) {
                            return Column(
                              children: [
                                FollowerCard(
                              imagePath:FollowerData .imagePath,
                              name: FollowerData.name,
                              status: FollowerData.status,
                              onButtonPressed: () {
                                // Handle button action here, like follow/unfollow logic
                              },
                            ),

                                SizedBox(height: 12), // Adds 12 pixels of space between cards
                              ],
                            );
                          }).toList(),
                        ),
                      )
                          :

                      SingleChildScrollView(  // Make only the FollowingCards section scrollable
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,  // Align the children to the start of the column
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: followingList.map((followingData) {
                            return Column(
                              children: [
                                FollowingCards(
                                  imagePath: followingData.imagePath,
                                  name: followingData.name,
                                  status: followingData.status,
                                  onButtonPressed: () {
                                    // Handle button action here, like follow/unfollow logic
                                  },
                                ),
                                SizedBox(height: 12), // Adds 12 pixels of space between cards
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
  }
}
