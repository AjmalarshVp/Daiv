import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/favourites/presentation/widgets/productitem_widget.dart';
import 'package:daiv/module/home_screen/presentation/widgets/create_temple.dart';
import 'package:daiv/module/profile/data/model/other_user_profile_model.dart';
import 'package:daiv/module/profile/data/model/user_profile_get_model.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_event.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_state.dart';
import 'package:daiv/module/reels/domain/repositories/reel_repository_impl.dart';
import 'package:daiv/module/reels/presentation/bloc/reel_bloc.dart';
import 'package:daiv/module/reels/presentation/screens/arguments/add_reel_screen_args.dart';
import 'package:daiv/module/reels/presentation/screens/arguments/my_reels_screen_args.dart';
import 'package:daiv/module/seva/presentation/widgets/prasadam_dropdown_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../utils/constants/routes_name.dart';
import '../../data/domain/profile_repository_impl.dart';
import '../widgets/follow_count.dart';
import '../widgets/hamburger_menu.dart';
import '../widgets/mYposts.dart';
import '../widgets/profile_card.dart';
import 'bloc/edit_profile_bloc.dart';

class OtherProfileLandingPage extends StatefulWidget {
  final int userId;

  const OtherProfileLandingPage({super.key, required this.userId});

  @override
  State<OtherProfileLandingPage> createState() =>
      _OtherProfileLandingPageState();
}

class _OtherProfileLandingPageState extends State<OtherProfileLandingPage> {
  late ReelBloc otherUserReelBloc;

  late ProfileBloc otherProfileBloc;
  OtherUserProfileModel? profileData;
  bool canShare = true;

