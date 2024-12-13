import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:go_router/go_router.dart';
import '../../../../utils/constants/routes_name.dart';
import '../widgets/follow_count.dart';
import '../widgets/hamburger_menu.dart';
import '../widgets/mYposts.dart';
import '../widgets/mudra_card.dart';
import '../widgets/profile_card.dart';
import '../widgets/uploadcard.dart';


class ProfileLandingPage extends StatefulWidget {
  const ProfileLandingPage({super.key});

  @override
  State<ProfileLandingPage> createState() => _ProfileLandingPageState();
}

class _ProfileLandingPageState extends State<ProfileLandingPage> {
  @override
  Widget build(BuildContext context) {
    int myMudras = 0;
    int userFollowers = 120;
    int userFollowing = 80;
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    // Variables for user data
    String? userImage;
    String userGender = 'male';
    String userName = 'Rohan Kunath';
    String userBio = 'Parmashiva is the almighty 🙏';
    List<String> imageList = [
      AssetsPath.mudraTopCoin,
      AssetsPath.mudraTopCoin,
    ];

    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Profile',
        action: [
          CustomSvgIcons(icon: SvgIcons.searchIcon),
          25.wGap,
          CustomSvgIcons(icon: SvgIcons.notificationIcon),
          15.wGap,
          CustomSvgIcons(
              onTap: () {
                HamburgerMenu.show(context);
              },
              icon: SvgIcons.drawerIcon,
              height: 35,
              width: 35),
          15.wGap,
        ],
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
            padding: EdgeInsets.symmetric(horizontal: 1.w),
            child: Column(
              children: [
                // 24.hGap,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    ProfileImageWidget(
                      profilepic: userImage,
                      gender: userGender,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextWidget(
                          textContent: userName,
                          tStyle: style.bold16!.copyWith(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextWidget(
                          textContent: userBio,
                          tStyle: style.light13!.copyWith(
                            color: Colors.black,
                          ),
                        ),
                        10.hGap,
                        CoinsCard(
                          mudras: myMudras,
                          onPressed: () {
                            context.go(Routes.mudrasReportScreen);
                          },
                        ),
                      ],
                    ),
                    IconButton(
                      onPressed: () {
                        context.go(Routes.editProfileScreen);
                      },
                      icon: CustomSvgIcons(
                        icon: SvgIcons.editIcon,
                        height: 30, // Adjust the height of the CustomSvgIcons
                        width: 30, // Add width if needed
                      ),
                      iconSize:
                          100,
                    ),

                  ],
                ),
                24.hGap,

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
                      child: Column(
                        children: [
                          Center(
                            child: followers_Container(
                              followers: userFollowers,
                              following: userFollowing,
                            ),
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              ShaUpload(onPressed: () {}),
                              MyPost(
                                onPressed: () {
                                  // Handle your action when tapped
                                },
                                imagePath: AssetsPath
                                    .sha4,
                              ),
                              MyPost(
                                onPressed: () {
                                },
                                imagePath: AssetsPath
                                    .sha1,
                              )
                            ],
                          ),
                          10.hGap,
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              MyPost(
                                onPressed: () {
                                },
                                imagePath: AssetsPath
                                    .sha1,
                              ),
                              MyPost(
                                onPressed: () {
                                },
                                imagePath: AssetsPath
                                    .sha2, // Adjust index for imageList
                              ),
                              MyPost(
                                onPressed: () {
                                },
                                imagePath: AssetsPath
                                    .sha3,
                              )
                            ],
                          ),
                          10.hGap,
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              MyPost(
                                onPressed: () {
                                },
                                imagePath: AssetsPath
                                    .sha4,
                              ),
                              MyPost(
                                onPressed: () {
                                },
                                imagePath: AssetsPath.sha5,
                              ),
                              MyPost(
                                  onPressed: () {
                                  },
                                  imagePath: AssetsPath.sha1)
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                10.hGap,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
