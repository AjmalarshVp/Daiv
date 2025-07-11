import 'package:daiv/module/account_settings/presentation/screens/account_settings_screen.dart';
import 'package:daiv/module/account_settings/presentation/screens/address_settings_screen.dart';
import 'package:daiv/module/account_settings/presentation/screens/delete_account_screen.dart';
import 'package:daiv/module/account_settings/presentation/screens/notification_settings_screen.dart';
import 'package:daiv/module/astro/data/models/astro_panchang_model.dart';
import 'package:daiv/module/astro/presentation/screens/astro_details_screen.dart';
import 'package:daiv/module/astro/presentation/screens/astro_landing_screen.dart';
import 'package:daiv/module/astro/presentation/screens/sacred_solutions_screen.dart';
import 'package:daiv/module/astro/presentation/screens/talk_to_astrologer_screen.dart';
import 'package:daiv/module/astro/presentation/widgets/panchan_widget.dart';
import 'package:daiv/module/authentication/presentation/screens/authentication_screen.dart';
import 'package:daiv/module/authentication/presentation/screens/login_success_screen.dart';
import 'package:daiv/module/boarding/presentation/screens/boarding_screen.dart';
import 'package:daiv/module/book_screen/data/book_preview_model.dart';
import 'package:daiv/module/book_screen/presentation/screen/about_book_screen.dart';
import 'package:daiv/module/book_screen/presentation/screen/arguments/book_read_screen_args.dart';
import 'package:daiv/module/book_screen/presentation/screen/arguments/books_list_screen_args.dart';
import 'package:daiv/module/book_screen/presentation/screen/arguments/chapter_list_screen_args.dart';
import 'package:daiv/module/book_screen/presentation/screen/book_read_screen.dart';
import 'package:daiv/module/book_screen/presentation/screen/book_screen.dart';
import 'package:daiv/module/book_screen/presentation/screen/books_list_screen.dart';
import 'package:daiv/module/book_screen/presentation/screen/chapter_list_screen.dart';
import 'package:daiv/module/community_screen/data/community_temple_model.dart'
    as temple;
