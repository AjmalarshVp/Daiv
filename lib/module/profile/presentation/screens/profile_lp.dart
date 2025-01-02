import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/reels/domain/repositories/reel_repository_impl.dart';
import 'package:daiv/module/reels/presentation/bloc/reel_bloc.dart';
import 'package:daiv/module/reels/presentation/screens/arguments/add_reel_screen_args.dart';
import 'package:daiv/module/reels/presentation/screens/arguments/my_reels_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/constants/routes_name.dart';
import '../widgets/follow_count.dart';
import '../widgets/hamburger_menu.dart';
import '../widgets/mYposts.dart';
import '../widgets/mudra_card.dart';
import '../widgets/profile_card.dart';

class ProfileLandingPage extends StatefulWidget {
  const ProfileLandingPage({super.key});

  @override
  State<ProfileLandingPage> createState() => _ProfileLandingPageState();
}

class _ProfileLandingPageState extends State<ProfileLandingPage> {
  final ReelBloc reelBloc = ReelBloc(reelApi: ReelApiImpl())
    ..add(GetMyReels(isMyProfile: true));

  @override
  void initState() {
    super.initState();
  }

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
            width: 35,
          ),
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
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      // ProfileImageWidget(
                      //   profilepic: userImage,
                      //   gender: userGender,
                      // ),
                      20.wGap,
                      Expanded(
                        child: Column(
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
                              tAlign: TextAlign.start,
                              tStyle: style.light13!.copyWith(
                                color: Colors.black,
                              ),
                            ),
                            10.hGap,
                            CoinsCard(
                              mudras: myMudras,
                              onPressed: () {
                                context.push(Routes.mudrasReportScreen);
                              },
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          context.push(Routes.editProfileScreen);
                        },
                        child: CustomSvgIcons(
                          icon: SvgIcons.editIcon,
                          height: 25,
                        ),
                      ),
                    ],
                  ),
                ),
                10.hGap,
                Expanded(
                  child: Container(
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                      ),
                    ),
                    width: double.maxFinite,
                    child: Column(
                      children: [
                        Center(
                          child: FollowersContainer(
                            followers: userFollowers,
                            following: userFollowing,
                          ),
                        ),
                        20.hGap,
                        Expanded(
                          child: BlocProvider(
                            create: (_) => reelBloc,
                            child: BlocBuilder<ReelBloc, ReelState>(
                                builder: (context, state) {
                              if (state is MyReels) {
                                if (state.data.content.isEmpty) {
                                  return GridView.builder(
                                    shrinkWrap: true,
                                    itemCount: 1,
                                    gridDelegate:
                                        const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 3,
                                      childAspectRatio: 0.5,
                                    ),
                                    itemBuilder: (ctx, idx) => GestureDetector(
                                      onTap: () => context.push(
                                        Routes.addReelScreen,
                                        extra: AddReelScreenArgs(
                                            reelBlocCtx: context),
                                      ),
                                      child: Container(
                                        margin: const EdgeInsets.all(4),
                                        width: double.maxFinite,
                                        height: double.maxFinite,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          color: Colors.white,
                                          boxShadow: const [
                                            BoxShadow(
                                              color: Colors.black12,
                                              spreadRadius: 3,
                                              blurRadius: 2,
                                            ),
                                          ],
                                        ),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            const Icon(
                                                Icons.camera_alt_outlined),
                                            5.hGap,
                                            const Text('Add Clip'),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                }
                                return GridView.builder(
                                  shrinkWrap: true,
                                  itemCount: state.data.content.length,
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 3,
                                    childAspectRatio: 0.5,
                                  ),
                                  itemBuilder: (ctx, idx) => idx == 0
                                      ? GestureDetector(
                                          onTap: () => context.push(
                                            Routes.addReelScreen,
                                            extra: AddReelScreenArgs(
                                                reelBlocCtx: context),
                                          ),
                                          child: Container(
                                            margin: const EdgeInsets.all(4),
                                            width: double.maxFinite,
                                            height: double.maxFinite,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                              color: Colors.white,
                                              boxShadow: const [
                                                BoxShadow(
                                                  color: Colors.black12,
                                                  spreadRadius: 3,
                                                  blurRadius: 2,
                                                ),
                                              ],
                                            ),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                const Icon(
                                                    Icons.camera_alt_outlined),
                                                5.hGap,
                                                const Text('Add Clip'),
                                              ],
                                            ),
                                          ),
                                        )
                                      : MyPost(
                                          onPressed: () {
                                            context
                                                .push(Routes.myReelsScreen,
                                                    extra: MyReelsScreenArgs(
                                                        reelId: state.data
                                                            .content[idx].id))
                                                .whenComplete(() {
                                              reelBloc.add(GetMyReels(
                                                  isMyProfile: true));
                                            });
                                          },
                                          reelUrl: state.data.content[idx]
                                              .reelsVideo.filePath,
                                        ),
                                );
                              } else {
                                return GridView.builder(
                                  shrinkWrap: true,
                                  itemCount: 10,
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 3,
                                    childAspectRatio: 0.5,
                                  ),
                                  itemBuilder: (ctx, idx) => Container(
                                    margin: const EdgeInsets.all(4),
                                    width: 100,
                                    height: 100,
                                    decoration: BoxDecoration(
                                      color: Colors.grey[350],
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                  ),
                                );
                              }
                            }),
                          ),
                        ),
                        /* Column(
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                ShaUpload(onPressed: () {}),
                  
                                MyPost(
                                  onPressed: () {},
                                  imagePath: AssetsPath.sha1,
                                )
                              ],
                            ),
                            10.hGap,
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                MyPost(
                                  onPressed: () {},
                                  imagePath: AssetsPath.sha1,
                                ),
                                MyPost(
                                  onPressed: () {},
                                  imagePath: AssetsPath
                                      .sha2, // Adjust index for imageList
                                ),
                                MyPost(
                                  onPressed: () {},
                                  imagePath: AssetsPath.sha3,
                                )
                              ],
                            ),
                            10.hGap,
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                MyPost(
                                  onPressed: () {},
                                  imagePath: AssetsPath.sha4,
                                ),
                                MyPost(
                                  onPressed: () {},
                                  imagePath: AssetsPath.sha5,
                                ),
                                MyPost(
                                    onPressed: () {}, imagePath: AssetsPath.sha1)
                              ],
                            ),
                          ],
                        )*/
                      ],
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
