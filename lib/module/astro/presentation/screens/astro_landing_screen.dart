import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/astro/data/models/astro_panchang_model.dart';
import 'package:daiv/module/astro/data/models/rashi_model.dart';
import 'package:daiv/module/home_screen/presentation/screen/home_screen.dart';
import 'package:daiv/module/home_screen/presentation/widgets/greeting_header.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_bloc.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_event.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_state.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/network/network_service.dart';
import '../../../../utils/constants/routes_name.dart';
import '../../domain/astro_repository_impl.dart';
import '../bloc/astro_bloc.dart';
import '../bloc/astro_event.dart';
import '../widgets/calender_widget.dart';
import '../widgets/heroscopre_widgets.dart';
import '../widgets/panchan_widget.dart';

class AstroPram {
  final bool needBack;
  final bool isNotFromHome;

  AstroPram({this.needBack = false, this.isNotFromHome = false});
}

class AstroLandingScreen extends StatefulWidget {
  const AstroLandingScreen({
    super.key,
    this.params,
    this.panchangData,
  });

  final AstroPanchang? panchangData;
  final AstroPram? params;

  @override
  State<AstroLandingScreen> createState() => _AstroLandingScreenState();
}

class _AstroLandingScreenState extends State<AstroLandingScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedTabIndex = 0;

  RashiModel? currSelectedRashi;
  late String zodiac;
  late AstroBloc _bloc;

  String selectedDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  bool isSearchBarPinned = false;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _bloc = AstroBloc(astroRepository: AstroRepositoryImpl(NetworkService()))
      ..add(FetchAstroPanchangEvent(selectedDate));
    if (widget.params?.isNotFromHome ?? false) {
      context.read<ProfileBloc>().add(FetchUserProfileEvent());
    }
    _scrollController.addListener(() {
      if (_scrollController.offset > 60 && !isSearchBarPinned) {
        setState(() => isSearchBarPinned = true);
      } else if (_scrollController.offset <= 60 && isSearchBarPinned) {
        setState(() => isSearchBarPinned = false);
      }
      // else {
      //   setState(() => isSearchBarPinned = false);
      // }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print('----------panchang data in astro page--------');
    print(widget.panchangData);
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final appLocalization = AppLocalizations.of(context)!;
    final tabs = [
      appLocalization.horoscope,
      appLocalization.panchang,
      appLocalization.calendar
    ];
    return BlocProvider<AstroBloc>(
      create: (_) => _bloc,
      child: CustomScaffold(
        // appBar: CustomAppBar(
        //   title:
        //       (widget.params?.needBack ?? false) ? appLocalization.astro : '',
        //   leadingWidth: (widget.params?.needBack ?? false) ? null : 200.w,
        //   leadingWidget: (widget.params?.needBack ?? false)
        //       ? null
        //       : GestureDetector(
        //           onTap: () {
        //             context.push(Routes.profileLandingPage).then((v) {
        //               if (context.mounted) {
        //                 context
        //                     .read<ProfileBloc>()
        //                     .add(FetchUserProfileEvent());
        //               }
        //             });
        //           },
        //           child: BlocBuilder<ProfileBloc, ProfileState>(
        //             builder: (context, state) {
        //               if (state is UserProfileLoadedState) {
        //                 return Row(
        //                   mainAxisAlignment: MainAxisAlignment.start,
        //                   children: [
        //                     10.wGap,
        //                     if (state.userProfile.profilePicturePath != null)
        //                       CircleAvatar(
        //                         radius: 23,
        //                         backgroundImage: NetworkImage(
        //                             state.userProfile.profilePicturePath),
        //                       )
        //                     else
        //                       const CircleAvatar(
        //                         radius: 23,
        //                         backgroundImage:
        //                             AssetImage(AssetsPath.daivLogo),
        //                       ),
        //                     10.wGap,
        //                     SizedBox(
        //                       width: 125,
        //                       child: Text(
        //                         "${appLocalization.hi}, ${state.userProfile.fullName ?? ''}",
        //                         overflow: TextOverflow.ellipsis,
        //                         style: Theme.of(context)
        //                             .extension<TextStyleThemeExtension>()
        //                             ?.medium16!
        //                             .copyWith(
        //                               color: Colors.black,
        //                             ),
        //                       ),
        //                     )
        //                   ],
        //                 );
        //               }
        //               return Row(
        //                 mainAxisAlignment: MainAxisAlignment.start,
        //                 children: [
        //                   10.wGap,
        //                   const CircleAvatar(
        //                     radius: 23,
        //                     backgroundImage: AssetImage(AssetsPath.daivLogo),
        //                   ),
        //                   10.wGap,
        //                   Text(
        //                     "${appLocalization.hi}, ",
        //                     style: Theme.of(context)
        //                         .extension<TextStyleThemeExtension>()
        //                         ?.medium16!
        //                         .copyWith(
        //                           color: Colors.black,
        //                         ),
        //                   )
        //                 ],
        //               );
        //             },
        //           ),
        //         ),
        //   notificationIcon: true,
        //   searchIcon: true,
        //   cartIcon: false,
        //   action: [
        //     CustomSvgIcons(
        //       icon: SvgIcons.notificationIcon,
        //       onTap: () => context.push(Routes.notificationAllPage),
        //     ),
        //     const SizedBox(
        //       width: 10,
        //     ),
        //     CustomSvgIcons(
        //       icon: SvgIcons.calendar2,
        //       onTap: () {
        //         showModalBottomSheet(
        //           context: context,
        //           shape: const RoundedRectangleBorder(
        //             borderRadius:
        //                 BorderRadius.vertical(top: Radius.circular(16)),
        //           ),
        //           isScrollControlled: true,
        //           // Optional: use if calendar needs full height
        //           builder: (context) {
        //             return const Padding(
        //               padding: EdgeInsets.only(
        //                   // bottom: MediaQuery.of(context).viewInsets.bottom,
        //                   ),
        //               child: CalenderWidget(),
        //             );
        //           },
        //         );
        //       },
        //     ),
        //     const SizedBox(
        //       width: 15,
        //     )
        //   ],
        // ),
        backgroundColor: Colors.white,
        body: SafeArea(
          child: CustomScrollView(
            controller: _scrollController,
            slivers: [
              SliverToBoxAdapter(
                  child: GreetingHeader(
                userName: "....",
                isLoading: true,
                panchangData: widget.panchangData,
                showCalender: true,
              )
                  // BlocBuilder<ProfileBloc, ProfileState>(
                  //   builder: (context, state) {
                  //     final name = state is UserProfileLoadedState
                  //         ? state.userProfile.fullName
                  //         : "User";
                  //     return GreetingHeader(userName: name);
                  //   },
                  // ),
                  ),
              SliverPersistentHeader(
                pinned: true,
                delegate: SearchBarDelegate(isPinned: isSearchBarPinned),
              ),
              SliverToBoxAdapter(
                child: HeroScopeWidgets(
                  panchangData: widget.panchangData,
                ),
                // Stack(
                //   children: [
                //     // Image.asset(
                //     //   AssetsPath.signUpCover,
                //     //   fit: BoxFit.cover,
                //     //   width: double.maxFinite,
                //     //   height: size.height,
                //     // ),
                //     SafeArea(
                //       child: Padding(
                //         padding: const EdgeInsets.all(0.0),
                //         child: Column(
                //           children: [
                //             Container(
                //               alignment: Alignment.center,
                //               decoration: BoxDecoration(
                //                 color: Colors.white54,
                //                 borderRadius: BorderRadius.circular(10),
                //               ),
                //               // padding: const EdgeInsets.all(3),
                //               // child: TabBar(
                //               //   tabAlignment: TabAlignment.fill,
                //               //   controller: _tabController,
                //               //   dividerColor: const Color(0xffF7F7F7).withOpacity(0.02),
                //               //   labelColor: theme.primaryColor,
                //               //   labelStyle:
                //               //       theme.extension<TextStyleThemeExtension>()!.bold14,
                //               //   unselectedLabelStyle: theme
                //               //       .extension<TextStyleThemeExtension>()!
                //               //       .bold14
                //               //       ?.copyWith(color: const Color(0xFF8D8E9F)),
                //               //   unselectedLabelColor: theme
                //               //       .extension<BottomNavigationBarThemeData>()
                //               //       ?.unselectedItemColor,
                //               //   indicatorWeight: 0,
                //               //   indicator: BoxDecoration(
                //               //     border: Border.all(color: const Color(0xffF7F7F7)),
                //               //     borderRadius: BorderRadius.circular(10),
                //               //     color: Colors.white,
                //               //     boxShadow: [
                //               //       BoxShadow(
                //               //         color: const Color(0xFF000000).withOpacity(0.14),
                //               //         blurRadius: 3,
                //               //         spreadRadius: 1,
                //               //         offset: const Offset(0, 5),
                //               //       ),
                //               //     ],
                //               //   ),
                //               //   indicatorSize: TabBarIndicatorSize.tab,
                //               //   indicatorColor: Colors.grey,
                //               //   indicatorPadding: EdgeInsets.zero,
                //               //   padding: EdgeInsets.zero,
                //               //   labelPadding: EdgeInsets.zero,
                //               //   onTap: (index) {
                //               //     if (index == 1) {
                //               //       // Check if the second tab is selected
                //               //       final date =
                //               //           selectedDate; // Ensure this is available in the scope
                //               //       print("Fetching Panchang data for date: $date");
                //               //
                //               //       // Dispatch event to AstroBloc for fetching Panchang data
                //               //       _bloc.add(FetchAstroPanchangEvent(date));
                //               //     }
                //               //   },
                //               //   tabs: List.generate(
                //               //     tabs.length,
                //               //     (index) => Tab(
                //               //       text: tabs[index],
                //               //     ),
                //               //   ),
                //               // ),
                //             ),
                //             // 10.hGap,
                //             // if (state is AstroPanchangLoadedState ||
                //             //     state is AstroPredictionLoadedState)
                //             const Expanded(
                //               child: HeroScopeWidgets(),
                //               // TabBarView(
                //               //   controller: _tabController,
                //               //   children: const [
                //               //
                //               //    PanchangWidget(),
                //               // CalenderWidget()
                //               //   ],
                //               // ),
                //             )
                //             // else
                //             //   const CircularProgressIndicator(),
                //           ],
                //         ),
                //       ),
                //     ),
                //   ],
                // ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