import 'package:daiv/module/community_screen/data/community_temple_model.dart';
import 'package:daiv/module/community_screen/data/temple_image_view_screen_args.dart';
import 'package:daiv/module/community_screen/presentation/screen/community_details.dart';
import 'package:daiv/module/community_screen/presentation/screen/community_info.dart';
import 'package:daiv/module/community_screen/presentation/screen/community_screen.dart';
import 'package:daiv/module/community_screen/presentation/screen/explore_channels_list_screen.dart';
import 'package:daiv/module/community_screen/presentation/screen/temple_image_view_screen.dart';
import 'package:daiv/module/favourites/data/temple_model.dart';
import 'package:daiv/module/favourites/presentation/screens/book_seemore_screen.dart';
import 'package:daiv/module/favourites/presentation/screens/music_seemore_screen.dart';
import 'package:daiv/module/favourites/presentation/screens/product_seemore_screen.dart';
import 'package:daiv/module/favourites/presentation/screens/pujari_seemore_screen.dart';
import 'package:daiv/module/favourites/presentation/screens/saveditems_screen.dart';
import 'package:daiv/module/favourites/presentation/screens/temple_seemore_screen.dart';
import 'package:daiv/module/favourites/presentation/screens/video_seemore_screen.dart';
import 'package:daiv/module/game/presentation/screens/game_landing_page.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/presentation/screens/jumble_game_screen.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/presentation/screens/jumble_landing_screen.dart';
import 'package:daiv/module/game/presentation/screens/jumble_game/presentation/screens/jumble_level_screen.dart';
import 'package:daiv/module/game/presentation/screens/meditation/presentation/argument/meditation_argument.dart';
import 'package:daiv/module/game/presentation/screens/meditation/presentation/screens/meditation_landing_screen.dart';
import 'package:daiv/module/game/presentation/screens/meditation/presentation/screens/meditation_levels_screen.dart';
import 'package:daiv/module/game/presentation/screens/meditation/presentation/screens/meditation_screen.dart';
import 'package:daiv/module/game/presentation/screens/memory_match/presentation/arguments/memory_game_argu.dart';
import 'package:daiv/module/game/presentation/screens/memory_match/presentation/screens/memory_game_landing_page.dart';
import 'package:daiv/module/game/presentation/screens/memory_match/presentation/screens/memory_game_levels_screen.dart';
import 'package:daiv/module/game/presentation/screens/memory_match/presentation/screens/memory_game_screen.dart';
import 'package:daiv/module/global_search/presentation/screens/global_search_screen.dart';
import 'package:daiv/module/help_center/presentation/screens/help_center_screen.dart';
import 'package:daiv/module/help_center/presentation/screens/order_related_issues.dart';
import 'package:daiv/module/help_center/presentation/screens/raised_issue.dart';
import 'package:daiv/module/help_center/presentation/screens/report_an_issue.dart';
import 'package:daiv/module/help_center/presentation/screens/seva_raised_issue.dart';
import 'package:daiv/module/home_screen/data/banner_model.dart';
import 'package:daiv/module/home_screen/presentation/screen/home_screen.dart';
import 'package:daiv/module/language/presentation/screens/language_selection_screen.dart';
import 'package:daiv/module/language/presentation/screens/splash_language_screen.dart';
import 'package:daiv/module/main_tab/presentation/screen/main_tab.dart';
import 'package:daiv/module/media/presentation/screens/media_lp.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/music_list_args.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/play_list_args.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/play_songs_list.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/song_player_argumets.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/screen/albums_artists_list_screen.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/screen/music_landing_screen.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/screen/music_list_screen.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/screen/play_list_screen.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/screen/song_player.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/widgets/play_list_music_screen.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/arguments/category_video_argu.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/arguments/trending_argu.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/arguments/video_argu.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/screens/category_vedio.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/screens/vedio_landing_page.dart';
import 'package:daiv/module/media/presentation/screens/videos/presentation/screens/video_player_screen.dart';
import 'package:daiv/module/notification_all/presentation/screens/notification_all_panel.dart';
import 'package:daiv/module/profile/presentation/screens/edit_profile.dart';
import 'package:daiv/module/profile/presentation/screens/follow.dart';
import 'package:daiv/module/profile/presentation/screens/general_users_screen.dart';
import 'package:daiv/module/profile/presentation/screens/mudras_report.dart';
import 'package:daiv/module/profile/presentation/screens/my_orders.dart';
import 'package:daiv/module/profile/presentation/screens/other_profile_lp.dart';
import 'package:daiv/module/profile/presentation/screens/profile_lp.dart';
import 'package:daiv/module/pujari/presentation/arguments/my_cart_pujari_args.dart';
import 'package:daiv/module/pujari/presentation/arguments/puja_details_args.dart';
import 'package:daiv/module/pujari/presentation/arguments/puja_list_args.dart';
import 'package:daiv/module/pujari/presentation/arguments/pujari_screen_args.dart';
import 'package:daiv/module/pujari/presentation/arguments/select_pujari_args.dart';
import 'package:daiv/module/pujari/presentation/screens/cart_without_address_screen.dart';
import 'package:daiv/module/pujari/presentation/screens/my_cartwith_address_screen.dart';
import 'package:daiv/module/pujari/presentation/screens/pujari_add_address_screen.dart';
import 'package:daiv/module/pujari/presentation/screens/pujari_details_screen.dart';
import 'package:daiv/module/pujari/presentation/screens/pujari_landing_screen.dart';
import 'package:daiv/module/pujari/presentation/screens/pujari_list_screen.dart';
import 'package:daiv/module/pujari/presentation/screens/pujari_profile_screen.dart';
import 'package:daiv/module/pujari/presentation/screens/select_pujari_screen.dart';
import 'package:daiv/module/quiz/presentation/screens/quiz_lp.dart';
import 'package:daiv/module/quiz/presentation/screens/quiz_screen.dart';
import 'package:daiv/module/reels/presentation/screens/add_reel_screen.dart';
import 'package:daiv/module/reels/presentation/screens/arguments/add_reel_screen_args.dart';
import 'package:daiv/module/reels/presentation/screens/arguments/edit_reel_screen_args.dart';
import 'package:daiv/module/reels/presentation/screens/arguments/my_reels_screen_args.dart';
import 'package:daiv/module/reels/presentation/screens/edit_reel_screen.dart';
import 'package:daiv/module/reels/presentation/screens/my_reels_screen.dart';
import 'package:daiv/module/reels/presentation/screens/reels_landing_page.dart';
import 'package:daiv/module/registration/presentation/screens/arguments/registration_screen_args.dart';
import 'package:daiv/module/registration/presentation/screens/registration_screen.dart';
import 'package:daiv/module/seva/data/all_deity_model.dart' as all_deity;
import 'package:daiv/module/seva/data/details_args_screen.dart';
import 'package:daiv/module/seva/data/donation_temple_screen_args.dart';
import 'package:daiv/module/seva/data/explore_temple_model.dart' as temp;
import 'package:daiv/module/seva/data/new_details_screen_args.dart';
import 'package:daiv/module/seva/data/prasadham_temple_screen_args.dart';
import 'package:daiv/module/seva/data/seva_temple_screen_args.dart';
import 'package:daiv/module/seva/data/temple_explore_args.dart';
import 'package:daiv/module/seva/presentation/screens/all_explore_temple_screen.dart';
import 'package:daiv/module/seva/presentation/screens/checkout_screen.dart';
import 'package:daiv/module/seva/presentation/screens/donation_temple_screen.dart';
import 'package:daiv/module/seva/presentation/screens/donations_certificate_screen.dart';
import 'package:daiv/module/seva/presentation/screens/explore_temple_diety_state_screen.dart';
import 'package:daiv/module/seva/presentation/screens/new_details_screen.dart';
import 'package:daiv/module/seva/presentation/screens/prasadham_temple.dart';
import 'package:daiv/module/seva/presentation/screens/see_more_screen.dart';
import 'package:daiv/module/seva/presentation/screens/selectdiety_screen.dart';
import 'package:daiv/module/seva/presentation/screens/selectdonation_screen.dart';
import 'package:daiv/module/seva/presentation/screens/selectprasad_screen.dart';
import 'package:daiv/module/seva/presentation/screens/selectseva_screen.dart';
import 'package:daiv/module/seva/presentation/screens/selectstate_screen.dart';
import 'package:daiv/module/seva/presentation/screens/seva_landing_screen.dart';
import 'package:daiv/module/seva/presentation/screens/seva_preview_screen.dart';
import 'package:daiv/module/seva/presentation/screens/seva_temple.dart';
import 'package:daiv/module/seva/presentation/screens/single_explore_temple_screen.dart';
import 'package:daiv/module/seva/presentation/screens/temple_explore_screen.dart';
import 'package:daiv/module/seva/presentation/widgets/new_details_widget.dart';
import 'package:daiv/module/spinning_screen/presentation/screen/bhagya_chakra_screen.dart';
import 'package:daiv/module/splash_screen/presentation/screen/splash_screen.dart';
import 'package:daiv/module/store/address/presentation/screens/shipping_address_screen.dart';
import 'package:daiv/module/store/cart/presentation/screens/arguments/cart_screen_args.dart';
import 'package:daiv/module/store/cart/presentation/screens/cart_screen.dart';
import 'package:daiv/module/store/categories/presentation/screens/arguments/more_categories_screen.dart';
import 'package:daiv/module/store/categories/presentation/screens/more_categories_screen.dart';
import 'package:daiv/module/store/favourite/presentation/screens/arguments/favourite_screen_args.dart';
import 'package:daiv/module/store/favourite/presentation/screens/favourite_screen.dart';
import 'package:daiv/module/store/landing_page/data/model/purohit_category_model.dart';
import 'package:daiv/module/store/landing_page/presentation/screens/store_landing_screen.dart';
import 'package:daiv/module/store/product_details/presentation/screens/arguments/product_details_screen_args.dart';
import 'package:daiv/module/store/product_details/presentation/screens/product_details_screen.dart';
import 'package:daiv/module/store/products/presentation/bloc/products/products_bloc.dart';
import 'package:daiv/module/store/products/presentation/screens/arguments/product_and_category_screen_args.dart';
import 'package:daiv/module/store/products/presentation/screens/arguments/products_screen_args.dart';
import 'package:daiv/module/store/products/presentation/screens/products_and_category_screen.dart';
import 'package:daiv/module/store/products/presentation/screens/products_screen.dart';
import 'package:daiv/module/store/review/presentation/screens/arguments/review_screen_args.dart';
import 'package:daiv/module/store/review/presentation/screens/review_screen.dart';
import 'package:daiv/module/store/sort_and_filter/presentation/screens/store_filter_screen.dart';
import 'package:daiv/module/store_module/presentation/screen/Product_detail_screen.dart';
import 'package:daiv/module/store_module/presentation/screen/arguments/category_list_args.dart';
import 'package:daiv/module/store_module/presentation/screen/arguments/product_details_args.dart';
import 'package:daiv/module/store_module/presentation/screen/category_list_screen.dart';
import 'package:daiv/module/store_module/presentation/screen/my_cart_screen.dart';
import 'package:daiv/module/tarot/presentation/screens/sacred_cards_screen.dart';
import 'package:daiv/module/tarot/presentation/screens/sacred_number_screen.dart';
import 'package:daiv/module/tarot/presentation/screens/tarot_card_screen.dart';
import 'package:daiv/module/temple/presentation/screens/create_temple/presentation/screens/create_temple_screen.dart';
import 'package:daiv/module/terms_conditions/presentation/screens/privacy_and_policy.dart';
import 'package:daiv/module/terms_conditions/presentation/screens/terms_and_conditions.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../module/media/presentation/screens/videos/presentation/screens/trending_vedio.dart';
import '../../module/profile/data/domain/profile_repository_impl.dart';
import '../../module/profile/presentation/screens/bloc/edit_profile_bloc.dart';
import '../../module/seva/data/explore_temple_model.dart' as exploretemple;
import '../../module/seva/presentation/args/add_seva_details_args.dart';
import '../../module/seva/presentation/screens/single_seemore_temple_community.dart';
import '../../module/store/address/data/model/address_model.dart';
import '../../module/store/address/presentation/screens/address.dart';
import '../../module/store/landing_page/data/model/samagiri_model.dart';
import '../../module/temple/presentation/screens/create_temple/presentation/screens/create_temple_screen2.dart';
import '../../module/temple/presentation/screens/temple_screen_2.0.dart';
import '../../module/terms_conditions/test_mandir/mandir.dart';

