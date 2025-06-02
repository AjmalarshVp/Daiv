import 'dart:async';

import 'package:daiv/common_import.dart';
import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/module/notification_all/domain/notification_repo_impl.dart';
import 'package:daiv/module/notification_all/presentation/bloc/notification_bloc.dart';
import 'package:daiv/module/profile/data/model/user_profile_get_model.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_bloc.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_event.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_state.dart';
import 'package:daiv/module/profile/presentation/widgets/profile_card.dart';
import 'package:daiv/module/store/cart/domain/repositories/cart_api_impl.dart';
import 'package:daiv/module/store/cart/presentation/bloc/cart_bloc.dart';
import 'package:daiv/module/store/cart/presentation/widgets/cart_icon.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';

class GreetingHeader extends StatefulWidget {
  final String? userName;

  const GreetingHeader({super.key, this.userName});

  @override
  State<GreetingHeader> createState() => _GreetingHeaderState();
}

class _GreetingHeaderState extends State<GreetingHeader> {
  final List<String> messages = [
    "Tithi: Dwitiya",
    "Nakshatra: Anuradha",
    "Paksha: Krishna Paksha",
    // "Yoga:Siva              "
  ];

  int _messageIndex = 0;
  late Timer _timer;
  UserProfileModel? userData;
  bool isLoading = true;
  bool isLogin = true;

  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(FetchUserProfileEvent());

