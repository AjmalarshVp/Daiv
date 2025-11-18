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
import 'package:daiv/module/help_center/presentation/screens/report_an_issue.dart'
    show ReportAnIssueScreen;
import 'package:daiv/module/help_center/presentation/screens/seva_raised_issue.dart';
import 'package:daiv/module/home_screen/data/banner_model.dart';
import 'package:daiv/module/home_screen/presentation/args/daiv_bharathi_pooja_args.dart';
import 'package:daiv/module/home_screen/presentation/args/puja_details_args.dart';
import 'package:daiv/module/home_screen/presentation/screen/add_daiv_details_screen.dart';
import 'package:daiv/module/home_screen/presentation/screen/home_screen.dart';
import 'package:daiv/module/language/presentation/screens/language_selection_screen.dart';
import 'package:daiv/module/language/presentation/screens/splash_language_screen.dart';
import 'package:daiv/module/main_tab/presentation/argument/main_tab_argument.dart';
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
import 'package:daiv/module/profile/presentation/screens/seva_details_screen.dart';
import 'package:daiv/module/pujari/presentation/arguments/my_cart_pujari_args.dart';
import 'package:daiv/module/pujari/presentation/arguments/puja_details_args.dart';
import 'package:daiv/module/pujari/presentation/arguments/puja_list_args.dart';
import 'package:daiv/module/pujari/presentation/arguments/pujari_screen_args.dart';
import 'package:daiv/module/pujari/presentation/arguments/select_pujari_args.dart';
import 'package:daiv/module/pujari/presentation/screens/cart_without_address_screen.dart';
import 'package:daiv/module/pujari/presentation/screens/my_cart_with_address_screen.dart';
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
import 'package:daiv/module/seva/presentation/screens/selectprasad_screen.dart';
import 'package:daiv/module/seva/presentation/screens/selectseva_screen.dart';
import 'package:daiv/module/seva/presentation/screens/seva_explore_landing_screen.dart';
import 'package:daiv/module/seva/presentation/screens/seva_landing_screen.dart';
import 'package:daiv/module/seva/presentation/screens/seva_preview_screen.dart';
import 'package:daiv/module/seva/presentation/screens/seva_temple.dart';
import 'package:daiv/module/seva/presentation/screens/temple_explore_screen.dart';
import 'package:daiv/module/spinning_screen/presentation/screen/bhagya_chakra_screen.dart';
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
import 'package:daiv/module/store_module/presentation/screen/arguments/category_list_args.dart';
import 'package:daiv/module/store_module/presentation/screen/category_list_screen.dart';
import 'package:daiv/module/tarot/presentation/screens/sacred_cards_screen.dart';
import 'package:daiv/module/tarot/presentation/screens/sacred_number_screen.dart';
import 'package:daiv/module/tarot/presentation/screens/tarot_card_screen.dart';
import 'package:daiv/module/tax_invoice/seva_invoice.dart';
import 'package:daiv/module/tax_invoice/seva_tax.dart';
import 'package:daiv/module/terms_conditions/presentation/screens/privacy_and_policy.dart';
import 'package:daiv/module/terms_conditions/presentation/screens/terms_and_conditions.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../module/help_center/presentation/screens/report_an_issue.dart';
import '../../module/home_screen/presentation/screen/GanapatiPujaScreen.dart';
import '../../module/media/presentation/screens/videos/presentation/screens/trending_vedio.dart';
import '../../module/profile/data/domain/profile_repository_impl.dart';
import '../../module/profile/presentation/bloc/edit_profile_bloc.dart';
import '../../module/profile/presentation/screens/booked_pujari_details.dart';
import '../../module/profile/presentation/screens/product_details_page.dart';
import '../../module/profile/presentation/screens/puja_order_detail_screen.dart';
import '../../module/seva/data/explore_temple_model.dart' as exploretemple;
import '../../module/seva/presentation/args/add_seva_details_args.dart';
import '../../module/seva/presentation/args/ecplore_temple_by_id.dart';
import '../../module/seva/presentation/screens/single_seemore_temple_community.dart';
import '../../module/splash_screen/presentation/screen/splash_screen.dart';
import '../../module/store/address/data/model/address_model.dart';
import '../../module/store/address/presentation/screens/address.dart';
import '../../module/store/landing_page/data/model/samagiri_model.dart';
import '../../module/tax_invoice/product_tax_screen.dart';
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
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const OnboardingScreen()),
    ),
    GoRoute(
      path: Routes.quizScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const QuizScreen()),
    ),

    GoRoute(
      path: Routes.mandirTest,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const MandirTest()),
    ),
    GoRoute(
      path: Routes.gameLandingPage,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const GameLandingPage()),
    ),
    GoRoute(
      path: Routes.jumbleLandingScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const JumbleLandingScreen()),
    ),
    GoRoute(
      path: Routes.authenticationScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const AuthenticationScreen()),
    ),
    GoRoute(
      path: Routes.loginSuccessScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: LoginSuccessScreen(
              args: state.extra as RegistrationScreenArgs,
            ),
          ),
    ),
    GoRoute(
      path: Routes.registrationScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: RegistrationScreen(
              args: state.extra as RegistrationScreenArgs,
            ),
          ),
    ),
    GoRoute(
      path: Routes.splashLanguageScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const SplashLanguageScreen()),
    ),
    GoRoute(
      path: Routes.languageSelectionScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const LanguageSelectionScreen()),
    ),
    GoRoute(
      path: Routes.homeScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: HomeScreen(
              needBack: state.extra as bool? ?? false,
              banner: state.extra as List<HomeBanner> ?? [],
              isLoadingBanner: state.extra as bool ?? false,
              exploreTemple: state.extra as exploretemple.TempleExploreModel,
              sevaLoading: state.extra as bool ?? false,
              panchangData: state.extra as AstroPanchang,
              isPanchnagDataLoading: state.extra as bool,
            ),
          ),
    ),
    GoRoute(
      path: Routes.mainTab,
      pageBuilder: (context, state) {
        final uri = state.uri;

        return _buildPageWithDefaultTransition(
          key: state.pageKey,
          child: MainTab(
            args: state.extra is MainTabArgument
                ? state.extra as MainTabArgument
                : MainTabArgument(
                index:
                int.tryParse(uri.queryParameters['index'] ?? '0') ?? 0,
                url: "",
                isLiked: false,
                id: 0,
                bookId: 0), // safe fallback
          ),
        );
      },
    ),
    GoRoute(
      path: Routes.showCaseCreateTempleScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: ShowCaseCreateTempleScreen(
              isShownCase: state.extra as bool,
            ),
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
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const SacredSolutionsScreen()),
    ),
    GoRoute(
      path: Routes.talkToAstroleger,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const TalkToAstrologerScreen()),
    ),
    GoRoute(
      path: Routes.memoryGameLandingPage,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const MemoryGameLandingPage()),
    ),
    GoRoute(
      path: Routes.memoryGameLevelsPage,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const MemoryGameLevelsScreen()),
    ),
    GoRoute(
      path: Routes.memoryGameScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: MemoryGameScreen(
              images: state.extra as MemoryGameArgument,
            ),
          ),
    ),

    GoRoute(
      path: Routes.quizLandingPage,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const QuizLp()),
    ),
    GoRoute(
      path: Routes.jumbleLevelScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const JumbleLevelScreen()),
    ),
    GoRoute(
      path: Routes.jumbleGameScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const JumbleGameScreen()),
    ),
    GoRoute(
      path: Routes.bhagyaChakraLandingPage,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const BhagyaChakraSpinner()),
    ),
    // GoRoute(
    //   path: Routes.mudraHistoryScreen,
    //   builder: (context, state) => const MudraHistoryScreen(),
    // ),
    GoRoute(
      path: Routes.videoLandingPage,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const VideoLandingPage()),
    ),
    GoRoute(
        path: Routes.songPlayerScreen,
        pageBuilder: (context, state) =>
            _buildPageWithDefaultTransition(
              key: state.pageKey,
              child: SongPlayer(
                songs: state.extra as SongPLayerArguments,
              ),
            )),
    GoRoute(
      path: Routes.videoPlayerScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: VideoPlayerScreen(
              videoArguments: state.extra as VideoArguments,
            ),
          ),
    ),
    GoRoute(
      path: Routes.categoryVideo,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: CategoryVideo(
              argument: state.extra as CategoryVideoArgument,
            ),
          ),
    ),
    GoRoute(
      path: Routes.trendingVideo,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: TrendingVideo(
              argument: state.extra as TrendingVideoArgument,
            ),
          ),
    ),
    GoRoute(
      path: Routes.mediaLandingPage,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const MediaLandingPage()),
    ),
    GoRoute(
      path: Routes.addReelScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: AddReelScreen(
              args: state.extra as AddReelScreenArgs,
            ),
          ),
    ),
    GoRoute(
      path: Routes.editReelScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: EditReelScreen(
              args: state.extra as EditReelScreenArgs,
            ),
          ),
    ),
    GoRoute(
      path: Routes.myReelsScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: MyReelsScreen(
              args: state.extra as MyReelsScreenArgs,
            ),
          ),
    ),
    GoRoute(
      path: Routes.musicListPage,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: MusicListScreen(
              args: state.extra as MusicListArgs,
            ),
          ),
    ),
    GoRoute(
      path: Routes.createPlayList,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: ListOfPlaylistScreen(
              args: state.extra as PlayListArgs,
            ),
          ),
    ),
    GoRoute(
      path: Routes.booksScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const Books()),
    ),
    GoRoute(
      path: Routes.aboutBookScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: AboutBookScreen(
              book: state.extra as BooksResponse,
            ),
          ),
    ),
    GoRoute(
      path: Routes.bookReadScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey,
              child: BookReadScreen(args: state.extra as BookReadScreenArgs)),
    ),
    GoRoute(
      path: Routes.booksListScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey,
              child: BooksListScreen(args: state.extra as BooksListScreenArgs)),
    ),
    GoRoute(
      path: Routes.chapterListScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: ChapterListScreen(
              args: state.extra as ChapterScreenArgs,
            ),
          ),
    ),
    GoRoute(
      path: Routes.sevaListScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: SevaListScreen(
              itemType: state.extra as String,
            ),
          ),
    ),
    // GoRoute(
    //   path: Routes.prasadListScreen,
    //   builder: (context, state) => const PrasadaListScreen(),
    // ),
    // GoRoute(
    //   path: Routes.donationListScreen,
    //   builder: (context, state) => const DonationListScreen(),
    // ),
    // GoRoute(
    //   path: Routes.stateListScreen,
    //   builder: (context, state) => const StateListScreen(),
    // ),
    GoRoute(
      path: Routes.termsAndCondition,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: TermsAndConditions()),
    ),
    GoRoute(
      path: Routes.privacyPolicy,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: PrivacyPolicy()),
    ),
    GoRoute(
      path: Routes.templeExploreLandingScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: TempleExploreScreen(
              args: state.extra as TempleExploreArgs,
            ),
          ),
    ),
    GoRoute(
      path: Routes.profileLandingPage,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const ProfileLandingPage()),
    ),
    GoRoute(
      path: Routes.notificationAllPage,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const NotificationAll()),
    ),
    GoRoute(
      path: Routes.musicLandingPage,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const MusicLandingScreen()),
    ),
    GoRoute(
      path: Routes.tarotCardScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const TarotCardScreen()),
    ),
    GoRoute(
      path: Routes.sacredCardsScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const SacredCardsScreen()),
    ),
    GoRoute(
      path: Routes.sacredNumbersScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const SacredNumbersScreen()),
    ),
    GoRoute(
      path: Routes.reelsLandingScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const ReelsLandingPage()),
    ),
    GoRoute(
      path: Routes.helpCenterScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const HelpCenterScreen()),
    ),
    GoRoute(
      path: Routes.raisedIssueScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const RaisedIssueScreen()),
    ),
    GoRoute(
      path: Routes.orderRelatedIssues,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const OrderRelatedIssuesScreen()),
    ),
    GoRoute(
      path: Routes.reportIssueScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const ReportAnIssueScreen()),
    ),
    GoRoute(
        path: Routes.communityLandingPage,
        pageBuilder: (context, state) =>
            _buildPageWithDefaultTransition(
                key: state.pageKey, child: const CommunityScreen())),
    GoRoute(
        path: Routes.communityDetailsScreen,
        pageBuilder: (context, state) =>
            _buildPageWithDefaultTransition(
              key: state.pageKey,
              child: CommunityDetailsScreen(
                community: state.extra as Content,
              ),
            )),
    GoRoute(
        path: Routes.communityInfo,
        pageBuilder: (context, state) =>
            _buildPageWithDefaultTransition(
              key: state.pageKey,
              child: CommunityInfoScreen(
                community: state.extra as Content,
              ),
            )),

    GoRoute(
        path: Routes.sevaTemple,
        pageBuilder: (context, state) =>
            _buildPageWithDefaultTransition(
              key: state.pageKey,
              child: SevaTempleScreen(
                sevaArgs: state.extra as SevaTempleScreenArgs,
              ),
            )),
    GoRoute(
      path: Routes.accountSettingsScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const AccountSettingsScreen()),
    ),
    GoRoute(
      path: Routes.notificationSettingsScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const NotificationSettingsScreen()),
    ),
    GoRoute(
      path: Routes.addressSettingsScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const AddressSettingsScreen()),
    ),
    GoRoute(
      path: Routes.mudrasReportScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const MudrasReport()),
    ),

    GoRoute(
      path: Routes.editProfileScreen,
      builder: (context, state) {
        return BlocProvider(
          create: (_) =>
              ProfileBloc(
                profileRepository: ProfileRepository(),
              ),
          child: EditProfilePage(),
        );
      },
    ),
    GoRoute(
      path: Routes.myOrdersScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const MyOrders()),
    ),
    GoRoute(
      path: Routes.sevaDetailsPage,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey,
              child: SevaDetailsPage(
                orderId: state.extra as int,
              )),
    ),
    GoRoute(
      path: Routes.productDetailsPage,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey,
              child: ProductDetailsPage(
                orderId: state.extra as int,
              )),
    ),

    GoRoute(
      path: Routes.followReport,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey,
              child: FollowReport(type: state.extra as String)),
    ),
    GoRoute(
      path: Routes.addAddressScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: AddAddressScreen(
              address: state.extra != null && state.extra is Address
                  ? state.extra as Address
                  : null,
            ),
          ),
    ),

    GoRoute(
      path: Routes.deleteAccLandingScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const DeleteAccountScreen()),
    ),
    GoRoute(
      path: Routes.donationCertificateScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const DonationsCertificateScreen()),
    ),
    GoRoute(
      path: Routes.sevaSeeMoreScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const SevaSeeMoreScreen()),
    ),
    GoRoute(
      path: Routes.newDetailsScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: NewDetailsScreen(
              args: state.extra as SevaAddDetailsArgs,
            ),
          ),
    ),
    GoRoute(
      path: Routes.sevaCheckout,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: CheckoutScreen(
              detailScreenArgs: state.extra as DetailsScreenArgs,
            ),
          ),
    ),
    GoRoute(
      path: Routes.playListSongs,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: PlayListMusicScreen(
              args: state.extra as PlaySongsListArgs,
            ),
          ),
    ),
    GoRoute(
      path: Routes.globalSearchScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const GlobalSearchScreen()),
    ),
    GoRoute(
      path: Routes.mainCategoriesScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: MoreCategoriesScreen(
              args: state.extra as MoreCategoriesScreenArgs,
            ),
          ),
    ),
    // GoRoute(
    //   path: Routes.myCartScreen,
    //   builder: (context, state) => MyCartScreen(),
    // ),
    GoRoute(
      path: Routes.categoryListScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: CategoryListScreen(
              args: state.extra as CategoryListArgs,
            ),
          ),
    ),
    // GoRoute(
    //   path: Routes.productDetailScreen,
    //   builder: (context, state) =>
    //       ProductDetailScreen(args: state.extra as ProductScreenArgs),
    // ),
    GoRoute(
      path: Routes.albumsArtistsListScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey,
              child: AlbumsArtistsListScreen(
                  args: state.extra as AlbumsArtistListArgs)),
    ),
    GoRoute(
      path: Routes.viewTempleImageScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey,
              child: TempleImageViewScreen(
                  args: state.extra as TempleImageViewScreenArgs)),
    ),
    GoRoute(
      path: Routes.meditationLandingScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const MeditationLandingScreen()),
    ),
    GoRoute(
      path: Routes.meditationLevelScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const MeditationLevelScreen()),
    ),
    GoRoute(
      path: Routes.showCaseMeditationScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: ShowCaseMeditationScreen(
              argument: state.extra as MeditationArgument,
            ),
          ),
    ),
    GoRoute(
        path: Routes.pujariDetailScreen,
        pageBuilder: (context, state) =>
            _buildPageWithDefaultTransition(
              key: state.pageKey,
              child: PujariDetailScreen(
                args: state.extra as PoojaDetailArgs,
              ),
            )),
    GoRoute(
        path: Routes.pujariOrderDetailsScreen,
        pageBuilder: (context, state) =>
            _buildPageWithDefaultTransition(
              key: state.pageKey,
              child: PujaOrderDetailScreen(
                orderId: state.extra as int,
              ),
            )),
    GoRoute(
        path: Routes.pujariListLandingScreen,
        pageBuilder: (context, state) =>
            _buildPageWithDefaultTransition(
              key: state.pageKey,
              child: PujariListLandingScreen(
                args: state.extra as PujaListArgs,
              ),
            )),
    GoRoute(
      path: Routes.selectPujariScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: SelectPujariScreen(
              args: state.extra as PujariScreenArgs,
            ),
          ),
    ),
    GoRoute(
      path: Routes.homePujaDetailsScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: GanapatiPujaScreen(
              args: state.extra as PujaDetailsArgs,
            ),
          ),
    ),
    GoRoute(
      path: Routes.myCartPujariScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: MyCartPujariScreen(
              args: state.extra as MyCartPujariArgs,
            ),
          ),
    ),
    GoRoute(
      path: Routes.bookedPujariDetailsPage,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: BookedPujariDetailsPage(
              orderId: state.extra as int,
            ),
          ),
    ),
    GoRoute(
      path: Routes.pujariProfileScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: PujariProfileScreen(
              args: state.extra as SelectPujariArgs,
            ),
          ),
    ),
    // GoRoute(
    //   path: Routes.pujariOrderDetailsScreen,
    //   pageBuilder: (context, state) => _buildPageWithDefaultTransition(
    //     key: state.pageKey,
    //     child: PujariOrderDetailsScreen(
    //       args: state.extra as PujariOrderDetailsArgs,
    //     ),
    //   ),
    // ),
    GoRoute(
      path: Routes.pujariAddAddressScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const PujariAddAddressScreen()),
    ),
    GoRoute(
      path: Routes.cartWithoutAddressScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: CartWithoutAddressScreen(
              args: state.extra as MyCartPujariArgs,
            ),
          ),
    ),
    GoRoute(
      path: Routes.sevaRaisedIssue,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: SevaRaisedIssue(
              issues: state.extra as List<String>,
            ),
          ),
    ),
    GoRoute(
      path: Routes.bookShowMore,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const BookSeeMoreScreen()),
    ),
    GoRoute(
      path: Routes.savedItemsScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const SavedItemsScreen()),
    ),
    GoRoute(
      path: Routes.musicShowMore,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const MusicSeeMoreScreen()),
    ),
    GoRoute(
      path: Routes.videoShowMore,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const VideoSeeMoreScreen()),
    ),
    GoRoute(
      path: Routes.templeShowMore,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: TempleSeeMoreScreen(
              templeItem: state.extra as List<FavTemple>,
            ),
          ),
    ),
    GoRoute(
      path: Routes.productShowmore,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const ProductSeemoreScreen()),
    ),
    GoRoute(
      path: Routes.pujariShowmore,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const PujariSeemoreScreen()),
    ),
    GoRoute(
        path: Routes.ecommAddressLandingScreen,
        pageBuilder: (context, state) =>
            _buildPageWithDefaultTransition(
                key: state.pageKey, child: const ShippingAddressScreen())),
    GoRoute(
        path: Routes.productsAndCategoryScreen,
        pageBuilder: (context, state) =>
            _buildPageWithDefaultTransition(
              key: state.pageKey,
              child: ProductsAndCategoryScreen(
                args: state.extra as ProductsCategoryScreenArgs,
              ),
            )),
    GoRoute(
      path: Routes.productsScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: ProductsScreen(
              args: state.extra as ProductsScreenArgs,
            ),
          ),
    ),
    GoRoute(
      path: Routes.cartScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: CartScreen(
              args: state.extra as CartScreenArgs,
            ),
          ),
    ),
    GoRoute(
      path: Routes.eCommFavouriteScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: FavouriteScreen(
              args: state.extra as FavouriteScreenArgs,
            ),
          ),
    ),
    GoRoute(
      path: Routes.productFilterScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: StoreFilterScreen(
              bloc: state.extra as ProductsBloc,
              categoryId: state as int,
              isProduct: state as bool,
              isCategory: state as bool,
            ),
          ),
    ),
    GoRoute(
      path: Routes.productDetailsScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: ProductDetailsScreen(
              args: state.extra as ProductDetailsScreenArgs,
            ),
          ),
    ),
    GoRoute(
      path: Routes.reviewScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: ReviewScreen(
              args: state.extra as ReviewScreenArgs,
            ),
          ),
    ),
    GoRoute(
      path: Routes.pujariLandingScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const PujariLandingScreen()),
    ),
    GoRoute(
      path: Routes.generalUsersScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
              key: state.pageKey, child: const GeneralUsersScreen()),
    ),
    GoRoute(
      path: Routes.prasadhamTempleScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: PrasadhamTempleScreen(
              args: state.extra as PrasadhamTempleScreenArgs,
            ),
          ),
    ),
    GoRoute(
      path: Routes.donationTempleScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: DonationTempleScreen(
              args: state.extra as DonationTempleScreenArgs,
            ),
          ),
    ),
    GoRoute(
      path: Routes.allExploreTempleScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: AllExploreTempleScreen(
              templeExploreData: state.extra as ExploreTempleById,
            ),
          ),
    ),
    GoRoute(
      path: Routes.singleExploreTempleScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: SingleExploreTempleScreen(
              temple: state.extra as temp.SevaContent,
            ),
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
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: DeityListScreen(
              allDeityData: state.extra as all_deity.AllDeityModel,
            ),
          ),
    ),
    GoRoute(
      path: Routes.exploreTempleDietyStateScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: ExploreTempleDietyStateScreen(
              deityName: state.extra as String,
            ),
          ),
    ),
    GoRoute(
      path: Routes.exploreListScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: ExploreListScreen(
              data: state.extra as List<temple.Content>,
            ),
          ),
    ),
    GoRoute(
      path: Routes.storeLandingScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: StoreLandingScreen(
              panchangData: state.extra as AstroPanchang,
              isStoreLoading: state.extra as bool,
              isPujariLoading: state.extra as bool,
              productCategories: state.extra as List<ProductCategory>,
              purohitCategories: state.extra as List<PurohitCategoryData>,
            ),
          ),
    ),
    GoRoute(
      path: Routes.sevaLandingScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: SevaLandingScreen(
              exploreTemple: state.extra as exploretemple.TempleExploreModel,
              sevaLoading: state.extra as bool ?? false,
            ),
          ),
    ),
    GoRoute(
      path: Routes.otherProfileLandingScreen,
      pageBuilder: (context, state) =>
          _buildPageWithDefaultTransition(
            key: state.pageKey,
            child: OtherProfileLandingPage(
              userId: state.extra as int,
            ),
          ),
    ),
    GoRoute(
      path: Routes.panchangWidget,
      builder: (context, state) {
        final panchangData = state.extra;
        if (panchangData == null || panchangData is! AstroPanchang) {
          return PanchangWidget(panchangData: null);
        }
        return PanchangWidget(panchangData: panchangData);
      },
    ),
    GoRoute(
      path: Routes.SevaPreviewScreen,
      builder: (context, state) {
        return SevaPreviewScreen(
          args: state.extra as SevaAddDetailsArgsAddress,
        );
      },
    ),
    GoRoute(
      path: Routes.deitiesListScreen,
      builder: (context, state) {
        return DeitiesListScreen();
      },
    ),
    GoRoute(
      path: Routes.addDaivPoojaDetails,
      builder: (context, state) {
        return DaivBharathiDetailsWidget(
          args: state.extra as DaivBharathiPoojaArgs,
        );
      },
    ),
  ],
);

CustomTransitionPage _buildPageWithDefaultTransition({
  required Widget child,
  LocalKey? key,
}) {
  return CustomTransitionPage(
    key: key,
    child: child,
    transitionDuration: const Duration(milliseconds: 400),
    reverseTransitionDuration: const Duration(milliseconds: 300),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: animation,
        child: SlideTransition(
          position: animation.drive(
            Tween<Offset>(
              begin: const Offset(0.05, 0), // 5% from right
              end: Offset.zero,
            ).chain(CurveTween(curve: Curves.easeInOut)),
          ),
          child: child,
        ),
      );
    },
  );
}
