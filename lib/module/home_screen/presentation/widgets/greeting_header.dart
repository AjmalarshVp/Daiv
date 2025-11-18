// import 'dart:async';
//
// import 'package:daiv/common_import.dart';
// import 'package:daiv/core/network/auth_service.dart';
// import 'package:daiv/module/astro/data/models/astro_panchang_model.dart';
// import 'package:daiv/module/astro/presentation/widgets/calender_widget.dart';
// import 'package:daiv/module/notification_all/domain/notification_repo_impl.dart';
// import 'package:daiv/module/notification_all/presentation/bloc/notification_bloc.dart';
// import 'package:daiv/module/profile/data/model/user_profile_get_model.dart';
// import 'package:daiv/module/profile/presentation/bloc/edit_profile_bloc.dart';
// import 'package:daiv/module/profile/presentation/bloc/edit_profile_event.dart';
// import 'package:daiv/module/profile/presentation/bloc/edit_profile_state.dart';
// import 'package:daiv/module/profile/presentation/widgets/profile_card.dart';
// import 'package:daiv/module/store/cart/domain/repositories/cart_api_impl.dart';
// import 'package:daiv/module/store/cart/presentation/bloc/cart_bloc.dart';
// import 'package:daiv/module/store/cart/presentation/widgets/cart_icon.dart';
// import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
// import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
// import 'package:daiv/utils/constants/routes_name.dart';
// import 'package:daiv/utils/extensions/num_extensions.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:go_router/go_router.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
//
// class GreetingHeader extends StatefulWidget {
//   final String? userName;
//   final AstroPanchang? panchangData;
//   final bool isLoading;
//   final bool? isGreeting;
//   final VoidCallback? calenderTap;
//   final bool? showCalender;
//
//   const GreetingHeader(
//       {super.key,
//       this.userName,
//       this.panchangData,
//       required this.isLoading,
//       this.calenderTap,
//       this.showCalender = false,
//       this.isGreeting = false});
//
//   @override
//   State<GreetingHeader> createState() => _GreetingHeaderState();
// }
//
// class _GreetingHeaderState extends State<GreetingHeader> {
//   final List<String> keys = ["Tithi", "Nakshatra", "Paksha", "Yoga"];
//   List<String> messages = [];
//   List<List<String>> messagePairs = [];
//   int _messageIndex = 0;
//   Timer? _timer;
//   UserProfileModel? userData;
//   bool isLoading = true;
//   bool showGreeting = true;
//   bool showMessages = false;
//   bool isLoaded = false;
//
//   void _panchangAppBar() {
//     final panchang = widget.panchangData;
//     if (panchang != null) {
//       final Map<String, String> keyValueMap = {
//         "Tithi": panchang.tithi ?? "",
//         "Nakshatra": panchang.nakshatra ?? "",
//         "Paksha": panchang.paksha ?? "",
//         "Yoga": panchang.yoga ?? "",
//       };
//
//       messages = keys.map((key) => "$key: ${keyValueMap[key] ?? ''}").toList();
//
//       for (int i = 0; i < messages.length; i += 2) {
//         messagePairs
//             .add(messages.sublist(i, (i + 2).clamp(0, messages.length)));
//       }
//     }
//
//     Future.delayed(const Duration(seconds: 3), () {
//       if (mounted) {
//         setState(() {
//           showGreeting = false;
//           showMessages = true;
//         });
//
//         if (messagePairs.isNotEmpty) {
//           _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
//             if (mounted) {
//               setState(() {
//                 _messageIndex = (_messageIndex + 1) % messagePairs.length;
//               });
//             }
//           });
//         }
//       }
//     });
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     context.read<ProfileBloc>().add(FetchUserProfileEvent());
//   }
//
//   @override
//   void dispose() {
//     _timer?.cancel();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     if (isLoading && widget.panchangData != null && !isLoaded) {
//       isLoaded = true;
//       _panchangAppBar();
//     }
//     final size = MediaQuery.sizeOf(context);
//     final appLocalization = AppLocalizations.of(context)!;
//
//     String getGreeting(BuildContext context) {
//       final hour = DateTime.now().hour;
//       if (hour >= 0 && hour < 12) return appLocalization.goodMorning;
//       if (hour >= 12 && hour < 17) return appLocalization.goodAfternoon;
//       return appLocalization.goodEvening;
//     }
//
//     return Padding(
//       padding: EdgeInsets.only(top: 10.h, bottom: 4.h),
//       child: Row(
//         children: [
//           Expanded(
//             child: GestureDetector(
//               onTap: !AuthService.isLoggedIn
//                   ? () => showLoginPromptDialog(context)
//                   : () {
//                       context.push(Routes.profileLandingPage).then((v) {
//                         if (context.mounted) {
//                           context
//                               .read<ProfileBloc>()
//                               .add(FetchUserProfileEvent());
//                         }
//                       });
//                     },
//               child: BlocListener<ProfileBloc, ProfileState>(
//                 listener: (context, state) {
//                   if (state is UserProfileLoadedState) {
//                     setState(() {
//                       isLoading = false;
//                       userData = state.userProfile;
//                     });
//                   }
//                 },
//                 child: BlocBuilder<ProfileBloc, ProfileState>(
//                   builder: (context, state) {
//                     return Row(
//                       children: [
//                         13.wGap,
//                         userData != null && userData!.profilePicturePath != null
//                             ? CircleAvatar(
//                                 radius: 25.w,
//                                 backgroundColor: Colors.white,
//                                 backgroundImage:
//                                     NetworkImage(userData!.profilePicturePath),
//                               )
//                             : CircleAvatar(
//                                 radius: 25.w,
//                                 backgroundColor: Colors.transparent,
//                                 child: ProfileImageWidget(
//                                   isHome: true,
//                                   profilepic:
//                                       userData?.profilePicturePath ?? '',
//                                   gender: userData?.gender ?? '',
//                                 )
//
//                                 // userData!.gender != null
//                                 //     ? CustomSvgIcons(
//                                 //         icon: userData!.gender.toUpperCase == "MALE"
//                                 //             ? SvgIcons.maleIcon
//                                 //             : SvgIcons.femaleIcon,
//                                 //         height: 60,
//                                 //       )
//                                 //     : Image.asset(AssetsPath.daivLogo),
//                                 ),
//                         10.wGap,
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               if (showGreeting) ...[
//                                 Row(
//                                   children: [
//                                     Text(
//                                       "Hi, ",
//                                       style: Theme.of(context)
//                                           .textTheme
//                                           .titleMedium
//                                           ?.copyWith(
//                                               fontWeight: FontWeight.w600,
//                                               fontSize: 14),
//                                     ),
//                                     if (!AuthService.isLoggedIn)
//                                       Text(
//                                         "Guest, ",
//                                         style: Theme.of(context)
//                                             .textTheme
//                                             .titleMedium
//                                             ?.copyWith(
//                                                 fontWeight: FontWeight.w600,
//                                                 fontSize: 14),
//                                       ),
//                                     2.wGap,
//                                     isLoading
//                                         ? const SizedBox()
//                                         : Expanded(
//                                             child: Text(
//                                               userData?.fullName ?? "User",
//                                               style: Theme.of(context)
//                                                   .textTheme
//                                                   .titleMedium
//                                                   ?.copyWith(
//                                                       fontWeight:
//                                                           FontWeight.w600,
//                                                       fontSize: 14),
//                                               overflow: TextOverflow.ellipsis,
//                                             ),
//                                           ),
//                                   ],
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Text(
//                                   getGreeting(context),
//                                   style: Theme.of(context).textTheme.bodyMedium,
//                                 ),
//                               ],
//                               if (widget.isLoading &&
//                                   showMessages &&
//                                   messagePairs.isNotEmpty)
//                                 Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: messagePairs[_messageIndex]
//                                       .map(
//                                         (msg) => AnimatedSwitcher(
//                                           duration: const Duration(
//                                               milliseconds: 2000),
//                                           transitionBuilder:
//                                               (child, animation) =>
//                                                   FadeTransition(
//                                                       opacity: animation,
//                                                       child: child),
//                                           child: SizedBox(
//                                             width: double.infinity,
//                                             child: Align(
//                                               alignment: Alignment.centerLeft,
//                                               child: Text(
//                                                 msg,
//                                                 key: ValueKey(
//                                                     "$msg-$_messageIndex"),
//                                                 style: Theme.of(context)
//                                                     .textTheme
//                                                     .bodyMedium,
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//                                       )
//                                       .toList(),
//                                 ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     );
//                   },
//                 ),
//               ),
//             ),
//           ),
//           Row(
//             children: [
//               15.wGap,
//               BlocProvider(
//                 create: (context) => NotificationBloc(NotificationRepoImpl()),
//                 // ..add(GetNotification(type: '')),
//                 child: BlocBuilder<NotificationBloc, NotificationState>(
//                   builder: (context, state) {
//                     final hasNotification = state is AllNotificationState &&
//                         state.data.today.isNotEmpty;
//                     return CustomSvgIcons(
//                       icon: hasNotification
//                           ? SvgIcons.notificationdot
//                           : SvgIcons.notificationIcon,
//                       onTap: () => !AuthService.isLoggedIn
//                           ? showLoginPromptDialog(context)
//                           : context.push(Routes.notificationAllPage),
//                     );
//                   },
//                 ),
//               ),
//               15.wGap,
//               if (widget.showCalender!)
//                 Padding(
//                   padding: EdgeInsets.only(right: 15.w),
//                   child: CustomSvgIcons(
//                     icon: SvgIcons.calendar2,
//                     onTap: () {
//                       showModalBottomSheet(
//                         context: context,
//                         shape: const RoundedRectangleBorder(
//                           borderRadius:
//                               BorderRadius.vertical(top: Radius.circular(16)),
//                         ),
//                         isScrollControlled: true,
//                         // Optional: use if calendar needs full height
//                         builder: (context) {
//                           return Padding(
//                             padding: const EdgeInsets.only(
//                                 // bottom: MediaQuery.of(context).viewInsets.bottom,
//                                 ),
//                             child: CalenderWidget(
//                               panchangData: widget.panchangData,
//                             ),
//                           );
//                         },
//                       );
//                     },
//                   ),
//                 ),
//               if (!widget.showCalender!)
//                 BlocProvider(
//                   create: (context) =>
//                       CartBloc(cartApi: CartApiImpl())..add(GetCart()),
//                   child: const CartIcon(),
//                 ),
//               8.wGap,
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'dart:async';

import 'package:daiv/common_import.dart';
import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/module/astro/data/models/astro_panchang_model.dart';
import 'package:daiv/module/astro/presentation/widgets/calender_widget.dart';
import 'package:daiv/module/notification_all/domain/notification_repo_impl.dart';
import 'package:daiv/module/notification_all/presentation/bloc/notification_bloc.dart';
import 'package:daiv/module/profile/data/model/user_profile_get_model.dart';
import 'package:daiv/module/profile/presentation/bloc/edit_profile_bloc.dart';
import 'package:daiv/module/profile/presentation/bloc/edit_profile_event.dart';
import 'package:daiv/module/profile/presentation/bloc/edit_profile_state.dart';
import 'package:daiv/module/profile/presentation/widgets/profile_card.dart';
import 'package:daiv/module/store/cart/domain/repositories/cart_api_impl.dart';
import 'package:daiv/module/store/cart/presentation/bloc/cart_bloc.dart';
import 'package:daiv/module/store/cart/presentation/widgets/cart_icon.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/login_prompt_dialog.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:intl/intl.dart';

class GreetingHeader extends StatefulWidget {
  final String? userName;
  final AstroPanchang? panchangData;
  final bool isLoading;
  final bool? isGreeting;
  final VoidCallback? calenderTap;
  final bool? showCalender;

  const GreetingHeader({
    super.key,
    this.userName,
    this.panchangData,
    required this.isLoading,
    this.calenderTap,
    this.showCalender = false,
    this.isGreeting = false,
  });

  @override
  State<GreetingHeader> createState() => _GreetingHeaderState();
}

class _GreetingHeaderState extends State<GreetingHeader> {
  final List<String> keys = ["Tithi", "Nakshatra", "Paksha", "Yoga"];
  List<String> messages = [];
  List<List<String>> messagePairs = [];
  int _messageIndex = 0;
  Timer? _timer;
  UserProfileModel? userData;
  bool isLoading = true;
  bool showGreeting = true;
  bool showMessages = false;
  bool isLoaded = false;

  void _panchangAppBar() {
    final panchang = widget.panchangData;
    if (panchang != null) {
      final Map<String, String> keyValueMap = {
        "Tithi": panchang.tithi ?? "",
        "Nakshatra": panchang.nakshatra ?? "",
        "Paksha": panchang.paksha ?? "",
        "Yoga": panchang.yoga ?? "",
      };

      messages = keys.map((key) => "$key: ${keyValueMap[key] ?? ''}").toList();

      for (int i = 0; i < messages.length; i += 2) {
        messagePairs
            .add(messages.sublist(i, (i + 2).clamp(0, messages.length)));
      }
    }

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          showGreeting = false;
          showMessages = true;
        });

        if (messagePairs.isNotEmpty) {
          _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
            if (mounted) {
              setState(() {
                _messageIndex = (_messageIndex + 1) % messagePairs.length;
              });
            }
          });
        }
      }
    });
  }

  @override
  void initState() {
    super.initState();

    final profileState = context.read<ProfileBloc>().state;
    if (profileState is UserProfileLoadedState) {
      userData = profileState.userProfile;
      isLoading = false;
    } else {
      context.read<ProfileBloc>().add(FetchUserProfileEvent());
    }

    if (widget.panchangData != null && !isLoaded) {
      isLoaded = true;
      _panchangAppBar();
    }
  }

  @override
  void didUpdateWidget(covariant GreetingHeader oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.panchangData != null && !isLoaded) {
      isLoaded = true;
      _panchangAppBar();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentDate = DateFormat('dd').format(DateTime.now()); // e.g. '28'
    final appLocalization = AppLocalizations.of(context)!;

    String getGreeting(BuildContext context) {
      final hour = DateTime.now().hour;
      if (hour >= 0 && hour < 12) return appLocalization.goodMorning;
      if (hour >= 12 && hour < 17) return appLocalization.goodAfternoon;
      return appLocalization.goodEvening;
    }

    return Padding(
      padding: EdgeInsets.only(top: 10.h, bottom: 4.h),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: !AuthService.isLoggedIn
                  ? () => showLoginPromptDialog(context)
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
                listenWhen: (previous, current) =>
                    current is UserProfileLoadedState,
                listener: (context, state) {
                  if (state is UserProfileLoadedState) {
                    setState(() {
                      isLoading = false;
                      userData = state.userProfile;
                    });
                  }
                },
                child: BlocBuilder<ProfileBloc, ProfileState>(
                  builder: (context, state) {
                    return Row(
                      children: [
                        13.wGap,
                        userData != null && userData!.profilePicturePath != null
                            ? CircleAvatar(
                                radius: 25.w,
                                backgroundColor: Colors.white,
                                backgroundImage:
                                    NetworkImage(userData!.profilePicturePath),
                              )
                            : CircleAvatar(
                                radius: 25.w,
                                backgroundColor: Colors.transparent,
                                child: ProfileImageWidget(
                                  isHome: true,
                                  profilepic:
                                      userData?.profilePicturePath ?? '',
                                  gender: userData?.gender ?? '',
                                ),
                              ),
                        10.wGap,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (showGreeting) ...[
                                Row(
                                  children: [
                                    Text(
                                      "Hi, ",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14),
                                    ),
                                    if (!AuthService.isLoggedIn)
                                      Text(
                                        "Guest, ",
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 14),
                                      ),
                                    2.wGap,
                                    isLoading
                                        ? const SizedBox()
                                        : Expanded(
                                            child: Text(
                                               userData?.fullName ?? "User",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 14),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  getGreeting(context),
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ],
                              if (widget.isLoading &&
                                  showMessages &&
                                  messagePairs.isNotEmpty)
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: messagePairs[_messageIndex]
                                      .map(
                                        (msg) => AnimatedSwitcher(
                                          duration: const Duration(
                                              milliseconds: 2000),
                                          transitionBuilder:
                                              (child, animation) =>
                                                  FadeTransition(
                                                      opacity: animation,
                                                      child: child),
                                          child: SizedBox(
                                            width: double.infinity,
                                            child: Align(
                                              alignment: Alignment.centerLeft,
                                              child: Text(
                                                msg,
                                                key: ValueKey(
                                                    "$msg-$_messageIndex"),
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyMedium,
                                              ),
                                            ),
                                          ),
                                        ),
                                      )
                                      .toList(),
                                ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
          Row(
            children: [
              15.wGap,
              if (widget.showCalender!)
                Padding(
                  padding: EdgeInsets.only(right: 15.w),
                  child: Stack(
                    children: [
                      CustomSvgIcons(
                        icon: SvgIcons.calendar2,
                      ),
                      Positioned(
                         bottom: 3,
                        left: 0,
                        right: 0,
                        child: GestureDetector(
                          onTap: (){
                            showModalBottomSheet(
                              context: context,
                              shape: const RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.vertical(top: Radius.circular(16)),
                              ),
                              isScrollControlled: true,
                              builder: (context) {
                                return CalenderWidget(
                                  panchangData: widget.panchangData,
                                );
                              },
                            );
                          },
                          child: Center(
                            child: Text(
                              currentDate,
                              style: const TextStyle(
                                fontSize: 8,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              BlocProvider(
                create: (context) => NotificationBloc(NotificationRepoImpl()),
                child: BlocBuilder<NotificationBloc, NotificationState>(
                  builder: (context, state) {
                    final hasNotification = state is AllNotificationState &&
                        state.data.today.isNotEmpty;
                    return CustomSvgIcons(
                      icon: hasNotification
                          ? SvgIcons.notificationdot
                          : SvgIcons.notificationIcon,
                      onTap: () => !AuthService.isLoggedIn
                          ? showLoginPromptDialog(context)
                          : context.push(Routes.notificationAllPage),
                    );
                  },
                ),
              ),
              15.wGap,
              // if (!widget.showCalender!)
              //   BlocProvider(
              //     create: (context) =>
              //         CartBloc(cartApi: CartApiImpl())..add(GetCart()),
              //     child: const CartIcon(),
              //   ),
              8.wGap,
            ],
          ),
        ],
      ),
    );
  }
}