final router = GoRouter(
  initialLocation: Routes.root,
  routes: [
    GoRoute(
        path: Routes.root, builder: (context, state) => const SplashScreen()),
    GoRoute(
      path: Routes.walkThroughScreen,
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: Routes.quizScreen,
      builder: (context, state) => const QuizScreen(),
    ),

    GoRoute(
      path: Routes.mandirTest,
      builder: (context, state) => const MandirTest(),
    ),
    GoRoute(
      path: Routes.gameLandingPage,
      builder: (context, state) => const GameLandingPage(),
    ),
    GoRoute(
      path: Routes.jumbleLandingScreen,
      builder: (context, state) => const JumbleLandingScreen(),
    ),
    GoRoute(
      path: Routes.authenticationScreen,
      builder: (context, state) => const AuthenticationScreen(),
    ),
    GoRoute(
      path: Routes.loginSuccessScreen,
      builder: (context, state) => LoginSuccessScreen(
        args: state.extra as RegistrationScreenArgs,
      ),
    ),
    GoRoute(
      path: Routes.registrationScreen,
      builder: (context, state) => RegistrationScreen(
        args: state.extra as RegistrationScreenArgs,
      ),
    ),
    GoRoute(
      path: Routes.splashLanguageScreen,
      builder: (context, state) => const SplashLanguageScreen(),
    ),
    GoRoute(
      path: Routes.languageSelectionScreen,
      builder: (context, state) => const LanguageSelectionScreen(),
    ),
    GoRoute(
      path: Routes.homeScreen,
      builder: (context, state) => HomeScreen(
        needBack: state.extra as bool? ?? false,
        banner: state.extra as List<HomeBanner> ?? [],
        isLoadingBanner: state.extra as bool ?? false,
        exploreTemple: state.extra as exploretemple.TempleExploreModel,
        sevaLoading: state.extra as bool ?? false,
        panchangData: state.extra as AstroPanchang,
        isPanchnagDataLoading: state.extra as bool,
      ),
    ),
    GoRoute(
      path: Routes.mainTab,
      builder: (context, state) => MainTab(
        index: state.extra as int? ?? 0,
      ),
    ),
    GoRoute(
      path: Routes.showCaseCreateTempleScreen,
      builder: (context, state) => ShowCaseCreateTempleScreen(
        isShownCase: state.extra as bool,
      ),
    ),
    GoRoute(
      path: Routes.templeScreen,
      pageBuilder: (_, state) {
        return CustomTransitionPage(
          key: state.pageKey,
          child: TempleScreen(
            isPujaDone: (state.extra as bool?) ?? false,
          ),
          transitionDuration: const Duration(milliseconds: 450),
          transitionsBuilder: (_, animation, __, child) {
            // Smooth fade animation
            final fadeAnimation = CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            );
            // Smooth zoom (scale) animation
            final scaleAnimation =
                Tween<double>(begin: 0.9, end: 1.0).animate(fadeAnimation);
            return FadeTransition(
              opacity: fadeAnimation,
              child: ScaleTransition(
                scale: scaleAnimation,
                child: child,
              ),
            );
          },
        );
      },
    ),
    GoRoute(
      path: Routes.astroLandingScreen,
      builder: (context, state) =>
          AstroLandingScreen(params: state.extra as AstroPram),
    ),
    GoRoute(
      path: Routes.astroDetailsScreen,
      builder: (context, state) {
        final extras = state.extra as Map<String, dynamic>? ?? {};
        final zodiac = extras['zodiac'] as String? ?? '';
        final icon =
            extras['icon'] as String? ?? ''; // Retrieve the icon parameter
        return AstroDetailsScreen(
          zodiac: zodiac,
          icon: icon, // Pass icon to your screen
        );
      },
    ),
    GoRoute(
      path: Routes.sacredSolutionsScreen,
      builder: (context, state) => const SacredSolutionsScreen(),
    ),
    GoRoute(
      path: Routes.talkToAstroleger,
      builder: (context, state) => const TalkToAstrologerScreen(),
    ),
    GoRoute(
      path: Routes.memoryGameLandingPage,
      builder: (context, state) => const MemoryGameLandingPage(),
    ),
    GoRoute(
      path: Routes.memoryGameLevelsPage,
      builder: (context, state) => const MemoryGameLevelsScreen(),
    ),
    GoRoute(
      path: Routes.memoryGameScreen,
      builder: (context, state) => MemoryGameScreen(
        images: state.extra as MemoryGameArgument,
      ),
    ),

    GoRoute(
      path: Routes.quizLandingPage,
      builder: (context, state) => const QuizLp(),
    ),
    GoRoute(
      path: Routes.jumbleLevelScreen,
      builder: (context, state) => const JumbleLevelScreen(),
    ),
    GoRoute(
      path: Routes.jumbleGameScreen,
      builder: (context, state) => const JumbleGameScreen(),
    ),
    GoRoute(
      path: Routes.bhagyaChakraLandingPage,
      builder: (context, state) => const BhagyaChakraSpinner(),
    ),
    // GoRoute(
    //   path: Routes.mudraHistoryScreen,
    //   builder: (context, state) => const MudraHistoryScreen(),
    // ),
    GoRoute(
      path: Routes.videoLandingPage,
      builder: (context, state) => const VideoLandingPage(),
    ),
    GoRoute(
        path: Routes.songPlayerScreen,
        builder: (context, state) => SongPlayer(
              songs: state.extra as SongPLayerArguments,
            )),
    GoRoute(
      path: Routes.videoPlayerScreen,
      builder: (context, state) => VideoPlayerScreen(
        videoArguments: state.extra as VideoArguments,
      ),
    ),
    GoRoute(
      path: Routes.categoryVideo,
      builder: (context, state) => CategoryVideo(
        argument: state.extra as CategoryVideoArgument,
      ),
    ),
    GoRoute(
      path: Routes.trendingVideo,
      builder: (context, state) => TrendingVideo(
        argument: state.extra as TrendingVideoArgument,
      ),
    ),
    GoRoute(
      path: Routes.mediaLandingPage,
      builder: (context, state) => const MediaLandingPage(),
    ),
    GoRoute(
      path: Routes.addReelScreen,
      builder: (context, state) => AddReelScreen(
        args: state.extra as AddReelScreenArgs,
      ),
    ),
    GoRoute(
      path: Routes.editReelScreen,
      builder: (context, state) => EditReelScreen(
        args: state.extra as EditReelScreenArgs,
      ),
    ),
    GoRoute(
      path: Routes.myReelsScreen,
      builder: (context, state) => MyReelsScreen(
        args: state.extra as MyReelsScreenArgs,
      ),
    ),
    GoRoute(
      path: Routes.musicListPage,
      builder: (context, state) => MusicListScreen(
        args: state.extra as MusicListArgs,
      ),
    ),
    GoRoute(
      path: Routes.createPlayList,
      builder: (context, state) => ListOfPlaylistScreen(
        args: state.extra as PlayListArgs,
      ),
    ),
    GoRoute(
      path: Routes.booksScreen,
      builder: (context, state) => const Books(),
    ),
    GoRoute(
      path: Routes.aboutBookScreen,
      builder: (context, state) => AboutBookScreen(
        book: state.extra as BooksResponse,
      ),
    ),
    GoRoute(
      path: Routes.bookReadScreen,
      builder: (context, state) =>
          BookReadScreen(args: state.extra as BookReadScreenArgs),
    ),
    GoRoute(
      path: Routes.booksListScreen,
      builder: (context, state) =>
          BooksListScreen(args: state.extra as BooksListScreenArgs),
    ),
    GoRoute(
      path: Routes.chapterListScreen,
      builder: (context, state) => ChapterListScreen(
        args: state.extra as ChapterScreenArgs,
      ),
    ),
    GoRoute(
      path: Routes.sevaListScreen,
      builder: (context, state) => const SevaListScreen(),
    ),
    GoRoute(
      path: Routes.prasadListScreen,
      builder: (context, state) => const PrasadaListScreen(),
    ),
    GoRoute(
      path: Routes.donationListScreen,
      builder: (context, state) => const DonationListScreen(),
    ),
    GoRoute(
      path: Routes.stateListScreen,
      builder: (context, state) => const StateListScreen(),
    ),
    GoRoute(
      path: Routes.termsAndCondition,
      builder: (context, state) => TermsAndConditions(),
    ),
    GoRoute(
      path: Routes.privacyPolicy,
      builder: (context, state) => PrivacyPolicy(),
    ),
    GoRoute(
      path: Routes.templeExploreLandingScreen,
      builder: (context, state) => TempleExploreScreen(
        args: state.extra as TempleExploreArgs,
      ),
    ),
    GoRoute(
      path: Routes.profileLandingPage,
      builder: (context, state) => const ProfileLandingPage(),
    ),
    GoRoute(
      path: Routes.notificationAllPage,
      builder: (context, state) => const NotificationAll(),
    ),
    GoRoute(
      path: Routes.musicLandingPage,
      builder: (context, state) => const MusicLandingScreen(),
    ),
    GoRoute(
      path: Routes.tarotCardScreen,
      builder: (context, state) => const TarotCardScreen(),
    ),
    GoRoute(
      path: Routes.sacredCardsScreen,
      builder: (context, state) => const SacredCardsScreen(),
    ),
    GoRoute(
      path: Routes.sacredNumbersScreen,
      builder: (context, state) => const SacredNumbersScreen(),
    ),
    GoRoute(
      path: Routes.reelsLandingScreen,
      builder: (context, state) => const ReelsLandingPage(),
    ),
    GoRoute(
      path: Routes.helpCenterScreen,
      builder: (context, state) => const HelpCenterScreen(),
    ),
    GoRoute(
      path: Routes.raisedIssueScreen,
      builder: (context, state) => const RaisedIssueScreen(),
    ),
    GoRoute(
      path: Routes.orderRelatedIssues,
      builder: (context, state) => const OrderRelatedIssues(),
    ),
    GoRoute(
      path: Routes.reportIssueScreen,
      builder: (context, state) => const ReportAnIssueScreen(),
    ),
    GoRoute(
        path: Routes.communityLandingPage,
        builder: (context, state) => const CommunityScreen()),
    GoRoute(
        path: Routes.communityDetailsScreen,
        builder: (context, state) => CommunityDetailsScreen(
              community: state.extra as Content,
            )),
    GoRoute(
        path: Routes.communityInfo,
        builder: (context, state) => CommunityInfoScreen(
              community: state.extra as Content,
            )),

    GoRoute(
        path: Routes.sevaTemple,
        builder: (context, state) => SevaTempleScreen(
              sevaArgs: state.extra as SevaTempleScreenArgs,
            )),
    GoRoute(
      path: Routes.accountSettingsScreen,
      builder: (context, state) => const AccountSettingsScreen(),
    ),
    GoRoute(
      path: Routes.notificationSettingsScreen,
      builder: (context, state) => const NotificationSettingsScreen(),
    ),
    GoRoute(
      path: Routes.addressSettingsScreen,
      builder: (context, state) => const AddressSettingsScreen(),
    ),
    GoRoute(
      path: Routes.mudrasReportScreen,
      builder: (context, state) => const MudrasReport(),
    ),

    GoRoute(
      path: Routes.editProfileScreen,
      builder: (context, state) {
        return BlocProvider(
          create: (_) => ProfileBloc(
            profileRepository: ProfileRepository(),
          ),
          child: EditProfilePage(),
        );
      },
    ),
    GoRoute(
      path: Routes.myOrdersScreen,
      builder: (context, state) => const MyOrders(),
    ),

    GoRoute(
      path: Routes.followReport,
      builder: (context, state) => FollowReport(type: state.extra as String),
    ),
    GoRoute(
      path: Routes.addAddressScreen,
      builder: (context, state) => AddAddressScreen(
        address: state.extra != null && state.extra is Address
            ? state.extra as Address
            : null,
      ),
    ),

    GoRoute(
      path: Routes.deleteAccLandingScreen,
      builder: (context, state) => const DeleteAccountScreen(),
    ),
    GoRoute(
      path: Routes.donationCertificateScreen,
      builder: (context, state) => const DonationsCertificateScreen(),
    ),
    GoRoute(
      path: Routes.sevaSeeMoreScreen,
      builder: (context, state) => const SevaSeeMoreScreen(),
    ),
    GoRoute(
      path: Routes.newDetailsScreen,
      builder: (context, state) => NewDetailsScreen(
        args: state.extra as SevaAddDetailsArgs,
      ),
    ),
    GoRoute(
      path: Routes.sevaCheckout,
      builder: (context, state) => CheckoutScreen(
        detailScreenArgs: state.extra as DetailsScreenArgs,
      ),
    ),
    GoRoute(
      path: Routes.playListSongs,
      builder: (context, state) => PlayListMusicScreen(
        args: state.extra as PlaySongsListArgs,
      ),
    ),
    GoRoute(
      path: Routes.globalSearchScreen,
      builder: (context, state) => const GlobalSearchScreen(),
    ),
    GoRoute(
      path: Routes.mainCategoriesScreen,
      builder: (context, state) => MoreCategoriesScreen(
        args: state.extra as MoreCategoriesScreenArgs,
      ),
    ),
    // GoRoute(
    //   path: Routes.myCartScreen,
    //   builder: (context, state) => MyCartScreen(),
    // ),
    GoRoute(
      path: Routes.categoryListScreen,
      builder: (context, state) => CategoryListScreen(
        args: state.extra as CategoryListArgs,
      ),
    ),
    // GoRoute(
    //   path: Routes.productDetailScreen,
    //   builder: (context, state) =>
    //       ProductDetailScreen(args: state.extra as ProductScreenArgs),
    // ),
    GoRoute(
      path: Routes.albumsArtistsListScreen,
      builder: (context, state) =>
          AlbumsArtistsListScreen(args: state.extra as AlbumsArtistListArgs),
    ),
    GoRoute(
      path: Routes.viewTempleImageScreen,
      builder: (context, state) =>
          TempleImageViewScreen(args: state.extra as TempleImageViewScreenArgs),
    ),
    GoRoute(
      path: Routes.meditationLandingScreen,
      builder: (context, state) => const MeditationLandingScreen(),
    ),
    GoRoute(
      path: Routes.meditationLevelScreen,
      builder: (context, state) => const MeditationLevelScreen(),
    ),
    GoRoute(
      path: Routes.showCaseMeditationScreen,
      builder: (context, state) => ShowCaseMeditationScreen(
        argument: state.extra as MeditationArgument,
      ),
    ),
    GoRoute(
        path: Routes.pujaDetailScreen,
        builder: (context, state) => PujaDetailScreen(
              args: state.extra as PoojaDetailArgs,
            )),
    GoRoute(
        path: Routes.pujariListLandingScreen,
        builder: (context, state) => PujariListLandingScreen(
              args: state.extra as PujaListArgs,
            )),
    GoRoute(
      path: Routes.selectPujariScreen,
      builder: (context, state) => SelectPujariScreen(
        args: state.extra as PujariScreenArgs,
      ),
    ),
    GoRoute(
      path: Routes.myCartPujariScreen,
      builder: (context, state) => MyCartPujariScreen(
        args: state.extra as MyCartPujariArgs,
      ),
    ),
    GoRoute(
      path: Routes.pujariProfileScreen,
      builder: (context, state) => PujariProfileScreen(
        args: state.extra as SelectPujariArgs,
      ),
    ),
    GoRoute(
      path: Routes.pujariAddAddressScreen,
      builder: (context, state) => const PujariAddAddressScreen(),
    ),
    GoRoute(
      path: Routes.cartWithoutAddressScreen,
      builder: (context, state) => CartWithoutAddressScreen(
        args: state.extra as MyCartPujariArgs,
      ),
    ),
    GoRoute(
      path: Routes.sevaRaisedIssue,
      builder: (context, state) => SevaRaisedIssue(
        issues: state.extra as List<String>,
      ),
    ),
    GoRoute(
      path: Routes.bookShowMore,
      builder: (context, state) => const BookSeeMoreScreen(),
    ),
    GoRoute(
      path: Routes.savedItemsScreen,
      builder: (context, state) => const SavedItemsScreen(),
    ),
    GoRoute(
      path: Routes.musicShowMore,
      builder: (context, state) => const MusicSeeMoreScreen(),
    ),
    GoRoute(
      path: Routes.videoShowMore,
      builder: (context, state) => const VideoSeeMoreScreen(),
    ),
    GoRoute(
      path: Routes.templeShowMore,
      builder: (context, state) => TempleSeeMoreScreen(
        templeItem: state.extra as List<FavTemple>,
      ),
    ),
    GoRoute(
      path: Routes.productShowmore,
      builder: (context, state) => const ProductSeemoreScreen(),
    ),
    GoRoute(
      path: Routes.pujariShowmore,
      builder: (context, state) => const PujariSeemoreScreen(),
    ),
    GoRoute(
        path: Routes.ecommAddressLandingScreen,
        builder: (context, state) => const ShippingAddressScreen()),
    GoRoute(
        path: Routes.productsAndCategoryScreen,
        builder: (context, state) => ProductsAndCategoryScreen(
              args: state.extra as ProductsCategoryScreenArgs,
            )),
    GoRoute(
      path: Routes.productsScreen,
      builder: (context, state) => ProductsScreen(
        args: state.extra as ProductsScreenArgs,
      ),
    ),
    GoRoute(
      path: Routes.cartScreen,
      builder: (context, state) => CartScreen(
        args: state.extra as CartScreenArgs,
      ),
    ),
    GoRoute(
      path: Routes.eCommFavouriteScreen,
      builder: (context, state) => FavouriteScreen(
        args: state.extra as FavouriteScreenArgs,
      ),
    ),
    GoRoute(
      path: Routes.productFilterScreen,
      builder: (context, state) => StoreFilterScreen(
        bloc: state.extra as ProductsBloc,
        categoryId: state as int,
        isProduct: state as bool,
        isCategory: state as bool,
      ),
    ),
    GoRoute(
      path: Routes.productDetailsScreen,
      builder: (context, state) => ProductDetailsScreen(
        args: state.extra as ProductDetailsScreenArgs,
      ),
    ),
    GoRoute(
      path: Routes.reviewScreen,
      builder: (context, state) => ReviewScreen(
        args: state.extra as ReviewScreenArgs,
      ),
    ),
    GoRoute(
      path: Routes.pujariLandingScreen,
      builder: (context, state) => const PujariLandingScreen(),
    ),
    GoRoute(
      path: Routes.generalUsersScreen,
      builder: (context, state) => const GeneralUsersScreen(),
    ),
    GoRoute(
      path: Routes.prasadhamTempleScreen,
      builder: (context, state) => PrasadhamTempleScreen(
        args: state.extra as PrasadhamTempleScreenArgs,
      ),
    ),
    GoRoute(
      path: Routes.donationTempleScreen,
      builder: (context, state) => DonationTempleScreen(
        args: state.extra as DonationTempleScreenArgs,
      ),
    ),
    GoRoute(
      path: Routes.allExploreTempleScreen,
      builder: (context, state) => AllExploreTempleScreen(
        templeExploreData: state.extra as temp.TempleExploreModel,
      ),
    ),
    GoRoute(
      path: Routes.singleExploreTempleScreen,
      builder: (context, state) => SingleExploreTempleScreen(
        temple: state.extra as temp.Content,
      ),
    ),

    GoRoute(
      path: Routes.seeMoreTempleScreenCommunity,
      builder: (context, state) {
        final String templeId = state.extra as String;
        return SeemoreSingelTempleCommunity(
          templeId: templeId,
        );
      },
    ),

    GoRoute(
      path: Routes.selectDeityScreen,
      builder: (context, state) => DeityListScreen(
        allDeityData: state.extra as all_deity.AllDeityModel,
      ),
    ),
    GoRoute(
      path: Routes.exploreTempleDietyStateScreen,
      builder: (context, state) => ExploreTempleDietyStateScreen(
        deityName: state.extra as String,
      ),
    ),
    GoRoute(
      path: Routes.exploreListScreen,
      builder: (context, state) => ExploreListScreen(
        data: state.extra as List<temple.Content>,
      ),
    ),
    GoRoute(
      path: Routes.storeLandingScreen,
      builder: (context, state) => StoreLandingScreen(
        panchangData: state.extra as AstroPanchang,
        isStoreLoading: state.extra as bool,
        isPujariLoading: state.extra as bool,
        productCategories: state.extra as List<ProductCategory>,
        purohitCategories: state.extra as List<PurohitCategoryData>,
      ),
    ),
    GoRoute(
      path: Routes.sevaLandingScreen,
      builder: (context, state) => SevaLandingScreen(
        exploreTemple: state.extra as exploretemple.TempleExploreModel,
        sevaLoading: state.extra as bool ?? false,
      ),
    ),
    GoRoute(
      path: Routes.otherProfileLandingScreen,
      builder: (context, state) => OtherProfileLandingPage(
        userId: state.extra as int,
      ),
    ),
    GoRoute(
      path: Routes.panchangWidget,
      builder: (context, state) {
        final panchangData = state.extra as AstroPanchang;
        return PanchangWidget(panchangData: panchangData);
      },
    ),
    GoRoute(
      path: Routes.SevaPreviewScreen,
      // name: Routes.SevaPreviewScreen,
      builder: (context, state) {
        return SevaPreviewScreen(
          args: state.extra as SevaAddDetailsArgsAddress,
        );
      },
    ),
  ],
);