  @override
  void initState() {
    super.initState();
    otherProfileBloc = ProfileBloc(profileRepository: ProfileRepository())
      ..add(GetOtherUserProfileEvent(widget.userId));
    otherUserReelBloc = ReelBloc(reelApi: ReelApiImpl())
      ..add(GetOtherUserReelsEvent(userId: widget.userId));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;
    bool isLoading = false;
    // int totalCoins = 0;
    // int followersCount = 0;
    // int followingCount = 0;

    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: appLocalization.profile,
        searchIcon: false,
        notificationIcon: true,
        addNewAction: [
          15.wGap,
          CustomSvgIcons(
            onTap: () {
              HamburgerMenu.show(context);
            },
            icon: SvgIcons.drawerIcon,
            height: 35,
            width: 35,
          ),
        ],
      ),
      body: BlocProvider(
        create: (_) => otherProfileBloc,
        child: BlocConsumer<ProfileBloc, ProfileState>(
          listener: (context, state) {
            // if (state is AllCoinsFetchedState) {
            //   totalCoins = state.coins.totalPointsEarned?.toInt() ?? 0;
            // }
            if (state is OtherProfileFetchedState) {
              profileData = state.others;
              isLoading = true;
            }
            // if (state is FollowersAndFollowingCountFetchedState) {
            //   followersCount =
            //       state.followersFollowingModel.followersCount?.toInt() ?? 0;
            //   followingCount =
            //       state.followersFollowingModel.followingCount?.toInt() ?? 0;
            // }
          },
          builder: (context, state) {
            print('-------------sanjay-----------');
            print('-------------${state}-----------');
            print(profileData);
            return Container(
              // decoration: const BoxDecoration(
              //   image: DecorationImage(
              //     image: AssetImage(AssetsPath.bg),
              //     fit: BoxFit.fill,
              //   ),
              // ),
              child: SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 1.w),
                  child: Column(
                    children: [
                      if (profileData != null)
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              ProfileImageWidget(
                                profilepic:
                                    profileData?.profilePictureUrl ?? '',
                                gender: 'Male',
                              ),
                              15.wGap,
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TextWidget(
                                      textContent: profileData?.fullName ?? '',
                                      tStyle: style.bold16!.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    TextWidget(
                                      textContent: profileData?.bio ?? '',
                                      tAlign: TextAlign.start,
                                      tStyle: style.light13!.copyWith(
                                        color: Colors.black,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              25.wGap,

                              profileData!.isFollowing!?UnicornOutlineButton(
                                strokeWidth: 2,
                                radius: 8,
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xffF2CF66),
                                    Color(0xffFFEAAE),
                                    Color(0xffCD9738)
                                  ],
                                ),
                                onPressed: () => {},
                                child: const Text('Following',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                    )),
                              ):SizedBox(
                                width: 84,
                                height: 32,
                                child: GradientButton(
                                  buttonText: 'Follow',
                                  onPressed: () {},
                                ),
                              ),
                            ],
                          ),
                        )
                      else
                        const Center(child: CircularProgressIndicator()),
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
                              isLoading
                                  ? Center(
                                      child: FollowersContainer(
                                        followers: profileData!.noOfFollowers!,
                                        following: profileData!.noOfFollowing!,
                                        coinsCount: profileData!.totalCoins!,
                                        onBackUpdate: () {
                                          // editProfileBloc
                                          //     .add(GetFollowersAndFollowingEvent());
                                        },
                                      ),
                                    )
                                  : CircularProgressIndicator(),
                              20.hGap,
                              Expanded(
                                child: BlocProvider(
                                  create: (_) => otherUserReelBloc,
                                  child: BlocBuilder<ReelBloc, ReelState>(
                                      builder: (context, state) {
                                    print(
                                        '------------state${state}-----------');
                                    print('${state}');

                                    if (state is OtherUserReelsFetchedState) {
                                      if (state.reels.content!.isEmpty) {
                                        return Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            const Icon(
                                                Icons.camera_alt_outlined),
                                            5.hGap,
                                            Text(appLocalization.noClipsPosted),
                                          ],
                                        );
                                        // return GridView.builder(
                                        //   shrinkWrap: true,
                                        //   itemCount: 1,
                                        //   gridDelegate:
                                        //       const SliverGridDelegateWithFixedCrossAxisCount(
                                        //     crossAxisCount: 3,
                                        //     childAspectRatio: 0.5,
                                        //   ),
                                        //   itemBuilder: (ctx, idx) =>
                                        //       GestureDetector(
                                        //     onTap: () => context.push(
                                        //       Routes.addReelScreen,
                                        //       extra: AddReelScreenArgs(
                                        //           reelBlocCtx: context),
                                        //     ),
                                        //     child: Column(
                                        //       mainAxisAlignment:
                                        //           MainAxisAlignment.center,
                                        //       children: [
                                        //         const Icon(
                                        //             Icons.camera_alt_outlined),
                                        //         5.hGap,
                                        //         Text(appLocalization
                                        //             .noClipsPosted),
                                        //       ],
                                        //     ),
                                        //   ),
                                        // );
                                      }
                                      return GridView.builder(
                                        shrinkWrap: true,
                                        itemCount: state.reels.content?.length,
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
                                                  margin:
                                                      const EdgeInsets.all(4),
                                                  width: double.maxFinite,
                                                  height: double.maxFinite,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            14),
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
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      const Icon(Icons
                                                          .camera_alt_outlined),
                                                      5.hGap,
                                                      Text(
                                                        appLocalization
                                                            .addClips,
                                                        textAlign:
                                                            TextAlign.center,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              )
                                            : MyPost(
                                                onPressed: () {
                                                  context
                                                      .push(
                                                          Routes.myReelsScreen,
                                                          extra:
                                                              MyReelsScreenArgs(
                                                                  reelId: state
                                                                      .reels
                                                                      .content![
                                                                          idx]
                                                                      .id!))
                                                      .whenComplete(() {
                                                    otherUserReelBloc.add(
                                                        GetMyReels(
                                                            isMyProfile: true));
                                                  });
                                                },
                                                reelUrl: state
                                                    .reels
                                                    .content![idx]
                                                    .reelsVideo!
                                                    .filePath!,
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
                                            borderRadius:
                                                BorderRadius.circular(15),
                                          ),
                                        ),
                                      );
                                    }
                                  }),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      10.hGap,
                    ],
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