    // checkSession();
    _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      setState(() {
        _messageIndex = (_messageIndex + 1) % messages.length;
      });
    });
  }

  // void checkSession() async {
  //   isLogin = await AuthService.isLoggedIn();
  // }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    final appLocalization = AppLocalizations.of(context)!;
    String getGreeting(BuildContext context) {
      final hour = DateTime.now().hour;
      final loc = AppLocalizations.of(context)!;
      if (hour >= 0 && hour < 12) {
        return loc.goodMorning;
      } else if (hour >= 12 && hour < 17) {
        return loc.goodAfternoon;
      } else {
        return loc.goodEvening;
      }
    }

    return Padding(
      padding: EdgeInsets.only(top: 10.h, bottom: 4.h),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: !AuthService.isLoggedIn
                  ? () {
                      showLoginPromptDialog(context);
                    }
                  : () {
                      context.push(Routes.profileLandingPage).then((v) {
                        if (context.mounted) {
                          context
                              .read<ProfileBloc>()
                              .add(FetchUserProfileEvent());
                        }
                      });
                    },
              child: BlocListener<ProfileBloc, ProfileState>(
                listener: (context, state) {
                  if (state is UserProfileLoadedState) {
                    isLoading = false;
                    userData = state.userProfile;
                  }
                },
                child: BlocBuilder<ProfileBloc, ProfileState>(
                  builder: (context, state) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        10.wGap,
                        userData != null && userData!.profilePicturePath != null
                            ? CircleAvatar(
                                radius: size.width * 0.07,
                                backgroundImage:
                                    NetworkImage(userData!.profilePicturePath),
                              )
                            : CircleAvatar(
                                 radius: 22.w,
                                backgroundColor: Colors.transparent,
                                child: ProfileImageWidget(
                                  isHome: true,
                                  profilepic:
                                      userData?.profilePicturePath ?? '',
                                  gender: userData?.gender ?? '',
                                )

                                // userData!.gender != null
                                //     ? CustomSvgIcons(
                                //         icon: userData!.gender.toUpperCase == "MALE"
                                //             ? SvgIcons.maleIcon
                                //             : SvgIcons.femaleIcon,
                                //         height: 60,
                                //       )
                                //     : Image.asset(AssetsPath.daivLogo),
                                ),
                        10.wGap,
                        Expanded(
                          child: Column(
                            // crossAxisAlignment: CrossAxisAlignment.start,
                            // mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                // mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    "Hi, ",
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                  if (!AuthService.isLoggedIn)
                                    Text(
                                      "Guest, ",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(
                                              fontWeight: FontWeight.bold),
                                    ),
                                  // Text(
                                  //   "${getGreeting(context)}",
                                  //   style: Theme.of(context)
                                  //       .textTheme
                                  //       .titleMedium
                                  //       ?.copyWith(fontWeight: FontWeight.bold),
                                  // ),
                                  3.wGap,
                                  isLoading
                                      ? SizedBox()
                                      : Expanded(
                                          child: Text(
                                            userData?.fullName ?? "User",
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleMedium
                                                ?.copyWith(
                                                    fontWeight:
                                                        FontWeight.bold),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 500),
                                    child: Center(
                                      child: Text(
                                        messages[_messageIndex],
                                        key: ValueKey(_messageIndex),
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        // SizedBox(
                        //   width: 125,
                        //   child: Text(
                        //     "${appLocalization.hi}, ${state.userProfile.fullName ?? ''}",
                        //     overflow: TextOverflow.ellipsis,
                        //     style: Theme.of(context)
                        //         .extension<TextStyleThemeExtension>()
                        //         ?.medium16!
                        //         .copyWith(
                        //           color: Colors.black,
                        //         ),
                        //   ),
                        // )
                      ],
                    );

                    // if (state is UserProfileLoadedState) {
                    //   return Row(
                    //     mainAxisAlignment: MainAxisAlignment.start,
                    //     children: [
                    //       10.wGap,
                    //       if (state.userProfile.profilePicturePath != null)
                    //         CircleAvatar(
                    //           radius: size.width * 0.07,
                    //           backgroundImage: NetworkImage(
                    //               state.userProfile.profilePicturePath),
                    //         )
                    //       else
                    //         const CircleAvatar(
                    //           radius: 26,
                    //           backgroundImage: AssetImage(AssetsPath.daivLogo),
                    //         ),
                    //       10.wGap,
                    //       Expanded(
                    //         child: Column(
                    //           crossAxisAlignment: CrossAxisAlignment.start,
                    //           children: [
                    //             Text(
                    //               "${getGreeting(context)}, ${widget.userName ?? 'User'}",
                    //               style: Theme.of(context)
                    //                   .textTheme
                    //                   .titleMedium
                    //                   ?.copyWith(fontWeight: FontWeight.bold),
                    //             ),
                    //             const SizedBox(height: 4),
                    //             AnimatedSwitcher(
                    //               duration: const Duration(milliseconds: 500),
                    //               child: Text(
                    //                 messages[_messageIndex],
                    //                 key: ValueKey(_messageIndex),
                    //                 style:
                    //                     Theme.of(context).textTheme.bodyMedium,
                    //               ),
                    //             ),
                    //           ],
                    //         ),
                    //       ),
                    //
                    //       // SizedBox(
                    //       //   width: 125,
                    //       //   child: Text(
                    //       //     "${appLocalization.hi}, ${state.userProfile.fullName ?? ''}",
                    //       //     overflow: TextOverflow.ellipsis,
                    //       //     style: Theme.of(context)
                    //       //         .extension<TextStyleThemeExtension>()
                    //       //         ?.medium16!
                    //       //         .copyWith(
                    //       //           color: Colors.black,
                    //       //         ),
                    //       //   ),
                    //       // )
                    //     ],
                    //   );
                    // }
                    // return Row(
                    //   mainAxisAlignment: MainAxisAlignment.start,
                    //   children: [
                    //     10.wGap,
                    //     const CircleAvatar(
                    //       radius: 23,
                    //       backgroundImage: AssetImage(AssetsPath.daivLogo),
                    //     ),
                    //     10.wGap,
                    //     Text(
                    //       "${appLocalization.hi}, ",
                    //       style: Theme.of(context)
                    //           .extension<TextStyleThemeExtension>()
                    //           ?.medium16!
                    //           .copyWith(
                    //             color: Colors.black,
                    //           ),
                    //     )
                    //   ],
                    // );
                  },
                ),
              ),
            ),
          ),
          Row(
            children: [
              15.wGap,
              BlocProvider(
                create: (context) => NotificationBloc(NotificationRepoImpl())
                  ..add(GetNotification(type: '')),
                child: BlocBuilder<NotificationBloc, NotificationState>(
                  builder: (context, state) {
                    if (state is AllNotificationState) {
                      return CustomSvgIcons(
                        icon: (state.data.today.isEmpty)
                            ? SvgIcons.notificationIcon
                            : SvgIcons.notificationdot,
                        onTap: () => !AuthService.isLoggedIn
                            ? () {
                                showLoginPromptDialog(context);
                              }
                            : context.push(Routes.notificationAllPage),
                      );
                    } else {
                      return CustomSvgIcons(
                        icon: SvgIcons.notificationIcon,
                        onTap: () => !AuthService.isLoggedIn
                            ? showLoginPromptDialog(context)
                            : context.push(Routes.notificationAllPage),
                      );
                    }
                  },
                ),
              ),
              Row(
                children: [
                  15.wGap,
                  BlocProvider(
                    create: (BuildContext context) =>
                        CartBloc(cartApi: CartApiImpl())..add(GetCart()),
                    child: const CartIcon(),
                  ),
                ],
              ),
              8.wGap,
            ],
          ),
        ],
      ),

      //     Row(
      //   children: [
      //     GestureDetector(
      //       onTap: () {
      //         context.push(Routes.profileLandingPage).then((v) {
      //           if (context.mounted) {
      //             context.read<ProfileBloc>().add(FetchUserProfileEvent());
      //           }
      //         });
      //       },
      //       child: const CircleAvatar(
      //         radius: 25,
      //         backgroundColor: Colors.grey,
      //         child: Icon(Icons.person, size: 35),
      //       ),
      //     ),
      //     const SizedBox(width: 12),
      //     Expanded(
      //       child: Column(
      //         crossAxisAlignment: CrossAxisAlignment.start,
      //         children: [
      //           Text(
      //             "${appLocalization.hi}, ${widget.userName ?? 'User'}",
      //             style: Theme.of(context)
      //                 .textTheme
      //                 .titleMedium
      //                 ?.copyWith(fontWeight: FontWeight.bold),
      //           ),
      //           const SizedBox(height: 4),
      //           AnimatedSwitcher(
      //             duration: const Duration(milliseconds: 500),
      //             child: Text(
      //               messages[_messageIndex],
      //               key: ValueKey(_messageIndex),
      //               style: Theme.of(context).textTheme.bodyMedium,
      //             ),
      //           ),
      //         ],
      //       ),
      //     ),
      //   ],
      // ),
    );
  }
}
