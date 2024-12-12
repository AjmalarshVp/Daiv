import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_svg/svg.dart';

import '../../../media/presentation/widgets/bookscard.dart';
import '../widgets/follow_count.dart';
import '../widgets/hamburger_menu.dart';
import '../widgets/mYposts.dart';
import '../widgets/mudra_card.dart';
import '../widgets/profile_card.dart';
import '../widgets/uploadcard.dart';
import 'order_deatial.dart';
import 'edit_profile.dart';
import 'mudras_report.dart';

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
    String userName = 'Rohan Kunath'; // Example: Gender fetched from backend
    String userBio = 'Parmashiva is the almighty 🙏'; // Example: Gender fetched from backend
    List<String> imageList = [
      AssetsPath.mudraTopCoin, // Add more image paths as required
      AssetsPath.mudraTopCoin, // Example image paths

    ];

    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Profile',
        action: [
          CustomSvgIcons(icon: SvgIcons.searchIcon),
          const SizedBox(width: 25), // Gap between icons
          CustomSvgIcons(icon: SvgIcons.notificationIcon),



          const SizedBox(width: 15), // Gap between icons

          CustomSvgIcons(
            onTap: () {
              HamburgerMenu.show(context);

            },
            icon: SvgIcons.drawerIcon,height: 35,width: 35
          ),


          // CustomSvgIcons(icon: SvgIcons.drawerIcon,height: 35,width: 35,),
          const SizedBox(width: 15), // Gap between icons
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
                        Text(
                          userName,
                          style: style.extraBold18!.copyWith(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          userBio,
                          style: style.light15!.copyWith(
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(height: 10),
                        CoinsCard(
                          mudras: myMudras,
                          onPressed: ()
                          {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const Mudras_Report()),
                            );

                          },
                        ),
                      ],
                    ),
                    IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const Edir_PrPage()),
                        );
                      },
                      icon: CustomSvgIcons(
                        icon: SvgIcons.editIcon,
                        height: 30, // Adjust the height of the CustomSvgIcons
                        width: 30,  // Add width if needed
                      ),
                      iconSize: 100, // This adjusts the IconButton's clickable area
                    ),




                    // CustomSvgIcons(icon: SvgIcons.editIcon),


                  ],
                ),
                24.hGap,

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
                      child: Column(
                        children: [
                          Center(
                            child: followers_Container(
                              followers: userFollowers,
                              following: userFollowing,
                            ),
                          ),

                          Row


                            (

                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [

                              ShaUpload(onPressed: () {}),
                              MyPost(
                                onPressed: () {
                                  // Handle your action when tapped
                                },
                                imagePath:  AssetsPath.sha4, // Adjust index for imageList
                              ),
                              MyPost(
                                onPressed: () {
                                  // Handle your action when tapped
                                },
                                 imagePath:  AssetsPath.sha1, // Adjust index for imageList
                              )

                            ],),
                          10.hGap,

                          Row


                            (

                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [

                              MyPost(
                                onPressed: () {
                                  // Handle your action when tapped
                                },
                                imagePath:  AssetsPath.sha1, // Adjust index for imageList
                              ),                          MyPost(
                                onPressed: () {
                                  // Handle your action when tapped
                                },
                                imagePath:  AssetsPath.sha2, // Adjust index for imageList
                              ),
                              MyPost(
                                onPressed: () {
                                  // Handle your action when tapped
                                },
                                imagePath:  AssetsPath.sha3, // Adjust index for imageList
                              )

                            ],),
                          10.hGap,

                          Row


                            (

                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [

                              MyPost(
                                onPressed: () {
                                  // Handle your action when tapped
                                },
                                imagePath:  AssetsPath.sha4, // Adjust index for imageList
                              ),                          MyPost(
                                onPressed: () {
                                  // Handle your action when tapped
                                },
                                imagePath:  AssetsPath.sha5,
                              ),
                              MyPost(
                                onPressed: () {
                                  // Handle your action when tapped
                                },
                                imagePath:  AssetsPath.sha1
                              )

                            ],)


                          // GridView.builder(
                          //   shrinkWrap: true,
                          //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          //     crossAxisCount: 3, // Display 3 items per row
                          //     crossAxisSpacing: 10, // Horizontal space between items
                          //     mainAxisSpacing: 10, // Vertical space between items
                          //   ),
                          //   itemCount: imageList.length + 1, // +1 to account for ShaUpload as the first item
                          //   itemBuilder: (context, index) {
                          //     // If index is 0, return the ShaUpload widget
                          //     if (index == 0) {
                          //       return ShaUpload(onPressed: () {});  // Let the widget take its natural height
                          //     }
                          //
                          //     // Otherwise, return the MyPost widget with the image
                          //     return MyPost(
                          //       onPressed: () {
                          //         // Handle your action when tapped
                          //       },
                          //       imagePaths: [imageList[index - 1]], // Adjust index for imageList
                          //     );
                          //   },
                          // )

                        ],
                      ),
                    ),
                  ),
                )
                ,
                10.hGap,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
