import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/profile/data/model/user_profile_get_model.dart';
import 'package:daiv/module/profile/presentation/arguments/profile_args.dart';
import 'package:daiv/module/profile/presentation/bloc/edit_profile_event.dart';
import 'package:daiv/module/profile/presentation/bloc/edit_profile_state.dart';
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
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../utils/constants/routes_name.dart';
import '../../data/domain/profile_repository_impl.dart';
import '../widgets/follow_count.dart';
import '../widgets/hamburger_menu.dart';
import '../widgets/mYposts.dart';
import '../widgets/profile_card.dart';
import '../bloc/edit_profile_bloc.dart';

class ProfileLandingPage extends StatefulWidget {
  const ProfileLandingPage({super.key, this.args});

  final ProfileArgs? args;

  @override
  State<ProfileLandingPage> createState() => _ProfileLandingPageState();
}

class _ProfileLandingPageState extends State<ProfileLandingPage> {
  late ReelBloc reelBloc;

  late ProfileBloc editProfileBloc;
  UserProfileModel? profileData;
  bool canShare = true;

  @override
  void initState() {
    super.initState();
    editProfileBloc = ProfileBloc(profileRepository: ProfileRepository())
      ..add(FetchUserProfileEvent())
      ..add(GetAllCoinsEvent())
      ..add(GetFollowersAndFollowingEvent());
    reelBloc = ReelBloc(reelApi: ReelApiImpl())
      ..add(GetMyReels(isMyProfile: true));

    if (widget.args != null &&
        widget.args?.value != null &&
        widget.args!.value!.isNotEmpty) {
      editProfileBloc
        ..add(EmailVerified(value: widget.args!.value ?? ""))
        ..add(FetchUserProfileEvent());
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;

    int totalCoins = 0;
    int followersCount = 0;
    int followingCount = 0;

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
        create: (_) => editProfileBloc,
        child: BlocConsumer<ProfileBloc, ProfileState>(
          listener: (context, state) {
            if (state is EmailVerifiedState) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Email Verified")),
              );
            }
            if (state is AllCoinsFetchedState) {
              totalCoins = state.coins.totalPointsEarned?.toInt() ?? 0;
            }
            if (state is UserProfileLoadedState) {
              profileData = state.userProfile;
            }
            if (state is FollowersAndFollowingCountFetchedState) {
              followersCount =
                  state.followersFollowingModel.followersCount?.toInt() ?? 0;
              followingCount =
                  state.followersFollowingModel.followingCount?.toInt() ?? 0;
            }
          },
          builder: (context, state) {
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
                  child: SingleChildScrollView(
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
                                      profileData?.profilePicturePath ?? '',
                                  gender: profileData?.gender ?? '',
                                ),
                                15.wGap,
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      TextWidget(
                                        textContent:
                                            profileData?.fullName ?? '',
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
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          context
                                              .push(Routes.editProfileScreen)
                                              .then((v) {
                                            editProfileBloc
                                              ..add(FetchUserProfileEvent())
                                              ..add(GetAllCoinsEvent())
                                              ..add(
                                                  GetFollowersAndFollowingEvent());
                                          });
                                        },
                                        child: CustomSvgIcons(
                                          icon: SvgIcons.editIcon,
                                          height: 20,
                                        ),
                                      ),
                                      20.wGap,
                                      GestureDetector(
                                        onTap: () async {
                                          ShareResult result;
                                          if (canShare) {
                                            canShare = false;

                                            result = await Share.share(
                                                appLocalization.profileShare);

                                            if (result.status ==
                                                    ShareResultStatus
                                                        .dismissed ||
                                                result.status ==
                                                    ShareResultStatus.success) {
                                              canShare = true;
                                            }
                                          }
                                        },
                                        child: CustomSvgIcons(
                                          icon: SvgIcons.shareIcon,
                                          color: const Color(0xFF67687C),
                                          height: 20,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          )
                        else
                          const Center(child: CircularProgressIndicator()),
                        10.hGap,
                        Container(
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
                                  followers: followersCount,
                                  following: followingCount,
                                  coinsCount: totalCoins,
                                  onBackUpdate: () {
                                    editProfileBloc
                                        .add(GetFollowersAndFollowingEvent());
                                  },
                                ),
                              ),
                              20.hGap,
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: BlocProvider(
                                  create: (_) => reelBloc,
                                  child: BlocBuilder<ReelBloc, ReelState>(
                                      builder: (context, state) {
                                    if (state is MyReels) {
                                      if (state.data.content.isEmpty) {
                                        return GridView.builder(
                                          shrinkWrap: true,
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          itemCount: 1,
                                          gridDelegate:
                                              const SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount: 3,
                                            childAspectRatio: 0.5,
                                          ),
                                          itemBuilder: (ctx, idx) =>
                                              GestureDetector(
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
                                                  const Icon(Icons
                                                      .camera_alt_outlined),
                                                  5.hGap,
                                                  Text(
                                                      appLocalization.addClips),
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                      }
                                      return GridView.builder(
                                        shrinkWrap: true,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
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
                                                                      .data
                                                                      .content[
                                                                          idx]
                                                                      .id))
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
                        10.hGap,
                      ],
                    ),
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
